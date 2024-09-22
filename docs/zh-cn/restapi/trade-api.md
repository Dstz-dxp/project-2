# 神领物流 - 交易（支付）微服务接口文档


**简介**:神领物流 - 交易（支付）微服务接口文档


**HOST**:sl-express-ms-trade-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# Basic支付


## 查询统一收单线下交易


**接口地址**:`/basic/query/{tradingOrderNo}`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>查询统一收单线下交易</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|tradingOrderNo|交易单|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|交易数据对象|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created|创建时间|string(date-time)|string(date-time)|
|enableFlag|是否有效|string||
|enterpriseId|商户号|integer(int64)|integer(int64)|
|id|主键|integer(int64)|integer(int64)|
|isRefund|是否有退款：YES，NO|string||
|memo|备注，如：运费|string||
|openId|openId标识|string||
|operTionRefund|操作退款金额|number||
|outRequestNo|退款请求号|string||
|payeeId|收款人账户ID|integer(int64)|integer(int64)|
|payeeName|收款人姓名|string||
|payerId|付款人Id|integer(int64)|integer(int64)|
|payerName|付款人姓名|string||
|placeOrderCode|统一下单返回编码|string||
|placeOrderJson|统一下单返回信息json【用于生产二维码、Android ios唤醒支付等】|string||
|placeOrderMsg|统一下单返回信息|string||
|productOrderNo|业务系统订单号|integer(int64)|integer(int64)|
|qrCode|二维码base64数据|string||
|refund|退款金额【付款后】，单位：元|number||
|resultCode|第三方交易返回编码【最终确认交易结果】|string||
|resultJson|第三方交易返回信息json【分析交易最终信息】|string||
|resultMsg|第三方交易返回提示消息【最终确认交易信息】|string||
|tradingAmount|交易金额，单位：元|number||
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|tradingState|交易单状态【DFK待付款,FKZ付款中,QXDD取消订单,YJS已结算,MD免单,GZ挂账】,可用值:DFK,FKSB,FKZ,GZ,MD,QXDD,YJS|string||
|tradingType|交易类型【付款、退款、免单、挂账】|string||
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"created": "",
	"enableFlag": "",
	"enterpriseId": 0,
	"id": 0,
	"isRefund": "",
	"memo": "",
	"openId": "",
	"operTionRefund": 0,
	"outRequestNo": "",
	"payeeId": 0,
	"payeeName": "",
	"payerId": 0,
	"payerName": "",
	"placeOrderCode": "",
	"placeOrderJson": "",
	"placeOrderMsg": "",
	"productOrderNo": 0,
	"qrCode": "",
	"refund": 0,
	"resultCode": "",
	"resultJson": "",
	"resultMsg": "",
	"tradingAmount": 0,
	"tradingChannel": "",
	"tradingOrderNo": 0,
	"tradingState": "",
	"tradingType": "",
	"updated": ""
}
```


## 统一收单交易退款


**接口地址**:`/basic/refund`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>统一收单交易退款</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|refundAmount|退款金额|query|true|number||
|tradingOrderNo|交易单号|query|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK||
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


暂无


**响应示例**:
```javascript

```


## 查询统一收单交易退款


**接口地址**:`/basic/refund/{refundNo}`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>查询统一收单交易退款</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|refundNo|退款交易单|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|退款对象|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created|创建时间|string(date-time)|string(date-time)|
|enterpriseId|商户号|integer(int64)|integer(int64)|
|id|主键|integer(int64)|integer(int64)|
|memo|备注【订单门店，桌台信息】|string||
|productOrderNo|业务系统订单号|integer(int64)|integer(int64)|
|refundCode|返回编码|string||
|refundMsg|返回信息|string||
|refundNo|本次退款订单号|string||
|refundStatus|退款状态,可用值:FAIL,SENDING,SUCCESS|string||
|total|原订单金额|number||
|tradingChannel|退款渠道【支付宝、微信、现金】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"created": "",
	"enterpriseId": 0,
	"id": 0,
	"memo": "",
	"productOrderNo": 0,
	"refundCode": "",
	"refundMsg": "",
	"refundNo": "",
	"refundStatus": "",
	"total": 0,
	"tradingChannel": "",
	"tradingOrderNo": 0,
	"updated": ""
}
```


# Jsapi支付


## jsapi预交易


