# 神领物流 - 订单微服务接口文档


**简介**:神领物流 - 订单微服务接口文档


**HOST**:sl-express-ms-oms-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# cargo-controller


## findAll


**接口地址**:`/cargo`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderId|orderId|query|false|integer(int64)||
|tranOrderId|tranOrderId|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|货物|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cargoBarcode||string||
|cargoValue||number||
|goodsTypeId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|name||string||
|orderId||integer(int64)|integer(int64)|
|quantity||integer(int32)|integer(int32)|
|remark||string||
|totalVolume||number||
|totalWeight||number||
|tranOrderId||integer(int64)|integer(int64)|
|unit||string||
|volume||number||
|weight||number||


**响应示例**:
```javascript
[
	{
		"cargoBarcode": "",
		"cargoValue": 0,
		"goodsTypeId": 0,
		"id": 0,
		"name": "",
		"orderId": 0,
		"quantity": 0,
		"remark": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"tranOrderId": 0,
		"unit": "",
		"volume": 0,
		"weight": 0
	}
]
```


## save


**接口地址**:`/cargo`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "cargoBarcode": "",
  "cargoValue": 0,
  "goodsTypeId": 0,
  "id": 0,
  "name": "",
  "orderId": 0,
  "quantity": 0,
  "remark": "",
  "totalVolume": 0,
  "totalWeight": 0,
  "tranOrderId": 0,
  "unit": "",
  "volume": 0,
  "weight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|货物|货物|
|&emsp;&emsp;cargoBarcode|||false|string||
|&emsp;&emsp;cargoValue|||false|number||
|&emsp;&emsp;goodsTypeId|||false|integer(int64)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;orderId|||false|integer(int64)||
|&emsp;&emsp;quantity|||false|integer(int32)||
|&emsp;&emsp;remark|||false|string||
|&emsp;&emsp;totalVolume|||false|number||
|&emsp;&emsp;totalWeight|||false|number||
|&emsp;&emsp;tranOrderId|||false|integer(int64)||
|&emsp;&emsp;unit|||false|string||
|&emsp;&emsp;volume|||false|number||
|&emsp;&emsp;weight|||false|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|货物|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cargoBarcode||string||
|cargoValue||number||
|goodsTypeId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|name||string||
|orderId||integer(int64)|integer(int64)|
|quantity||integer(int32)|integer(int32)|
|remark||string||
|totalVolume||number||
|totalWeight||number||
|tranOrderId||integer(int64)|integer(int64)|
|unit||string||
|volume||number||
|weight||number||


**响应示例**:
```javascript
{
	"cargoBarcode": "",
	"cargoValue": 0,
	"goodsTypeId": 0,
	"id": 0,
	"name": "",
	"orderId": 0,
	"quantity": 0,
	"remark": "",
	"totalVolume": 0,
	"totalWeight": 0,
	"tranOrderId": 0,
	"unit": "",
	"volume": 0,
	"weight": 0
}
```


## findByOrderId


**接口地址**:`/cargo/findByOrderId/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|货物|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cargoBarcode||string||
|cargoValue||number||
|goodsTypeId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|name||string||
|orderId||integer(int64)|integer(int64)|
|quantity||integer(int32)|integer(int32)|
|remark||string||
|totalVolume||number||
|totalWeight||number||
|tranOrderId||integer(int64)|integer(int64)|
|unit||string||
|volume||number||
|weight||number||


**响应示例**:
```javascript
{
	"cargoBarcode": "",
	"cargoValue": 0,
	"goodsTypeId": 0,
	"id": 0,
	"name": "",
	"orderId": 0,
	"quantity": 0,
	"remark": "",
	"totalVolume": 0,
	"totalWeight": 0,
	"tranOrderId": 0,
	"unit": "",
	"volume": 0,
	"weight": 0
}
```


## list


**接口地址**:`/cargo/hot`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|memberId|memberId|query|false|integer(int64)||
|name|name|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|货物|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cargoBarcode||string||
|cargoValue||number||
|goodsTypeId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|name||string||
|orderId||integer(int64)|integer(int64)|
|quantity||integer(int32)|integer(int32)|
|remark||string||
|totalVolume||number||
|totalWeight||number||
|tranOrderId||integer(int64)|integer(int64)|
|unit||string||
|volume||number||
|weight||number||


**响应示例**:
```javascript
[
	{
		"cargoBarcode": "",
		"cargoValue": 0,
		"goodsTypeId": 0,
		"id": 0,
		"name": "",
		"orderId": 0,
		"quantity": 0,
		"remark": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"tranOrderId": 0,
		"unit": "",
		"volume": 0,
		"weight": 0
	}
]
```


## list


**接口地址**:`/cargo/list`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderIds|orderIds|query|false|array|string|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|货物|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cargoBarcode||string||
|cargoValue||number||
|goodsTypeId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|name||string||
|orderId||integer(int64)|integer(int64)|
|quantity||integer(int32)|integer(int32)|
|remark||string||
|totalVolume||number||
|totalWeight||number||
|tranOrderId||integer(int64)|integer(int64)|
|unit||string||
|volume||number||
|weight||number||


**响应示例**:
```javascript
[
	{
		"cargoBarcode": "",
		"cargoValue": 0,
		"goodsTypeId": 0,
		"id": 0,
		"name": "",
		"orderId": 0,
		"quantity": 0,
		"remark": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"tranOrderId": 0,
		"unit": "",
		"volume": 0,
		"weight": 0
	}
]
```


## findById


**接口地址**:`/cargo/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|货物|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cargoBarcode||string||
|cargoValue||number||
|goodsTypeId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|name||string||
|orderId||integer(int64)|integer(int64)|
|quantity||integer(int32)|integer(int32)|
|remark||string||
|totalVolume||number||
|totalWeight||number||
|tranOrderId||integer(int64)|integer(int64)|
|unit||string||
|volume||number||
|weight||number||


**响应示例**:
```javascript
{
	"cargoBarcode": "",
	"cargoValue": 0,
	"goodsTypeId": 0,
	"id": 0,
	"name": "",
	"orderId": 0,
	"quantity": 0,
	"remark": "",
	"totalVolume": 0,
	"totalWeight": 0,
	"tranOrderId": 0,
	"unit": "",
	"volume": 0,
	"weight": 0
}
```


## update


**接口地址**:`/cargo/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "cargoBarcode": "",
  "cargoValue": 0,
  "goodsTypeId": 0,
  "id": 0,
  "name": "",
  "orderId": 0,
  "quantity": 0,
  "remark": "",
  "totalVolume": 0,
  "totalWeight": 0,
  "tranOrderId": 0,
  "unit": "",
  "volume": 0,
  "weight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|货物|货物|
|&emsp;&emsp;cargoBarcode|||false|string||
|&emsp;&emsp;cargoValue|||false|number||
|&emsp;&emsp;goodsTypeId|||false|integer(int64)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;orderId|||false|integer(int64)||
|&emsp;&emsp;quantity|||false|integer(int32)||
|&emsp;&emsp;remark|||false|string||
|&emsp;&emsp;totalVolume|||false|number||
|&emsp;&emsp;totalWeight|||false|number||
|&emsp;&emsp;tranOrderId|||false|integer(int64)||
|&emsp;&emsp;unit|||false|string||
|&emsp;&emsp;volume|||false|number||
|&emsp;&emsp;weight|||false|number||
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|货物|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cargoBarcode||string||
|cargoValue||number||
|goodsTypeId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|name||string||
|orderId||integer(int64)|integer(int64)|
|quantity||integer(int32)|integer(int32)|
|remark||string||
|totalVolume||number||
|totalWeight||number||
|tranOrderId||integer(int64)|integer(int64)|
|unit||string||
|volume||number||
|weight||number||


**响应示例**:
```javascript
{
	"cargoBarcode": "",
	"cargoValue": 0,
	"goodsTypeId": 0,
	"id": 0,
	"name": "",
	"orderId": 0,
	"quantity": 0,
	"remark": "",
	"totalVolume": 0,
	"totalWeight": 0,
	"tranOrderId": 0,
	"unit": "",
	"volume": 0,
	"weight": 0
}
```


## del


**接口地址**:`/cargo/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||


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


