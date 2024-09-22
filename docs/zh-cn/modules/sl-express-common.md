# sl-express-common使用手册

## 1.说明

为了将所有工程的公用枚举、拦截器、配置模板、ID生成模板、工具类、公共VO、常量、公共实体等进行统一，所以将这些内容抽取到sl-express-common工程中。

主要功能：

- 公共配置抽取
- 公共枚举抽取
- 公共常量抽取
- 统一异常处理类
- 公用实体类
- 公共拦截器
- 工具类抽取
- 公共mq消息类和响应结果类

## 2.使用

### 导入依赖

~~~xml
 <properties>
    <maven.compiler.source>11</maven.compiler.source>
    <maven.compiler.target>11</maven.compiler.target>
    <sl-express-common.version>1.1-SNAPSHOT</sl-express-common.version>
 </properties>
~~~
~~~xml
<dependency>
    <groupId>com.sl-express.common</groupId>
    <artifactId>sl-express-common</artifactId>
    <version>${sl-express-common.version}</version>
</dependency>
~~~

## 3.工程详细介绍
### 3.1公共配置

公共配置包含：

- Knife4配置：项目统一引入swagger
- MybatisPlus配置：引入分页插件和防全表更新与删除插件
- 日期格式Jackson序列化：对常用日期格式进行序列化与反序列化
- 通用解码器实现：解析feign错误，并封装为SLException
- Feign解码器：对微服务之间的feign通信解析

### 3.2公共常量

公共常量包含：

- 分布式锁前缀定义
- jwt常量
- mq交换机、消息队列、路由key定义

### 3.3基础实体类

基础实体类定义了entity实体类必须的字段：主键、创建时间、更新时间，项目中定义的entity实体类均需实现BaseEntity。
```java
@Data
public abstract class BaseEntity implements Serializable {

    @TableId
    private Long id; //主键id

    @TableField(fill = FieldFill.INSERT) //MP自动填充
    private LocalDateTime created;
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updated;
}
```

### 3.4基础枚举类

基础枚举类定义了枚举类的统一格式：

```java
public interface BaseEnum {

    /**
     * 业务状态码
     */
    Integer getCode();

    /**
     * 业务说明
     */
    String getValue();

}
```

其中继承了基础枚举类的子类有：
- 基础异常枚举类（BaseExceptionEnum）
- 调度方式枚举类（DispatchMethodEnum）
- id枚举类（IdEnum）

### 3.5统一异常处理类

common中定义了项目统一抛出的异常类，底层微服务使用`SLException`，web微服务使用`SLWebException`，以此可明确区分异常信息位置。

同时配置了全局异常处理器，对各种异常情况定义了标准的异常信息格式。
```java
@RestControllerAdvice
@Slf4j
public class GlobalExceptionHandler {

    /**
     * 参数校验失败异常
     *
     * @param exception 校验失败异常
     * @return 响应数据
     */
    @ExceptionHandler(ValidationException.class)
    public ResponseEntity<Object> handle(ValidationException exception) {
        List<String> errors = null;
        if (exception instanceof ConstraintViolationException) {
            ConstraintViolationException exs = (ConstraintViolationException) exception;
            Set<ConstraintViolation<?>> violations = exs.getConstraintViolations();
            errors = violations.stream()
                    .map(ConstraintViolation::getMessage).collect(Collectors.toList());
        }
        if (ObjectUtil.isNotEmpty(exception.getCause())) {
            log.error("参数校验失败异常 -> ", exception);
        }
        return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                .body(MapUtil.<String, Object>builder()
                        .put("code", HttpStatus.BAD_REQUEST.value())
                        .put("msg", errors)
                        .build());
    }

    /**
     * 自定义异常处理
     *
     * @param exception 自定义异常
     * @return 响应数据
     */
    @ExceptionHandler(SLException.class)
    public ResponseEntity<Object> handle(SLException exception) {
        if (ObjectUtil.isNotEmpty(exception.getCause())) {
            log.error("自定义异常处理 -> ", exception);
        }
        return ResponseEntity.status(exception.getStatus())
                .body(MapUtil.<String, Object>builder()
                        .put("code", exception.getCode())
                        .put("msg", exception.getMsg())
                        .build());
    }

    /**
     * web自定义异常处理
     * 用于统一封装VO对象返回前端
     * @param exception web自定义异常
     * @return 响应数据
     */
    @ExceptionHandler(SLWebException.class)
    public ResponseEntity<Object> handle(SLWebException exception) {
        if (ObjectUtil.isNotEmpty(exception.getCause())) {
            log.error("自定义异常处理 -> ", exception);
        }
        JSONObject jsonObject = JSONUtil.parseObj(exception);
        return ResponseEntity.ok(MapUtil.<String, Object>builder()
                        .put("code", exception.getCode())
                        .put("msg", jsonObject.getStr("msg"))
                        .build());
    }

    /**
     * 其他未知异常
     *
     * @param exception 未知异常
     * @return 响应数据
     */
    @ExceptionHandler(Exception.class)
    public ResponseEntity<Object> handle(Exception exception) {
        if (ObjectUtil.isNotEmpty(exception.getCause())) {
            log.error("其他未知异常 -> ", exception);
        }

        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(MapUtil.<String, Object>builder()
                        .put("code", HttpStatus.INTERNAL_SERVER_ERROR.value())
                        .put("msg", ExceptionUtil.stacktraceToString(exception))
                        .build());
    }
}
```