**接口地址**:`/jsapi`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>jsapi预交易</p>



**请求示例**:


```javascript
{
  "enterpriseId": 0,
  "memo": "",
  "openId": "",
  "productOrderNo": 0,
  "tradingAmount": 0,
  "tradingChannel": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|jsapiPayDTO|交易单|body|true|JsapiPayDTO|JsapiPayDTO|
|&emsp;&emsp;enterpriseId|商户号||true|integer(int64)||
|&emsp;&emsp;memo|备注，如：运费||true|string||
|&emsp;&emsp;openId|openId标识||true|string||
|&emsp;&emsp;productOrderNo|业务系统订单号||true|integer(int64)||
|&emsp;&emsp;tradingAmount|交易金额，单位：元||true|number||
|&emsp;&emsp;tradingChannel|支付渠道,可用值:ALI_PAY,WECHAT_PAY||true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|JsapiPayResponseDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|placeOrderJson|统一下单返回信息json【用于生产二维码、Android ios唤醒支付等】|string||
|placeOrderMsg|统一下单返回信息，预支付编号|string||
|productOrderNo|业务系统订单号|integer(int64)|integer(int64)|
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"placeOrderJson": "",
	"placeOrderMsg": "",
	"productOrderNo": 0,
	"tradingChannel": "",
	"tradingOrderNo": 0
}
```


# Native支付


## 统一收单线下交易


**接口地址**:`/native`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>统一收单线下交易</p>



**请求示例**:


```javascript
{
  "enterpriseId": 0,
  "memo": "",
  "productOrderNo": 0,
  "tradingAmount": 0,
  "tradingChannel": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|nativePayDTO|扫码支付提交参数|body|true|NativePayDTO|NativePayDTO|
|&emsp;&emsp;enterpriseId|商户号||true|integer(int64)||
|&emsp;&emsp;memo|备注，如：运费||true|string||
|&emsp;&emsp;productOrderNo|业务系统订单号||true|integer(int64)||
|&emsp;&emsp;tradingAmount|交易金额，单位：元||true|number||
|&emsp;&emsp;tradingChannel|支付渠道,可用值:ALI_PAY,WECHAT_PAY||true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|NativePayResponseDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|productOrderNo|业务系统订单号|integer(int64)|integer(int64)|
|qrCode|二维码base64数据|string||
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"productOrderNo": 0,
	"qrCode": "",
	"tradingChannel": "",
	"tradingOrderNo": 0
}
```


## 查看二维码


**接口地址**:`/native/qrcode/{tradingOrderNo}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>查看二维码</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|tradingOrderNo|查看二维码|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


暂无


**响应示例**:
```javascript

```


# 交易单服务


## 查询交易单


**接口地址**:`/tradings`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据业务系统订单号 或 交易单号查询交易单 （二个至少传递一个，优先按照交易单号查询）</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|productOrderNo|业务订单号|query|false|integer(int64)||
|tradingOrderNo|交易单号|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|交易数据对象|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created|创建时间|string(date-time)|string(date-time)|
|enableFlag|是否有效|string||
|enterpriseId|商户号|integer(int64)|integer(int64)|
|id|主键|integer(int64)|integer(int64)|
|isRefund|是否有退款：YES，NO|string||
|memo|备注，如：运费|string||
|openId|openId标识|string||
|operTionRefund|操作退款金额|number||
|outRequestNo|退款请求号|string||
|payeeId|收款人账户ID|integer(int64)|integer(int64)|
|payeeName|收款人姓名|string||
|payerId|付款人Id|integer(int64)|integer(int64)|
|payerName|付款人姓名|string||
|placeOrderCode|统一下单返回编码|string||
|placeOrderJson|统一下单返回信息json【用于生产二维码、Android ios唤醒支付等】|string||
|placeOrderMsg|统一下单返回信息|string||
|productOrderNo|业务系统订单号|integer(int64)|integer(int64)|
|qrCode|二维码base64数据|string||
|refund|退款金额【付款后】，单位：元|number||
|resultCode|第三方交易返回编码【最终确认交易结果】|string||
|resultJson|第三方交易返回信息json【分析交易最终信息】|string||
|resultMsg|第三方交易返回提示消息【最终确认交易信息】|string||
|tradingAmount|交易金额，单位：元|number||
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|tradingState|交易单状态【DFK待付款,FKZ付款中,QXDD取消订单,YJS已结算,MD免单,GZ挂账】,可用值:DFK,FKSB,FKZ,GZ,MD,QXDD,YJS|string||
|tradingType|交易类型【付款、退款、免单、挂账】|string||
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"created": "",
	"enableFlag": "",
	"enterpriseId": 0,
	"id": 0,
	"isRefund": "",
	"memo": "",
	"openId": "",
	"operTionRefund": 0,
	"outRequestNo": "",
	"payeeId": 0,
	"payeeName": "",
	"payerId": 0,
	"payerName": "",
	"placeOrderCode": "",
	"placeOrderJson": "",
	"placeOrderMsg": "",
	"productOrderNo": 0,
	"qrCode": "",
	"refund": 0,
	"resultCode": "",
	"resultJson": "",
	"resultMsg": "",
	"tradingAmount": 0,
	"tradingChannel": "",
	"tradingOrderNo": 0,
	"tradingState": "",
	"tradingType": "",
	"updated": ""
}
```