# hot-good-controller


## list


**接口地址**:`/good/hot`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|name|name|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|货物|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cargoBarcode||string||
|cargoValue||number||
|goodsTypeId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|name||string||
|orderId||integer(int64)|integer(int64)|
|quantity||integer(int32)|integer(int32)|
|remark||string||
|totalVolume||number||
|totalWeight||number||
|tranOrderId||integer(int64)|integer(int64)|
|unit||string||
|volume||number||
|weight||number||


**响应示例**:
```javascript
[
	{
		"cargoBarcode": "",
		"cargoValue": 0,
		"goodsTypeId": 0,
		"id": 0,
		"name": "",
		"orderId": 0,
		"quantity": 0,
		"remark": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"tranOrderId": 0,
		"unit": "",
		"volume": 0,
		"weight": 0
	}
]
```


# 订单管理


## 下单


**接口地址**:`/order`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "goodNum": 0,
  "goodsName": "",
  "goodsType": "",
  "mark": "",
  "measureHigh": 0,
  "measureLong": 0,
  "measureWidth": 0,
  "memberId": 0,
  "payMethod": 0,
  "pickUpTime": "",
  "pickupType": 0,
  "receiptAddress": 0,
  "sendAddress": 0,
  "totalVolume": 0,
  "totalWeight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|mailingSaveDTO|mailingSaveDTO|body|true|下单参数|下单参数|
|&emsp;&emsp;goodNum|物品数量||false|integer(int32)||
|&emsp;&emsp;goodsName|物品名称||false|string||
|&emsp;&emsp;goodsType|物品类型||false|string||
|&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;measureHigh|高，单位cm||false|integer(int32)||
|&emsp;&emsp;measureLong|长，单位cm||false|integer(int32)||
|&emsp;&emsp;measureWidth|宽，单位cm||false|integer(int32)||
|&emsp;&emsp;memberId|客户id||false|integer(int64)||
|&emsp;&emsp;payMethod|付款方式,1.预结2到付||false|integer(int32)||
|&emsp;&emsp;pickUpTime|取件时间||false|string(date-time)||
|&emsp;&emsp;pickupType|取件方式||false|integer(int32)||
|&emsp;&emsp;receiptAddress|收件方地址簿id||false|integer(int64)||
|&emsp;&emsp;sendAddress|发件方地址簿id||false|integer(int64)||
|&emsp;&emsp;totalVolume|货品总体积||false|number||
|&emsp;&emsp;totalWeight|货品总重量||false|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|amount||number||
|baseFreight|基础运费|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|createTime||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|distance|距离，单位：米|number(double)|number(double)|
|estimatedArrivalTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|firstWeight|首重价格|number(double)|number(double)|
|id||integer(int64)|integer(int64)|
|isRefund|是否有退款：YES，NO|string||
|keyword|搜索关键词|string||
|mailType|下单类型 1 寄件用户 2收件用户|integer(int32)|integer(int32)|
|mark||string||
|memberId||integer(int64)|integer(int64)|
|orderCargoDto||货物|货物|
|&emsp;&emsp;cargoBarcode||string||
|&emsp;&emsp;cargoValue||number||
|&emsp;&emsp;goodsTypeId||integer(int64)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;name||string||
|&emsp;&emsp;orderId||integer(int64)||
|&emsp;&emsp;quantity||integer(int32)||
|&emsp;&emsp;remark||string||
|&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;tranOrderId||integer(int64)||
|&emsp;&emsp;unit||string||
|&emsp;&emsp;volume||number||
|&emsp;&emsp;weight||number||
|orderType||integer(int32)|integer(int32)|
|page||integer(int32)|integer(int32)|
|pageSize||integer(int32)|integer(int32)|
|paymentMethod||integer(int32)|integer(int32)|
|paymentStatus||integer(int32)|integer(int32)|
|pickupType||integer(int32)|integer(int32)|
|receiverAddress||string||
|receiverAddressId||integer(int64)|integer(int64)|
|receiverCityId||integer(int64)|integer(int64)|
|receiverCountyId||integer(int64)|integer(int64)|
|receiverName||string||
|receiverPhone||string||
|receiverProvinceId||integer(int64)|integer(int64)|
|refund|退款金额【付款后】|number||
|senderAddress||string||
|senderAddressId||integer(int64)|integer(int64)|
|senderCityId||integer(int64)|integer(int64)|
|senderCountyId||integer(int64)|integer(int64)|
|senderName||string||
|senderPhone||string||
|senderProvinceId||integer(int64)|integer(int64)|
|status||integer(int32)|integer(int32)|
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"amount": 0,
	"baseFreight": 0,
	"continuousWeight": 0,
	"createTime": "",
	"currentAgencyId": 0,
	"distance": 0,
	"estimatedArrivalTime": "",
	"estimatedStartTime": "",
	"firstWeight": 0,
	"id": 0,
	"isRefund": "",
	"keyword": "",
	"mailType": 0,
	"mark": "",
	"memberId": 0,
	"orderCargoDto": {
		"cargoBarcode": "",
		"cargoValue": 0,
		"goodsTypeId": 0,
		"id": 0,
		"name": "",
		"orderId": 0,
		"quantity": 0,
		"remark": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"tranOrderId": 0,
		"unit": "",
		"volume": 0,
		"weight": 0
	},
	"orderType": 0,
	"page": 0,
	"pageSize": 0,
	"paymentMethod": 0,
	"paymentStatus": 0,
	"pickupType": 0,
	"receiverAddress": "",
	"receiverAddressId": 0,
	"receiverCityId": 0,
	"receiverCountyId": 0,
	"receiverName": "",
	"receiverPhone": "",
	"receiverProvinceId": 0,
	"refund": 0,
	"senderAddress": "",
	"senderAddressId": 0,
	"senderCityId": 0,
	"senderCountyId": 0,
	"senderName": "",
	"senderPhone": "",
	"senderProvinceId": 0,
	"status": 0,
	"tradingChannel": "",
	"tradingOrderNo": 0,
	"updated": ""
}
```


## 统计


**接口地址**:`/order/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>统计各个状态的数量</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|memberId|memberId|query|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderStatusCountDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|count|数量|integer(int64)|integer(int64)|
|status|状态枚举,可用值:ALL,RECEIVE,SEND|string||
|statusCode|状态编码|integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
	{
		"count": 0,
		"status": "",
		"statusCode": 0
	}
]
```


## findDetailByOrderId


**接口地址**:`/order/detail/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderDetailDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|orderDTO||OrderDTO|OrderDTO|
|&emsp;&emsp;amount||number||
|&emsp;&emsp;baseFreight|基础运费|number(double)||
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;createTime||string(date-time)||
|&emsp;&emsp;currentAgencyId||integer(int64)||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;estimatedArrivalTime||string(date-time)||
|&emsp;&emsp;estimatedStartTime||string(date-time)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;isRefund|是否有退款：YES，NO|string||
|&emsp;&emsp;keyword|搜索关键词|string||
|&emsp;&emsp;mailType|下单类型 1 寄件用户 2收件用户|integer(int32)||
|&emsp;&emsp;mark||string||
|&emsp;&emsp;memberId||integer(int64)||
|&emsp;&emsp;orderCargoDto||货物|货物|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode||string||
|&emsp;&emsp;&emsp;&emsp;cargoValue||number||
|&emsp;&emsp;&emsp;&emsp;goodsTypeId||integer||
|&emsp;&emsp;&emsp;&emsp;id||integer||
|&emsp;&emsp;&emsp;&emsp;name||string||
|&emsp;&emsp;&emsp;&emsp;orderId||integer||
|&emsp;&emsp;&emsp;&emsp;quantity||integer||
|&emsp;&emsp;&emsp;&emsp;remark||string||
|&emsp;&emsp;&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;&emsp;&emsp;tranOrderId||integer||
|&emsp;&emsp;&emsp;&emsp;unit||string||
|&emsp;&emsp;&emsp;&emsp;volume||number||
|&emsp;&emsp;&emsp;&emsp;weight||number||
|&emsp;&emsp;orderType||integer(int32)||
|&emsp;&emsp;page||integer(int32)||
|&emsp;&emsp;pageSize||integer(int32)||
|&emsp;&emsp;paymentMethod||integer(int32)||
|&emsp;&emsp;paymentStatus||integer(int32)||
|&emsp;&emsp;pickupType||integer(int32)||
|&emsp;&emsp;receiverAddress||string||
|&emsp;&emsp;receiverAddressId||integer(int64)||
|&emsp;&emsp;receiverCityId||integer(int64)||
|&emsp;&emsp;receiverCountyId||integer(int64)||
|&emsp;&emsp;receiverName||string||
|&emsp;&emsp;receiverPhone||string||
|&emsp;&emsp;receiverProvinceId||integer(int64)||
|&emsp;&emsp;refund|退款金额【付款后】|number||
|&emsp;&emsp;senderAddress||string||
|&emsp;&emsp;senderAddressId||integer(int64)||
|&emsp;&emsp;senderCityId||integer(int64)||
|&emsp;&emsp;senderCountyId||integer(int64)||
|&emsp;&emsp;senderName||string||
|&emsp;&emsp;senderPhone||string||
|&emsp;&emsp;senderProvinceId||integer(int64)||
|&emsp;&emsp;status||integer(int32)||
|&emsp;&emsp;tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|&emsp;&emsp;tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|orderLocationDTO||位置信息|位置信息|
|&emsp;&emsp;id|主键|integer(int64)||
|&emsp;&emsp;orderId|订单id|integer(int64)||
|&emsp;&emsp;receiveAgentId|接受的终止网点|string||
|&emsp;&emsp;receiveLocation|收货地址坐标|string||
|&emsp;&emsp;sendAgentId|发送起始网点|string||
|&emsp;&emsp;sendLocation|发送地址坐标|string||
|&emsp;&emsp;status|记录状态|string||