### 3.6公共拦截器

公共拦截器包括：
- Token拦截器：用于将包含token的AuthTemplate实例存放到ThreadLocal的拦截器
- 用户信息拦截器：通过Feign将用户信息向下游微服务传递，需要在配置文件中设置：sl.feign.user = true
- 请求合法性校验拦截器：对外部请求进行2个方面的校验，（1）请求头中是否携带了X-Request-From （2）请求头中是否存在userInfo

### 3.7通用工具类

common中包含了项目中通用的工具类：
1. 阿里云OSS工具类：
> 文件上传功能  
> 图片上传功能

2. 权限系统工具类：包含token的权限系统client

3. 扩展hutool的CoordinateUtil：
> 将字符串格式化成 Coordinate 对象

4. 日期工具类：开始和结束时间的定位
5. 经纬度位置距离计算工具类
6. 扩展hutool中的ObjectUtil方法：
>给定对象是否与提供的中任一对象相同，相同则返回true，没有相同的返回false

7. 对象类型转换工具类
8. 分页结果包装工具类
9. 实名认证工具类：[技术文档](/zh-cn/modules/实名认证.md)
10. ResponseEntity 响应工具类

### 3.8常用对象

1. 通用返回结果类

```java
@Data
public class R<T> implements Serializable {

    private static final long serialVersionUID = -4326147203336606257L;

    @ApiModelProperty(value = "状态编码：200-成功，非200 -> 失败", required = true)
    private Integer code;
    @ApiModelProperty(value = "提示消息", required = true)
    private String msg;
    @ApiModelProperty(value = "响应数据", required = true)
    private T data; //数据

    public static <T> R<T> success() {
        return success(null);
    }

    public static <T> R<T> success(T object) {
        R<T> r = new R<T>();
        r.data = object;
        r.code = 200;
        r.msg = "ok";
        return r;
    }

    public static <T> R<T> error(String msg) {
        R r = new R();
        r.msg = msg;
        r.code = 1;
        return r;
    }

    public static <T> R<T> error(T object, String msg) {
        R r = new R();
        r.msg = msg;
        r.code = 1;
        r.data = object;
        return r;
    }

    /**
     * 是否成功
     *
     * @return
     */
    @JsonIgnore
    public Boolean isSuccess() {
        return NumberUtil.equals(this.code, 0);
    }

}
```

2. 权限系统用户信息类

```java
@Data
public class AuthUserInfo extends BaseMsg{

    /**
     * 用户id
     */
    @Alias("sub")
    private Long userId;
    /**
     * 用户名
     */
    private String account;
    /**
     * 姓名
     */
    private String name;
    /**
     * 机构id
     */
    @Alias("orgid")
    private Long orgId;
    /**
     * 岗位
     */
    @Alias("stationid")
    private Long stationId;

    /**
     * 是否为管理员
     */
    private Boolean administrator;

}
```

3. mq消息基本信息类

```java
@Data
@SuperBuilder
@NoArgsConstructor
@AllArgsConstructor
public class BaseMsg {

    /**
     * 扩展信息
     */
    private String info;

    /**
     * 创建时间
     */
    private Long created;

    public String toJson() {
        return JSONUtil.toJsonStr(this);
    }

}
```

其中继承了BaseMsg的子类有：
- 快递员消息类（CourierMsg）
- 生成快递员取派件任务消息体（CourierTaskMsg）
- 订单消息（OrderMsg）
- 交易状态消息（TradeStatusMsg）
- 运单跟踪消息（TransportInfoMsg）
- 运单消息（TransportOrderMsg）
- 运单状态更新消息（TransportOrderStatusMsg）