# 支付通知


## aliPayNotify


**接口地址**:`/notify/alipay/{enterpriseId}`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|enterpriseId|enterpriseId|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK||
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


暂无


**响应示例**:
```javascript

```


## wxPayNotify


**接口地址**:`/notify/wx/{enterpriseId}`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|enterpriseId|enterpriseId|path|true|integer(int64)||
|httpEntity|httpEntity|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK||
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


暂无


**响应示例**:
```javascript

```


# 支付通道


## 添加支付通道


**接口地址**:`/payChannel`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>添加支付通道</p>



**请求示例**:


```javascript
{
  "appId": "",
  "channelLabel": "",
  "channelName": "",
  "checkedIds": [],
  "createdTime": "",
  "domain": "",
  "enableFlag": "",
  "encryptKey": "",
  "enterpriseId": 0,
  "id": 0,
  "merchantPrivateKey": "",
  "notifyUrl": "",
  "otherConfig": "",
  "publicKey": "",
  "remark": "",
  "updatedTime": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|payChannelDTO|支付通道对象|body|true|支付通道对象|支付通道对象|
|&emsp;&emsp;appId|商户appid||false|string||
|&emsp;&emsp;channelLabel|通道唯一标记||false|string||
|&emsp;&emsp;channelName|通道名称||false|string||
|&emsp;&emsp;checkedIds|选中节点||false|array|string|
|&emsp;&emsp;createdTime|创建时间||false|string(date-time)||
|&emsp;&emsp;domain|域名||false|string||
|&emsp;&emsp;enableFlag|是否有效||false|string||
|&emsp;&emsp;encryptKey|AES混淆密钥||false|string||
|&emsp;&emsp;enterpriseId|商户号||false|integer(int64)||
|&emsp;&emsp;id|主键||false|integer(int64)||
|&emsp;&emsp;merchantPrivateKey|商户私钥||false|string||
|&emsp;&emsp;notifyUrl|回调地址||false|string||
|&emsp;&emsp;otherConfig|其他配置||false|string||
|&emsp;&emsp;publicKey|公钥||false|string||
|&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;updatedTime|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK||
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


暂无


**响应示例**:
```javascript