**响应示例**:
```javascript
{
	"orderDTO": {
		"amount": 0,
		"baseFreight": 0,
		"continuousWeight": 0,
		"createTime": "",
		"currentAgencyId": 0,
		"distance": 0,
		"estimatedArrivalTime": "",
		"estimatedStartTime": "",
		"firstWeight": 0,
		"id": 0,
		"isRefund": "",
		"keyword": "",
		"mailType": 0,
		"mark": "",
		"memberId": 0,
		"orderCargoDto": {
			"cargoBarcode": "",
			"cargoValue": 0,
			"goodsTypeId": 0,
			"id": 0,
			"name": "",
			"orderId": 0,
			"quantity": 0,
			"remark": "",
			"totalVolume": 0,
			"totalWeight": 0,
			"tranOrderId": 0,
			"unit": "",
			"volume": 0,
			"weight": 0
		},
		"orderType": 0,
		"page": 0,
		"pageSize": 0,
		"paymentMethod": 0,
		"paymentStatus": 0,
		"pickupType": 0,
		"receiverAddress": "",
		"receiverAddressId": 0,
		"receiverCityId": 0,
		"receiverCountyId": 0,
		"receiverName": "",
		"receiverPhone": "",
		"receiverProvinceId": 0,
		"refund": 0,
		"senderAddress": "",
		"senderAddressId": 0,
		"senderCityId": 0,
		"senderCountyId": 0,
		"senderName": "",
		"senderPhone": "",
		"senderProvinceId": 0,
		"status": 0,
		"tradingChannel": "",
		"tradingOrderNo": 0,
		"updated": ""
	},
	"orderLocationDTO": {
		"id": 0,
		"orderId": 0,
		"receiveAgentId": "",
		"receiveLocation": "",
		"sendAgentId": "",
		"sendLocation": "",
		"status": ""
	}
}
```


## findByIds


