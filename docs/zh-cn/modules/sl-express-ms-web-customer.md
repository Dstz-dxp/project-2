# sl-express-customer使用手册

## 1、说明

customer服务作为用户端web微服务，主要包括小程序对应的后端接口，包含用户鉴权，token生成，实名认证，用户数据脱敏，微信绑定，手机号获取，下单，查询订单。
主要功能：

- 提供下单、取消订单，订单相关数据查询，订单状态修改功能的转发。
- 提供热门货物，最近货物功能的转发。
- 提供地址簿功能转发。
- 提供实名认证，登录鉴权，微信绑定等。

## 2、技术方案
### 2.1 微信支付
[微信支付](/zh-cn/modules/wechatPay.md)
### 2.2 微信登录&获取手机号
[微信登录&获取手机号](/zh-cn/modules/wechat.md)

## 3、依赖服务版本
     <properties>
        <maven.compiler.source>11</maven.compiler.source>
        <maven.compiler.target>11</maven.compiler.target>
        <swagger.version>2.9.2</swagger.version>
        <sl-express-common.version>1.1-SNAPSHOT</sl-express-common.version>
        <sl-express-ms-base-api.version>1.0-SNAPSHOT</sl-express-ms-base-api.version>
        <sl-express-ms-work-api.version>1.0-SNAPSHOT</sl-express-ms-work-api.version>
        <sl-express-ms-oms-api.version>1.0-SNAPSHOT</sl-express-ms-oms-api.version>
        <sl-express-ms-user-api.version>1.0-SNAPSHOT</sl-express-ms-user-api.version>
        <sl-express-ms-carriage-api.version>1.0-SNAPSHOT</sl-express-ms-carriage-api.version>
        <sl-express-ms-transport-info-api.version>1.0-SNAPSHOT</sl-express-ms-transport-info-api.version>
        <sl-express-ms-trade-api.version>1.0-SNAPSHOT</sl-express-ms-trade-api.version>
    </properties>
## 4、使用

### 4.1 下载微信开发者工具：
下载微信开发者工具 https://developers.weixin.qq.com/miniprogram/dev/devtools/stable.html
![下载开发者工具.png](../assets/下载开发者工具.png)
### 4.2 注册小程序测试号：
注册小程序测试号 https://mp.weixin.qq.com/wxamp/sandbox 扫码注册

### 4.3 将前端代码包导入微信开发者工具
![导入.png](../assets/导入.png)
### 4.4 将APPID换成自己刚才注册的小程序测试号对应的APPID
![导入1.png](../assets/导入1.png)
![导入2.png](../assets/导入2.png)
### 4.5 修改nacos配置：
修改后台的 APPID和秘钥
打开nacos 修改客户端微服务配置文件中的小程序配置，重启服务后配置生效。
![nacos.png](../assets/nacos.png)
![nacos1.png](../assets/nacos1.png)