```


## 删除支付通道


**接口地址**:`/payChannel`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>删除支付通道</p>



**请求示例**:


```javascript
{
  "appId": "",
  "channelLabel": "",
  "channelName": "",
  "checkedIds": [],
  "createdTime": "",
  "domain": "",
  "enableFlag": "",
  "encryptKey": "",
  "enterpriseId": 0,
  "id": 0,
  "merchantPrivateKey": "",
  "notifyUrl": "",
  "otherConfig": "",
  "publicKey": "",
  "remark": "",
  "updatedTime": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|payChannelDTO|支付通道查询对象|body|true|支付通道对象|支付通道对象|
|&emsp;&emsp;appId|商户appid||false|string||
|&emsp;&emsp;channelLabel|通道唯一标记||false|string||
|&emsp;&emsp;channelName|通道名称||false|string||
|&emsp;&emsp;checkedIds|选中节点||false|array|string|
|&emsp;&emsp;createdTime|创建时间||false|string(date-time)||
|&emsp;&emsp;domain|域名||false|string||
|&emsp;&emsp;enableFlag|是否有效||false|string||
|&emsp;&emsp;encryptKey|AES混淆密钥||false|string||
|&emsp;&emsp;enterpriseId|商户号||false|integer(int64)||
|&emsp;&emsp;id|主键||false|integer(int64)||
|&emsp;&emsp;merchantPrivateKey|商户私钥||false|string||
|&emsp;&emsp;notifyUrl|回调地址||false|string||
|&emsp;&emsp;otherConfig|其他配置||false|string||
|&emsp;&emsp;publicKey|公钥||false|string||
|&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;updatedTime|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK||
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


暂无


**响应示例**:
```javascript

```


## 修改支付通道


**接口地址**:`/payChannel`


**请求方式**:`PATCH`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>修改支付通道</p>



**请求示例**:


```javascript
{
  "appId": "",
  "channelLabel": "",
  "channelName": "",
  "checkedIds": [],
  "createdTime": "",
  "domain": "",
  "enableFlag": "",
  "encryptKey": "",
  "enterpriseId": 0,
  "id": 0,
  "merchantPrivateKey": "",
  "notifyUrl": "",
  "otherConfig": "",
  "publicKey": "",
  "remark": "",
  "updatedTime": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|payChannelDTO|支付通道对象|body|true|支付通道对象|支付通道对象|
|&emsp;&emsp;appId|商户appid||false|string||
|&emsp;&emsp;channelLabel|通道唯一标记||false|string||
|&emsp;&emsp;channelName|通道名称||false|string||
|&emsp;&emsp;checkedIds|选中节点||false|array|string|
|&emsp;&emsp;createdTime|创建时间||false|string(date-time)||
|&emsp;&emsp;domain|域名||false|string||
|&emsp;&emsp;enableFlag|是否有效||false|string||
|&emsp;&emsp;encryptKey|AES混淆密钥||false|string||
|&emsp;&emsp;enterpriseId|商户号||false|integer(int64)||
|&emsp;&emsp;id|主键||false|integer(int64)||
|&emsp;&emsp;merchantPrivateKey|商户私钥||false|string||
|&emsp;&emsp;notifyUrl|回调地址||false|string||
|&emsp;&emsp;otherConfig|其他配置||false|string||
|&emsp;&emsp;publicKey|公钥||false|string||
|&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;updatedTime|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK||
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


暂无


**响应示例**:
```javascript

```


## 查询支付通道分页


**接口地址**:`/payChannel/page/{pageNum}/{pageSize}`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>查询支付通道分页</p>



**请求示例**:


```javascript
{
  "appId": "",
  "channelLabel": "",
  "channelName": "",
  "checkedIds": [],
  "createdTime": "",
  "domain": "",
  "enableFlag": "",
  "encryptKey": "",
  "enterpriseId": 0,
  "id": 0,
  "merchantPrivateKey": "",
  "notifyUrl": "",
  "otherConfig": "",
  "publicKey": "",
  "remark": "",
  "updatedTime": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|pageNum|页码|path|true|integer(int32)||
|pageSize|每页条数|path|true|integer(int32)||
|payChannelDTO|支付通道查询对象|body|true|支付通道对象|支付通道对象|
|&emsp;&emsp;appId|商户appid||false|string||
|&emsp;&emsp;channelLabel|通道唯一标记||false|string||
|&emsp;&emsp;channelName|通道名称||false|string||
|&emsp;&emsp;checkedIds|选中节点||false|array|string|
|&emsp;&emsp;createdTime|创建时间||false|string(date-time)||
|&emsp;&emsp;domain|域名||false|string||
|&emsp;&emsp;enableFlag|是否有效||false|string||
|&emsp;&emsp;encryptKey|AES混淆密钥||false|string||
|&emsp;&emsp;enterpriseId|商户号||false|integer(int64)||
|&emsp;&emsp;id|主键||false|integer(int64)||
|&emsp;&emsp;merchantPrivateKey|商户私钥||false|string||
|&emsp;&emsp;notifyUrl|回调地址||false|string||
|&emsp;&emsp;otherConfig|其他配置||false|string||
|&emsp;&emsp;publicKey|公钥||false|string||
|&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;updatedTime|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«支付通道对象»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|支付通道对象|
|&emsp;&emsp;appId|商户appid|string||
|&emsp;&emsp;channelLabel|通道唯一标记|string||
|&emsp;&emsp;channelName|通道名称|string||
|&emsp;&emsp;checkedIds|选中节点|array|string|
|&emsp;&emsp;createdTime|创建时间|string(date-time)||
|&emsp;&emsp;domain|域名|string||
|&emsp;&emsp;enableFlag|是否有效|string||
|&emsp;&emsp;encryptKey|AES混淆密钥|string||
|&emsp;&emsp;enterpriseId|商户号|integer(int64)||
|&emsp;&emsp;id|主键|integer(int64)||
|&emsp;&emsp;merchantPrivateKey|商户私钥|string||
|&emsp;&emsp;notifyUrl|回调地址|string||
|&emsp;&emsp;otherConfig|其他配置|string||
|&emsp;&emsp;publicKey|公钥|string||
|&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;updatedTime|更新时间|string(date-time)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"appId": "",
			"channelLabel": "",
			"channelName": "",
			"checkedIds": [],
			"createdTime": "",
			"domain": "",
			"enableFlag": "",
			"encryptKey": "",
			"enterpriseId": 0,
			"id": 0,
			"merchantPrivateKey": "",
			"notifyUrl": "",
			"otherConfig": "",
			"publicKey": "",
			"remark": "",
			"updatedTime": ""
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 修改支付通道状态


**接口地址**:`/payChannel/update-payChannel-enableFlag`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>修改支付通道状态</p>



**请求示例**:


```javascript
{
  "appId": "",
  "channelLabel": "",
  "channelName": "",
  "checkedIds": [],
  "createdTime": "",
  "domain": "",
  "enableFlag": "",
  "encryptKey": "",
  "enterpriseId": 0,
  "id": 0,
  "merchantPrivateKey": "",
  "notifyUrl": "",
  "otherConfig": "",
  "publicKey": "",
  "remark": "",
  "updatedTime": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|payChannelDTO|支付通道查询对象|body|true|支付通道对象|支付通道对象|
|&emsp;&emsp;appId|商户appid||false|string||
|&emsp;&emsp;channelLabel|通道唯一标记||false|string||
|&emsp;&emsp;channelName|通道名称||false|string||
|&emsp;&emsp;checkedIds|选中节点||false|array|string|
|&emsp;&emsp;createdTime|创建时间||false|string(date-time)||
|&emsp;&emsp;domain|域名||false|string||
|&emsp;&emsp;enableFlag|是否有效||false|string||
|&emsp;&emsp;encryptKey|AES混淆密钥||false|string||
|&emsp;&emsp;enterpriseId|商户号||false|integer(int64)||
|&emsp;&emsp;id|主键||false|integer(int64)||
|&emsp;&emsp;merchantPrivateKey|商户私钥||false|string||
|&emsp;&emsp;notifyUrl|回调地址||false|string||
|&emsp;&emsp;otherConfig|其他配置||false|string||
|&emsp;&emsp;publicKey|公钥||false|string||
|&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;updatedTime|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK||
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


暂无


**响应示例**:
```javascript

```


# 退款单服务


## 查询退款单


**接口地址**:`/refund/records`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据业务系统订单号 或 交易单号查询退款单 （二个至少传递一个，优先按照交易单号查询）</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|productOrderNo|业务订单号|query|false|integer(int64)||
|tradingOrderNo|交易单号|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|退款对象|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created|创建时间|string(date-time)|string(date-time)|
|enterpriseId|商户号|integer(int64)|integer(int64)|
|id|主键|integer(int64)|integer(int64)|
|memo|备注【订单门店，桌台信息】|string||
|productOrderNo|业务系统订单号|integer(int64)|integer(int64)|
|refundCode|返回编码|string||
|refundMsg|返回信息|string||
|refundNo|本次退款订单号|string||
|refundStatus|退款状态,可用值:FAIL,SENDING,SUCCESS|string||
|total|原订单金额|number||
|tradingChannel|退款渠道【支付宝、微信、现金】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"created": "",
		"enterpriseId": 0,
		"id": 0,
		"memo": "",
		"productOrderNo": 0,
		"refundCode": "",
		"refundMsg": "",
		"refundNo": "",
		"refundStatus": "",
		"total": 0,
		"tradingChannel": "",
		"tradingOrderNo": 0,
		"updated": ""
	}
]
```