**接口地址**:`/order/ids`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|ids|query|true|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|amount||number||
|baseFreight|基础运费|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|createTime||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|distance|距离，单位：米|number(double)|number(double)|
|estimatedArrivalTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|firstWeight|首重价格|number(double)|number(double)|
|id||integer(int64)|integer(int64)|
|isRefund|是否有退款：YES，NO|string||
|keyword|搜索关键词|string||
|mailType|下单类型 1 寄件用户 2收件用户|integer(int32)|integer(int32)|
|mark||string||
|memberId||integer(int64)|integer(int64)|
|orderCargoDto||货物|货物|
|&emsp;&emsp;cargoBarcode||string||
|&emsp;&emsp;cargoValue||number||
|&emsp;&emsp;goodsTypeId||integer(int64)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;name||string||
|&emsp;&emsp;orderId||integer(int64)||
|&emsp;&emsp;quantity||integer(int32)||
|&emsp;&emsp;remark||string||
|&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;tranOrderId||integer(int64)||
|&emsp;&emsp;unit||string||
|&emsp;&emsp;volume||number||
|&emsp;&emsp;weight||number||
|orderType||integer(int32)|integer(int32)|
|page||integer(int32)|integer(int32)|
|pageSize||integer(int32)|integer(int32)|
|paymentMethod||integer(int32)|integer(int32)|
|paymentStatus||integer(int32)|integer(int32)|
|pickupType||integer(int32)|integer(int32)|
|receiverAddress||string||
|receiverAddressId||integer(int64)|integer(int64)|
|receiverCityId||integer(int64)|integer(int64)|
|receiverCountyId||integer(int64)|integer(int64)|
|receiverName||string||
|receiverPhone||string||
|receiverProvinceId||integer(int64)|integer(int64)|
|refund|退款金额【付款后】|number||
|senderAddress||string||
|senderAddressId||integer(int64)|integer(int64)|
|senderCityId||integer(int64)|integer(int64)|
|senderCountyId||integer(int64)|integer(int64)|
|senderName||string||
|senderPhone||string||
|senderProvinceId||integer(int64)|integer(int64)|
|status||integer(int32)|integer(int32)|
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"amount": 0,
		"baseFreight": 0,
		"continuousWeight": 0,
		"createTime": "",
		"currentAgencyId": 0,
		"distance": 0,
		"estimatedArrivalTime": "",
		"estimatedStartTime": "",
		"firstWeight": 0,
		"id": 0,
		"isRefund": "",
		"keyword": "",
		"mailType": 0,
		"mark": "",
		"memberId": 0,
		"orderCargoDto": {
			"cargoBarcode": "",
			"cargoValue": 0,
			"goodsTypeId": 0,
			"id": 0,
			"name": "",
			"orderId": 0,
			"quantity": 0,
			"remark": "",
			"totalVolume": 0,
			"totalWeight": 0,
			"tranOrderId": 0,
			"unit": "",
			"volume": 0,
			"weight": 0
		},
		"orderType": 0,
		"page": 0,
		"pageSize": 0,
		"paymentMethod": 0,
		"paymentStatus": 0,
		"pickupType": 0,
		"receiverAddress": "",
		"receiverAddressId": 0,
		"receiverCityId": 0,
		"receiverCountyId": 0,
		"receiverName": "",
		"receiverPhone": "",
		"receiverProvinceId": 0,
		"refund": 0,
		"senderAddress": "",
		"senderAddressId": 0,
		"senderCityId": 0,
		"senderCountyId": 0,
		"senderName": "",
		"senderPhone": "",
		"senderProvinceId": 0,
		"status": 0,
		"tradingChannel": "",
		"tradingOrderNo": 0,
		"updated": ""
	}
]
```


## list


**接口地址**:`/order/list`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "baseFreight": 0,
  "continuousWeight": 0,
  "createTime": "",
  "currentAgencyId": 0,
  "distance": 0,
  "estimatedArrivalTime": "",
  "estimatedStartTime": "",
  "firstWeight": 0,
  "id": 0,
  "isRefund": "",
  "keyword": "",
  "mailType": 0,
  "mark": "",
  "memberId": 0,
  "orderCargoDto": {
    "cargoBarcode": "",
    "cargoValue": 0,
    "goodsTypeId": 0,
    "id": 0,
    "name": "",
    "orderId": 0,
    "quantity": 0,
    "remark": "",
    "totalVolume": 0,
    "totalWeight": 0,
    "tranOrderId": 0,
    "unit": "",
    "volume": 0,
    "weight": 0
  },
  "orderId": "",
  "orderStatus": 0,
  "orderType": 0,
  "page": 1,
  "pageSize": 10,
  "paymentMethod": 0,
  "paymentStatus": 0,
  "pickupType": 0,
  "receiverAddress": "",
  "receiverAddressId": 0,
  "receiverCityId": 0,
  "receiverCountyId": 0,
  "receiverCountyIds": [],
  "receiverName": "",
  "receiverPhone": "",
  "receiverProvinceId": 0,
  "refund": 0,
  "senderAddress": "",
  "senderAddressId": 0,
  "senderCityId": 0,
  "senderCountyId": 0,
  "senderCountyIds": [],
  "senderName": "",
  "senderPhone": "",
  "senderProvinceId": 0,
  "status": 0,
  "tradingChannel": "",
  "tradingOrderNo": 0,
  "updated": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderSearchDTO|orderSearchDTO|body|true|订单模糊搜索参数|订单模糊搜索参数|
|&emsp;&emsp;amount|||false|number||
|&emsp;&emsp;baseFreight|基础运费||false|number(double)||
|&emsp;&emsp;continuousWeight|续重价格||false|number(double)||
|&emsp;&emsp;createTime|||false|string(date-time)||
|&emsp;&emsp;currentAgencyId|||false|integer(int64)||
|&emsp;&emsp;distance|距离，单位：米||false|number(double)||
|&emsp;&emsp;estimatedArrivalTime|||false|string(date-time)||
|&emsp;&emsp;estimatedStartTime|||false|string(date-time)||
|&emsp;&emsp;firstWeight|首重价格||false|number(double)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;isRefund|是否有退款：YES，NO||false|string||
|&emsp;&emsp;keyword|公用搜索字段||false|string||
|&emsp;&emsp;mailType|下单类型 1 寄件用户 2收件用户||false|integer(int32)||
|&emsp;&emsp;mark|||false|string||
|&emsp;&emsp;memberId|客户id||false|integer(int64)||
|&emsp;&emsp;orderCargoDto|||false|货物|货物|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|||false|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|||false|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypeId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;id|||false|integer||
|&emsp;&emsp;&emsp;&emsp;name|||false|string||
|&emsp;&emsp;&emsp;&emsp;orderId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;quantity|||false|integer||
|&emsp;&emsp;&emsp;&emsp;remark|||false|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|||false|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|||false|number||
|&emsp;&emsp;&emsp;&emsp;tranOrderId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;unit|||false|string||
|&emsp;&emsp;&emsp;&emsp;volume|||false|number||
|&emsp;&emsp;&emsp;&emsp;weight|||false|number||
|&emsp;&emsp;orderId|订单编号||false|string||
|&emsp;&emsp;orderStatus|订单状态||true|integer(int32)||
|&emsp;&emsp;orderType|||false|integer(int32)||
|&emsp;&emsp;page|页码||true|integer(int32)||
|&emsp;&emsp;pageSize|总页数||true|integer(int32)||
|&emsp;&emsp;paymentMethod|||false|integer(int32)||
|&emsp;&emsp;paymentStatus|||false|integer(int32)||
|&emsp;&emsp;pickupType|||false|integer(int32)||
|&emsp;&emsp;receiverAddress|||false|string||
|&emsp;&emsp;receiverAddressId|||false|integer(int64)||
|&emsp;&emsp;receiverCityId|收件人所在市Id||false|integer(int64)||
|&emsp;&emsp;receiverCountyId|||false|integer(int64)||
|&emsp;&emsp;receiverCountyIds|收件人所在区Id集合||false|array|integer|
|&emsp;&emsp;receiverName|收件人姓名||false|string||
|&emsp;&emsp;receiverPhone|收件人电话||false|string||
|&emsp;&emsp;receiverProvinceId|收件人所在省份Id||false|integer(int64)||
|&emsp;&emsp;refund|退款金额【付款后】||false|number||
|&emsp;&emsp;senderAddress|||false|string||
|&emsp;&emsp;senderAddressId|||false|integer(int64)||
|&emsp;&emsp;senderCityId|发件人所在市Id||false|integer(int64)||
|&emsp;&emsp;senderCountyId|||false|integer(int64)||
|&emsp;&emsp;senderCountyIds|发件人所在区Id集合||false|array|integer|
|&emsp;&emsp;senderName|发件人姓名||false|string||
|&emsp;&emsp;senderPhone|发件人电话||false|string||
|&emsp;&emsp;senderProvinceId|发件人所在省份Id||false|integer(int64)||
|&emsp;&emsp;status|||false|integer(int32)||
|&emsp;&emsp;tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】||false|string||
|&emsp;&emsp;tradingOrderNo|交易系统订单号【对于三方来说：商户订单】||false|integer(int64)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|amount||number||
|baseFreight|基础运费|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|createTime||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|distance|距离，单位：米|number(double)|number(double)|
|estimatedArrivalTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|firstWeight|首重价格|number(double)|number(double)|
|id||integer(int64)|integer(int64)|
|isRefund|是否有退款：YES，NO|string||
|keyword|搜索关键词|string||
|mailType|下单类型 1 寄件用户 2收件用户|integer(int32)|integer(int32)|
|mark||string||
|memberId||integer(int64)|integer(int64)|
|orderCargoDto||货物|货物|
|&emsp;&emsp;cargoBarcode||string||
|&emsp;&emsp;cargoValue||number||
|&emsp;&emsp;goodsTypeId||integer(int64)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;name||string||
|&emsp;&emsp;orderId||integer(int64)||
|&emsp;&emsp;quantity||integer(int32)||
|&emsp;&emsp;remark||string||
|&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;tranOrderId||integer(int64)||
|&emsp;&emsp;unit||string||
|&emsp;&emsp;volume||number||
|&emsp;&emsp;weight||number||
|orderType||integer(int32)|integer(int32)|
|page||integer(int32)|integer(int32)|
|pageSize||integer(int32)|integer(int32)|
|paymentMethod||integer(int32)|integer(int32)|
|paymentStatus||integer(int32)|integer(int32)|
|pickupType||integer(int32)|integer(int32)|
|receiverAddress||string||
|receiverAddressId||integer(int64)|integer(int64)|
|receiverCityId||integer(int64)|integer(int64)|
|receiverCountyId||integer(int64)|integer(int64)|
|receiverName||string||
|receiverPhone||string||
|receiverProvinceId||integer(int64)|integer(int64)|
|refund|退款金额【付款后】|number||
|senderAddress||string||
|senderAddressId||integer(int64)|integer(int64)|
|senderCityId||integer(int64)|integer(int64)|
|senderCountyId||integer(int64)|integer(int64)|
|senderName||string||
|senderPhone||string||
|senderProvinceId||integer(int64)|integer(int64)|
|status||integer(int32)|integer(int32)|
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"amount": 0,
		"baseFreight": 0,
		"continuousWeight": 0,
		"createTime": "",
		"currentAgencyId": 0,
		"distance": 0,
		"estimatedArrivalTime": "",
		"estimatedStartTime": "",
		"firstWeight": 0,
		"id": 0,
		"isRefund": "",
		"keyword": "",
		"mailType": 0,
		"mark": "",
		"memberId": 0,
		"orderCargoDto": {
			"cargoBarcode": "",
			"cargoValue": 0,
			"goodsTypeId": 0,
			"id": 0,
			"name": "",
			"orderId": 0,
			"quantity": 0,
			"remark": "",
			"totalVolume": 0,
			"totalWeight": 0,
			"tranOrderId": 0,
			"unit": "",
			"volume": 0,
			"weight": 0
		},
		"orderType": 0,
		"page": 0,
		"pageSize": 0,
		"paymentMethod": 0,
		"paymentStatus": 0,
		"pickupType": 0,
		"receiverAddress": "",
		"receiverAddressId": 0,
		"receiverCityId": 0,
		"receiverCountyId": 0,
		"receiverName": "",
		"receiverPhone": "",
		"receiverProvinceId": 0,
		"refund": 0,
		"senderAddress": "",
		"senderAddressId": 0,
		"senderCityId": 0,
		"senderCountyId": 0,
		"senderName": "",
		"senderPhone": "",
		"senderProvinceId": 0,
		"status": 0,
		"tradingChannel": "",
		"tradingOrderNo": 0,
		"updated": ""
	}
]
```


