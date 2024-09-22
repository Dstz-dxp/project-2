# sl-express-ms-carriage使用手册
## 1.说明
**该模块为运费相关微服务，集成了神领物流项目中运费相关的各种操作。**<br />主要功能：

- 运费模板相关的增、删、改、查。
- 进行运费计算。

## 2.SQL脚本

```sql
CREATE TABLE IF NOT EXISTS `sl_carriage` (
  `id` bigint NOT NULL COMMENT '运费模板id',
  `template_type` tinyint NOT NULL COMMENT '模板类型，1-同城寄 2-省内寄 3-经济区互寄 4-跨省',
  `transport_type` tinyint NOT NULL COMMENT '运送类型，1-普快 2-特快',
  `associated_city` varchar(20) NOT NULL COMMENT '关联城市，1-全国 2-京津冀 3-江浙沪 4-川渝 5-黑吉辽',
  `first_weight` double NOT NULL COMMENT '首重价格',
  `continuous_weight` double NOT NULL DEFAULT '1' COMMENT '续重价格',
  `light_throwing_coefficient` int NOT NULL COMMENT '轻抛系数',
  `created` datetime DEFAULT NULL COMMENT '创建时间',
  `updated` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='运费模板表';
```

## 3.使用
### 3.1导入依赖
如需使用运费相关的服务功能，需要引入运费服务api
```xml
<dependency>
    <groupId>com.sl-express.ms.carriage</groupId>
    <artifactId>sl-express-ms-carriage-api</artifactId>
    <version>1.0-SNAPSHOT</version>
</dependency>
```

### 3.2feign方法
```java
@FeignClient(name = "sl-express-ms-carriage", contextId = "Carriage", path = "/carriages")
@ApiIgnore
public interface CarriageFeign {
    /**
    * 新增/修改运费模板
    *
    * @param carriageDto 新增/修改运费对象
    *                    必填字段：templateType、transportType
    *                    更新时传入id字段
    * @return 响应结果
    */
    @PostMapping
    CarriageDTO saveOrUpdate(@RequestBody CarriageDTO carriageDto);
    
    /**
    * 运费模板列表
    *
    * @return 响应结果
    */
    @GetMapping
    List<CarriageDTO> findAll();
    
    /**
    * 删除运费模板
    *
    * @param id 运费模板id
    */
    @DeleteMapping("{id}")
    void delete(@PathVariable("id") Long id);
    
    /**
    * 运费计算
    *
    * @param waybillDTO 运单相关数据
    * @return 运费模板对象，不仅包含模板数据还包含：computeWeight、expense 字段
    */
    @PostMapping("compute")
    CarriageDTO compute(@RequestBody WaybillDTO waybillDTO);
}
```

### 3.3运费计算规则说明
#### 3.3.1计费字段概述
每一个快递具有：起始地、目的地、重量、体积（可无）等属性

1. **模板类型：**根据 **`起始地`** 和 **`目的地`** 会判断运费模板的类型，选择优先级为 -->

`同城寄 > 省内寄 > 经济区互寄 > 跨省`
> 💡 Tips：关于经济区互寄，如存在关联城市为京津冀、江浙沪的模板，北京到天津判定为经济区互寄，而北京到上海不是经济区互寄！

2. **运送类型：**暂时只有普快，不用选择。
2. **首重价格：**货物第1KG重量的费用；可设值为1-999间任意数值，保留小数点后一位
2. **续重价格：**货物从第2KG开始，每KG的重量；可设值为1-999间任意数值，保留小数点后一位
2. **轻抛系数：**计费过程，会把货物体积（单位:立方厘米）先转为重量，转为重量的公式为： `体积/轻抛系数`；可设值为1-99999间任意整数

#### 3.3.2计费规则详解

1. **计费重量：**
> 💡 定义：快递具有重量（单位：千克）、体积（单位:立方厘米）两个属性，`体积/轻抛系数` 会得到 **体积重量**，**重量** 和 **体积重量** 取较大值即为 **计费重量**


---

**计费重量小数点规则：**

- 不满1kg，按1kg计费；
- 10KG以下：以0.1g为计重单位，四舍五入保留 1 位小数；
- 10-100KG：续重以0.5g为计重单位，不足0.5按0.5算，四舍五入保留 1 位小数；
- 100KG及以上：四舍五入取整；

**举例：**<br />8.4kg按照8.4kg收费<br />8.5kg按照8.5kg收费<br />8.8kg按照8.8kg收费<br />18.1kg按照18.5kg收费<br />18.5kg按照18.5kg收费<br />18.7kg按照19kg收费<br />108.4kg按照108kg收费<br />108.5kg按照109kg收费<br />108.6kg按照109kg收费

2. **计费规则：**

（1）根据 `体积/轻抛系数` 得到 `体积重量`，`体积重量` 与 `重量` 比较，取较大者为 `计费重量`，并按照规则，约分得到合适小数点精度；<br />（2）运费=首重价格 + （计费重量 - 1） *  续重价格；精度进行四舍五入，取小数点后一位

3. **计费示例**

基础属性：订单重量-->3KG、体积-->10000立方厘米、轻抛系数-->8000、首重价格-->13元、续重价格-->5元
> 体积重量：10000/8000=1.25  
> 计费重量：3>1.25，取3  
> 运费：13+（3-1）*5=23

### 3.4运费计算接口

**接口地址**:`/carriages/compute`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**请求示例**:


```javascript
{
  "measureHigh": 0,
  "measureLong": 0,
  "measureWidth": 0,
  "receiverCityId": 0,
  "senderCityId": 0,
  "volume": 0,
  "weight": 0
}
```


**请求参数**:


| 参数名称                       | 参数说明       | 请求类型  | 是否必须           | 数据类型       |
|----------------------------|------------|-------|----------------|------------|
| waybillDTO                 | waybillDTO | body  | true           | WaybillDTO |
| &emsp;&emsp;measureHigh    | 高，单位cm     || false | integer(int32) |
| &emsp;&emsp;measureLong    | 长，单位cm     || false | integer(int32) |
| &emsp;&emsp;measureWidth   | 宽，单位cm     || false | integer(int32) |
| &emsp;&emsp;receiverCityId | 收件地址id，市级  || true  | integer(int64) |
| &emsp;&emsp;senderCityId   | 寄件地址id，市级  || true  | integer(int64) |
| &emsp;&emsp;volume         | 体积，单位cm^3  || false | integer(int32) |
| &emsp;&emsp;weight         | 重量，单位kg    || true  | number(double) |

**响应参数**:


| 参数名称                     | 参数说明                             | 类型                | 
|--------------------------|----------------------------------|-------------------|
| associatedCityList       | 关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽 | array             |
| computeWeight            | 计费重量，单位：kg                       | number(double)    |
| continuousWeight         | 续重价格                             | number(double)    |
| created                  | 创建时间                             | string(date-time) |
| expense                  | 运费                               | number(double)    |
| firstWeight              | 首重价格                             | number(double)    |
| id                       | 运费模板id                           | integer(int64)    |
| lightThrowingCoefficient | 轻抛系数                             | integer(int32)    |
| templateType             | 模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省    | integer(int32)    |
| transportType            | 运送类型：1-普快，2-特快                   | integer(int32)    |
| updated                  | 更新时间                             | string(date-time) |


**响应示例**:
```javascript
{
	"associatedCityList": [],
	"computeWeight": 0,
	"continuousWeight": 0,
	"created": "",
	"expense": 0,
	"firstWeight": 0,
	"id": 0,
	"lightThrowingCoefficient": 0,
	"templateType": 0,
	"transportType": 0,
	"updated": ""
}
```