## findOrderLocationByOrderId


**接口地址**:`/order/location/{orderId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderId|orderId|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|位置信息|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|id|主键|integer(int64)|integer(int64)|
|orderId|订单id|integer(int64)|integer(int64)|
|receiveAgentId|接受的终止网点|string||
|receiveLocation|收货地址坐标|string||
|sendAgentId|发送起始网点|string||
|sendLocation|发送地址坐标|string||
|status|记录状态|string||


**响应示例**:
```javascript
{
	"id": 0,
	"orderId": 0,
	"receiveAgentId": "",
	"receiveLocation": "",
	"sendAgentId": "",
	"sendLocation": "",
	"status": ""
}
```


## findOrderLocationByOrderIds


**接口地址**:`/order/locations`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderIds|orderIds|query|true|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|位置信息|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|id|主键|integer(int64)|integer(int64)|
|orderId|订单id|integer(int64)|integer(int64)|
|receiveAgentId|接受的终止网点|string||
|receiveLocation|收货地址坐标|string||
|sendAgentId|发送起始网点|string||
|sendLocation|发送地址坐标|string||
|status|记录状态|string||


**响应示例**:
```javascript
[
	{
		"id": 0,
		"orderId": 0,
		"receiveAgentId": "",
		"receiveLocation": "",
		"sendAgentId": "",
		"sendLocation": "",
		"status": ""
	}
]
```


## orderPickup


**接口地址**:`/order/orderPickup`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "goodName": "",
  "id": 0,
  "payMethod": 0,
  "remark": "",
  "volume": 0,
  "weight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderPickupDTO|orderPickupDTO|body|true|取件模型|取件模型|
|&emsp;&emsp;amount|金额||true|number||
|&emsp;&emsp;goodName|物品名称||false|string||
|&emsp;&emsp;id|订单Id||true|integer(int64)||
|&emsp;&emsp;payMethod|付款方式,1.寄付，2到付||true|integer(int32)||
|&emsp;&emsp;remark|备注||false|string||
|&emsp;&emsp;volume|体积，单位m^3||true|number||
|&emsp;&emsp;weight|重量，单位kg||true|number||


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


## findByPage


**接口地址**:`/order/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "baseFreight": 0,
  "continuousWeight": 0,
  "createTime": "",
  "currentAgencyId": 0,
  "distance": 0,
  "estimatedArrivalTime": "",
  "estimatedStartTime": "",
  "firstWeight": 0,
  "id": 0,
  "isRefund": "",
  "keyword": "",
  "mailType": 0,
  "mark": "",
  "memberId": 0,
  "orderCargoDto": {
    "cargoBarcode": "",
    "cargoValue": 0,
    "goodsTypeId": 0,
    "id": 0,
    "name": "",
    "orderId": 0,
    "quantity": 0,
    "remark": "",
    "totalVolume": 0,
    "totalWeight": 0,
    "tranOrderId": 0,
    "unit": "",
    "volume": 0,
    "weight": 0
  },
  "orderType": 0,
  "page": 0,
  "pageSize": 0,
  "paymentMethod": 0,
  "paymentStatus": 0,
  "pickupType": 0,
  "receiverAddress": "",
  "receiverAddressId": 0,
  "receiverCityId": 0,
  "receiverCountyId": 0,
  "receiverName": "",
  "receiverPhone": "",
  "receiverProvinceId": 0,
  "refund": 0,
  "senderAddress": "",
  "senderAddressId": 0,
  "senderCityId": 0,
  "senderCountyId": 0,
  "senderName": "",
  "senderPhone": "",
  "senderProvinceId": 0,
  "status": 0,
  "tradingChannel": "",
  "tradingOrderNo": 0,
  "updated": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderDTO|orderDTO|body|true|OrderDTO|OrderDTO|
|&emsp;&emsp;amount|||false|number||
|&emsp;&emsp;baseFreight|基础运费||false|number(double)||
|&emsp;&emsp;continuousWeight|续重价格||false|number(double)||
|&emsp;&emsp;createTime|||false|string(date-time)||
|&emsp;&emsp;currentAgencyId|||false|integer(int64)||
|&emsp;&emsp;distance|距离，单位：米||false|number(double)||
|&emsp;&emsp;estimatedArrivalTime|||false|string(date-time)||
|&emsp;&emsp;estimatedStartTime|||false|string(date-time)||
|&emsp;&emsp;firstWeight|首重价格||false|number(double)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;isRefund|是否有退款：YES，NO||false|string||
|&emsp;&emsp;keyword|搜索关键词||false|string||
|&emsp;&emsp;mailType|下单类型 1 寄件用户 2收件用户||false|integer(int32)||
|&emsp;&emsp;mark|||false|string||
|&emsp;&emsp;memberId|||false|integer(int64)||
|&emsp;&emsp;orderCargoDto|||false|货物|货物|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|||false|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|||false|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypeId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;id|||false|integer||
|&emsp;&emsp;&emsp;&emsp;name|||false|string||
|&emsp;&emsp;&emsp;&emsp;orderId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;quantity|||false|integer||
|&emsp;&emsp;&emsp;&emsp;remark|||false|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|||false|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|||false|number||
|&emsp;&emsp;&emsp;&emsp;tranOrderId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;unit|||false|string||
|&emsp;&emsp;&emsp;&emsp;volume|||false|number||
|&emsp;&emsp;&emsp;&emsp;weight|||false|number||
|&emsp;&emsp;orderType|||false|integer(int32)||
|&emsp;&emsp;page|||false|integer(int32)||
|&emsp;&emsp;pageSize|||false|integer(int32)||
|&emsp;&emsp;paymentMethod|||false|integer(int32)||
|&emsp;&emsp;paymentStatus|||false|integer(int32)||
|&emsp;&emsp;pickupType|||false|integer(int32)||
|&emsp;&emsp;receiverAddress|||false|string||
|&emsp;&emsp;receiverAddressId|||false|integer(int64)||
|&emsp;&emsp;receiverCityId|||false|integer(int64)||
|&emsp;&emsp;receiverCountyId|||false|integer(int64)||
|&emsp;&emsp;receiverName|||false|string||
|&emsp;&emsp;receiverPhone|||false|string||
|&emsp;&emsp;receiverProvinceId|||false|integer(int64)||
|&emsp;&emsp;refund|退款金额【付款后】||false|number||
|&emsp;&emsp;senderAddress|||false|string||
|&emsp;&emsp;senderAddressId|||false|integer(int64)||
|&emsp;&emsp;senderCityId|||false|integer(int64)||
|&emsp;&emsp;senderCountyId|||false|integer(int64)||
|&emsp;&emsp;senderName|||false|string||
|&emsp;&emsp;senderPhone|||false|string||
|&emsp;&emsp;senderProvinceId|||false|integer(int64)||
|&emsp;&emsp;status|||false|integer(int32)||
|&emsp;&emsp;tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】||false|string||
|&emsp;&emsp;tradingOrderNo|交易系统订单号【对于三方来说：商户订单】||false|integer(int64)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«OrderDTO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|OrderDTO|
|&emsp;&emsp;amount||number||
|&emsp;&emsp;baseFreight|基础运费|number(double)||
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;createTime||string(date-time)||
|&emsp;&emsp;currentAgencyId||integer(int64)||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;estimatedArrivalTime||string(date-time)||
|&emsp;&emsp;estimatedStartTime||string(date-time)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;isRefund|是否有退款：YES，NO|string||
|&emsp;&emsp;keyword|搜索关键词|string||
|&emsp;&emsp;mailType|下单类型 1 寄件用户 2收件用户|integer(int32)||
|&emsp;&emsp;mark||string||
|&emsp;&emsp;memberId||integer(int64)||
|&emsp;&emsp;orderCargoDto||货物|货物|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode||string||
|&emsp;&emsp;&emsp;&emsp;cargoValue||number||
|&emsp;&emsp;&emsp;&emsp;goodsTypeId||integer||
|&emsp;&emsp;&emsp;&emsp;id||integer||
|&emsp;&emsp;&emsp;&emsp;name||string||
|&emsp;&emsp;&emsp;&emsp;orderId||integer||
|&emsp;&emsp;&emsp;&emsp;quantity||integer||
|&emsp;&emsp;&emsp;&emsp;remark||string||
|&emsp;&emsp;&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;&emsp;&emsp;tranOrderId||integer||
|&emsp;&emsp;&emsp;&emsp;unit||string||
|&emsp;&emsp;&emsp;&emsp;volume||number||
|&emsp;&emsp;&emsp;&emsp;weight||number||
|&emsp;&emsp;orderType||integer(int32)||
|&emsp;&emsp;page||integer(int32)||
|&emsp;&emsp;pageSize||integer(int32)||
|&emsp;&emsp;paymentMethod||integer(int32)||
|&emsp;&emsp;paymentStatus||integer(int32)||
|&emsp;&emsp;pickupType||integer(int32)||
|&emsp;&emsp;receiverAddress||string||
|&emsp;&emsp;receiverAddressId||integer(int64)||
|&emsp;&emsp;receiverCityId||integer(int64)||
|&emsp;&emsp;receiverCountyId||integer(int64)||
|&emsp;&emsp;receiverName||string||
|&emsp;&emsp;receiverPhone||string||
|&emsp;&emsp;receiverProvinceId||integer(int64)||
|&emsp;&emsp;refund|退款金额【付款后】|number||
|&emsp;&emsp;senderAddress||string||
|&emsp;&emsp;senderAddressId||integer(int64)||
|&emsp;&emsp;senderCityId||integer(int64)||
|&emsp;&emsp;senderCountyId||integer(int64)||
|&emsp;&emsp;senderName||string||
|&emsp;&emsp;senderPhone||string||
|&emsp;&emsp;senderProvinceId||integer(int64)||
|&emsp;&emsp;status||integer(int32)||
|&emsp;&emsp;tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|&emsp;&emsp;tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"amount": 0,
			"baseFreight": 0,
			"continuousWeight": 0,
			"createTime": "",
			"currentAgencyId": 0,
			"distance": 0,
			"estimatedArrivalTime": "",
			"estimatedStartTime": "",
			"firstWeight": 0,
			"id": 0,
			"isRefund": "",
			"keyword": "",
			"mailType": 0,
			"mark": "",
			"memberId": 0,
			"orderCargoDto": {
				"cargoBarcode": "",
				"cargoValue": 0,
				"goodsTypeId": 0,
				"id": 0,
				"name": "",
				"orderId": 0,
				"quantity": 0,
				"remark": "",
				"totalVolume": 0,
				"totalWeight": 0,
				"tranOrderId": 0,
				"unit": "",
				"volume": 0,
				"weight": 0
			},
			"orderType": 0,
			"page": 0,
			"pageSize": 0,
			"paymentMethod": 0,
			"paymentStatus": 0,
			"pickupType": 0,
			"receiverAddress": "",
			"receiverAddressId": 0,
			"receiverCityId": 0,
			"receiverCountyId": 0,
			"receiverName": "",
			"receiverPhone": "",
			"receiverProvinceId": 0,
			"refund": 0,
			"senderAddress": "",
			"senderAddressId": 0,
			"senderCityId": 0,
			"senderCountyId": 0,
			"senderName": "",
			"senderPhone": "",
			"senderProvinceId": 0,
			"status": 0,
			"tradingChannel": "",
			"tradingOrderNo": 0,
			"updated": ""
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 预估总价


**接口地址**:`/order/totalPrice`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "goodNum": 0,
  "goodsName": "",
  "goodsType": "",
  "mark": "",
  "measureHigh": 0,
  "measureLong": 0,
  "measureWidth": 0,
  "memberId": 0,
  "payMethod": 0,
  "pickUpTime": "",
  "pickupType": 0,
  "receiptAddress": 0,
  "sendAddress": 0,
  "totalVolume": 0,
  "totalWeight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|mailingSaveDTO|mailingSaveDTO|body|true|下单参数|下单参数|
|&emsp;&emsp;goodNum|物品数量||false|integer(int32)||
|&emsp;&emsp;goodsName|物品名称||false|string||
|&emsp;&emsp;goodsType|物品类型||false|string||
|&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;measureHigh|高，单位cm||false|integer(int32)||
|&emsp;&emsp;measureLong|长，单位cm||false|integer(int32)||
|&emsp;&emsp;measureWidth|宽，单位cm||false|integer(int32)||
|&emsp;&emsp;memberId|客户id||false|integer(int64)||
|&emsp;&emsp;payMethod|付款方式,1.预结2到付||false|integer(int32)||
|&emsp;&emsp;pickUpTime|取件时间||false|string(date-time)||
|&emsp;&emsp;pickupType|取件方式||false|integer(int32)||
|&emsp;&emsp;receiptAddress|收件方地址簿id||false|integer(int64)||
|&emsp;&emsp;sendAddress|发件方地址簿id||false|integer(int64)||
|&emsp;&emsp;totalVolume|货品总体积||false|number||
|&emsp;&emsp;totalWeight|货品总重量||false|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderCarriageDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽|array||
|baseFreight|基础运费|number(double)|number(double)|
|computeWeight|计算重量|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|created|创建时间|string(date-time)|string(date-time)|
|expense|运费|number(double)|number(double)|
|firstWeight|首重价格|number(double)|number(double)|
|id|主键|integer(int64)|integer(int64)|
|lightThrowingCoefficient|轻抛系数|integer(int32)|integer(int32)|
|templateType|模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省|integer(int32)|integer(int32)|
|transportType|运送类型：1-普快，2-特快|integer(int32)|integer(int32)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"associatedCityList": [],
	"baseFreight": 0,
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


## updateStatus


**接口地址**:`/order/updateStatus`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|code|code|query|true|integer(int32)||
|orderId|orderId|query|true|array|integer|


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


## findById


**接口地址**:`/order/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|amount||number||
|baseFreight|基础运费|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|createTime||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|distance|距离，单位：米|number(double)|number(double)|
|estimatedArrivalTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|firstWeight|首重价格|number(double)|number(double)|
|id||integer(int64)|integer(int64)|
|isRefund|是否有退款：YES，NO|string||
|keyword|搜索关键词|string||
|mailType|下单类型 1 寄件用户 2收件用户|integer(int32)|integer(int32)|
|mark||string||
|memberId||integer(int64)|integer(int64)|
|orderCargoDto||货物|货物|
|&emsp;&emsp;cargoBarcode||string||
|&emsp;&emsp;cargoValue||number||
|&emsp;&emsp;goodsTypeId||integer(int64)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;name||string||
|&emsp;&emsp;orderId||integer(int64)||
|&emsp;&emsp;quantity||integer(int32)||
|&emsp;&emsp;remark||string||
|&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;tranOrderId||integer(int64)||
|&emsp;&emsp;unit||string||
|&emsp;&emsp;volume||number||
|&emsp;&emsp;weight||number||
|orderType||integer(int32)|integer(int32)|
|page||integer(int32)|integer(int32)|
|pageSize||integer(int32)|integer(int32)|
|paymentMethod||integer(int32)|integer(int32)|
|paymentStatus||integer(int32)|integer(int32)|
|pickupType||integer(int32)|integer(int32)|
|receiverAddress||string||
|receiverAddressId||integer(int64)|integer(int64)|
|receiverCityId||integer(int64)|integer(int64)|
|receiverCountyId||integer(int64)|integer(int64)|
|receiverName||string||
|receiverPhone||string||
|receiverProvinceId||integer(int64)|integer(int64)|
|refund|退款金额【付款后】|number||
|senderAddress||string||
|senderAddressId||integer(int64)|integer(int64)|
|senderCityId||integer(int64)|integer(int64)|
|senderCountyId||integer(int64)|integer(int64)|
|senderName||string||
|senderPhone||string||
|senderProvinceId||integer(int64)|integer(int64)|
|status||integer(int32)|integer(int32)|
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"amount": 0,
	"baseFreight": 0,
	"continuousWeight": 0,
	"createTime": "",
	"currentAgencyId": 0,
	"distance": 0,
	"estimatedArrivalTime": "",
	"estimatedStartTime": "",
	"firstWeight": 0,
	"id": 0,
	"isRefund": "",
	"keyword": "",
	"mailType": 0,
	"mark": "",
	"memberId": 0,
	"orderCargoDto": {
		"cargoBarcode": "",
		"cargoValue": 0,
		"goodsTypeId": 0,
		"id": 0,
		"name": "",
		"orderId": 0,
		"quantity": 0,
		"remark": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"tranOrderId": 0,
		"unit": "",
		"volume": 0,
		"weight": 0
	},
	"orderType": 0,
	"page": 0,
	"pageSize": 0,
	"paymentMethod": 0,
	"paymentStatus": 0,
	"pickupType": 0,
	"receiverAddress": "",
	"receiverAddressId": 0,
	"receiverCityId": 0,
	"receiverCountyId": 0,
	"receiverName": "",
	"receiverPhone": "",
	"receiverProvinceId": 0,
	"refund": 0,
	"senderAddress": "",
	"senderAddressId": 0,
	"senderCityId": 0,
	"senderCountyId": 0,
	"senderName": "",
	"senderPhone": "",
	"senderProvinceId": 0,
	"status": 0,
	"tradingChannel": "",
	"tradingOrderNo": 0,
	"updated": ""
}
```


## updateById


**接口地址**:`/order/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "baseFreight": 0,
  "continuousWeight": 0,
  "createTime": "",
  "currentAgencyId": 0,
  "distance": 0,
  "estimatedArrivalTime": "",
  "estimatedStartTime": "",
  "firstWeight": 0,
  "id": 0,
  "isRefund": "",
  "keyword": "",
  "mailType": 0,
  "mark": "",
  "memberId": 0,
  "orderCargoDto": {
    "cargoBarcode": "",
    "cargoValue": 0,
    "goodsTypeId": 0,
    "id": 0,
    "name": "",
    "orderId": 0,
    "quantity": 0,
    "remark": "",
    "totalVolume": 0,
    "totalWeight": 0,
    "tranOrderId": 0,
    "unit": "",
    "volume": 0,
    "weight": 0
  },
  "orderType": 0,
  "page": 0,
  "pageSize": 0,
  "paymentMethod": 0,
  "paymentStatus": 0,
  "pickupType": 0,
  "receiverAddress": "",
  "receiverAddressId": 0,
  "receiverCityId": 0,
  "receiverCountyId": 0,
  "receiverName": "",
  "receiverPhone": "",
  "receiverProvinceId": 0,
  "refund": 0,
  "senderAddress": "",
  "senderAddressId": 0,
  "senderCityId": 0,
  "senderCountyId": 0,
  "senderName": "",
  "senderPhone": "",
  "senderProvinceId": 0,
  "status": 0,
  "tradingChannel": "",
  "tradingOrderNo": 0,
  "updated": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||
|orderDTO|orderDTO|body|true|OrderDTO|OrderDTO|
|&emsp;&emsp;amount|||false|number||
|&emsp;&emsp;baseFreight|基础运费||false|number(double)||
|&emsp;&emsp;continuousWeight|续重价格||false|number(double)||
|&emsp;&emsp;createTime|||false|string(date-time)||
|&emsp;&emsp;currentAgencyId|||false|integer(int64)||
|&emsp;&emsp;distance|距离，单位：米||false|number(double)||
|&emsp;&emsp;estimatedArrivalTime|||false|string(date-time)||
|&emsp;&emsp;estimatedStartTime|||false|string(date-time)||
|&emsp;&emsp;firstWeight|首重价格||false|number(double)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;isRefund|是否有退款：YES，NO||false|string||
|&emsp;&emsp;keyword|搜索关键词||false|string||
|&emsp;&emsp;mailType|下单类型 1 寄件用户 2收件用户||false|integer(int32)||
|&emsp;&emsp;mark|||false|string||
|&emsp;&emsp;memberId|||false|integer(int64)||
|&emsp;&emsp;orderCargoDto|||false|货物|货物|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|||false|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|||false|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypeId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;id|||false|integer||
|&emsp;&emsp;&emsp;&emsp;name|||false|string||
|&emsp;&emsp;&emsp;&emsp;orderId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;quantity|||false|integer||
|&emsp;&emsp;&emsp;&emsp;remark|||false|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|||false|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|||false|number||
|&emsp;&emsp;&emsp;&emsp;tranOrderId|||false|integer||
|&emsp;&emsp;&emsp;&emsp;unit|||false|string||
|&emsp;&emsp;&emsp;&emsp;volume|||false|number||
|&emsp;&emsp;&emsp;&emsp;weight|||false|number||
|&emsp;&emsp;orderType|||false|integer(int32)||
|&emsp;&emsp;page|||false|integer(int32)||
|&emsp;&emsp;pageSize|||false|integer(int32)||
|&emsp;&emsp;paymentMethod|||false|integer(int32)||
|&emsp;&emsp;paymentStatus|||false|integer(int32)||
|&emsp;&emsp;pickupType|||false|integer(int32)||
|&emsp;&emsp;receiverAddress|||false|string||
|&emsp;&emsp;receiverAddressId|||false|integer(int64)||
|&emsp;&emsp;receiverCityId|||false|integer(int64)||
|&emsp;&emsp;receiverCountyId|||false|integer(int64)||
|&emsp;&emsp;receiverName|||false|string||
|&emsp;&emsp;receiverPhone|||false|string||
|&emsp;&emsp;receiverProvinceId|||false|integer(int64)||
|&emsp;&emsp;refund|退款金额【付款后】||false|number||
|&emsp;&emsp;senderAddress|||false|string||
|&emsp;&emsp;senderAddressId|||false|integer(int64)||
|&emsp;&emsp;senderCityId|||false|integer(int64)||
|&emsp;&emsp;senderCountyId|||false|integer(int64)||
|&emsp;&emsp;senderName|||false|string||
|&emsp;&emsp;senderPhone|||false|string||
|&emsp;&emsp;senderProvinceId|||false|integer(int64)||
|&emsp;&emsp;status|||false|integer(int32)||
|&emsp;&emsp;tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】||false|string||
|&emsp;&emsp;tradingOrderNo|交易系统订单号【对于三方来说：商户订单】||false|integer(int64)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|amount||number||
|baseFreight|基础运费|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|createTime||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|distance|距离，单位：米|number(double)|number(double)|
|estimatedArrivalTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|firstWeight|首重价格|number(double)|number(double)|
|id||integer(int64)|integer(int64)|
|isRefund|是否有退款：YES，NO|string||
|keyword|搜索关键词|string||
|mailType|下单类型 1 寄件用户 2收件用户|integer(int32)|integer(int32)|
|mark||string||
|memberId||integer(int64)|integer(int64)|
|orderCargoDto||货物|货物|
|&emsp;&emsp;cargoBarcode||string||
|&emsp;&emsp;cargoValue||number||
|&emsp;&emsp;goodsTypeId||integer(int64)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;name||string||
|&emsp;&emsp;orderId||integer(int64)||
|&emsp;&emsp;quantity||integer(int32)||
|&emsp;&emsp;remark||string||
|&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;tranOrderId||integer(int64)||
|&emsp;&emsp;unit||string||
|&emsp;&emsp;volume||number||
|&emsp;&emsp;weight||number||
|orderType||integer(int32)|integer(int32)|
|page||integer(int32)|integer(int32)|
|pageSize||integer(int32)|integer(int32)|
|paymentMethod||integer(int32)|integer(int32)|
|paymentStatus||integer(int32)|integer(int32)|
|pickupType||integer(int32)|integer(int32)|
|receiverAddress||string||
|receiverAddressId||integer(int64)|integer(int64)|
|receiverCityId||integer(int64)|integer(int64)|
|receiverCountyId||integer(int64)|integer(int64)|
|receiverName||string||
|receiverPhone||string||
|receiverProvinceId||integer(int64)|integer(int64)|
|refund|退款金额【付款后】|number||
|senderAddress||string||
|senderAddressId||integer(int64)|integer(int64)|
|senderCityId||integer(int64)|integer(int64)|
|senderCountyId||integer(int64)|integer(int64)|
|senderName||string||
|senderPhone||string||
|senderProvinceId||integer(int64)|integer(int64)|
|status||integer(int32)|integer(int32)|
|tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"amount": 0,
	"baseFreight": 0,
	"continuousWeight": 0,
	"createTime": "",
	"currentAgencyId": 0,
	"distance": 0,
	"estimatedArrivalTime": "",
	"estimatedStartTime": "",
	"firstWeight": 0,
	"id": 0,
	"isRefund": "",
	"keyword": "",
	"mailType": 0,
	"mark": "",
	"memberId": 0,
	"orderCargoDto": {
		"cargoBarcode": "",
		"cargoValue": 0,
		"goodsTypeId": 0,
		"id": 0,
		"name": "",
		"orderId": 0,
		"quantity": 0,
		"remark": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"tranOrderId": 0,
		"unit": "",
		"volume": 0,
		"weight": 0
	},
	"orderType": 0,
	"page": 0,
	"pageSize": 0,
	"paymentMethod": 0,
	"paymentStatus": 0,
	"pickupType": 0,
	"receiverAddress": "",
	"receiverAddressId": 0,
	"receiverCityId": 0,
	"receiverCountyId": 0,
	"receiverName": "",
	"receiverPhone": "",
	"receiverProvinceId": 0,
	"refund": 0,
	"senderAddress": "",
	"senderAddressId": 0,
	"senderCityId": 0,
	"senderCountyId": 0,
	"senderName": "",
	"senderPhone": "",
	"senderProvinceId": 0,
	"status": 0,
	"tradingChannel": "",
	"tradingOrderNo": 0,
	"updated": ""
}
```