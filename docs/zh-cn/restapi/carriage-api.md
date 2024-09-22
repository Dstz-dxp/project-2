# 神领物流 - 运费微服务接口文档


**简介**:神领物流 - 运费微服务接口文档


**HOST**:sl-express-ms-carriage-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 运费管理


## 运费模板列表


**接口地址**:`/carriages`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|CarriageDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽|array||
|computeWeight|计费重量，单位：kg|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|created|创建时间|string(date-time)|string(date-time)|
|expense|运费|number(double)|number(double)|
|firstWeight|首重价格|number(double)|number(double)|
|id|运费模板id|integer(int64)|integer(int64)|
|lightThrowingCoefficient|轻抛系数|integer(int32)|integer(int32)|
|templateType|模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省|integer(int32)|integer(int32)|
|transportType|运送类型：1-普快，2-特快|integer(int32)|integer(int32)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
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
]
```


## 新增-修改运费模板


**接口地址**:`/carriages`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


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


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|carriageDto|carriageDto|body|true|CarriageDTO|CarriageDTO|
|&emsp;&emsp;associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽||true|array|string|
|&emsp;&emsp;computeWeight|计费重量，单位：kg||false|number(double)||
|&emsp;&emsp;continuousWeight|续重价格||true|number(double)||
|&emsp;&emsp;created|创建时间||false|string(date-time)||
|&emsp;&emsp;expense|运费||false|number(double)||
|&emsp;&emsp;firstWeight|首重价格||true|number(double)||
|&emsp;&emsp;id|运费模板id||false|integer(int64)||
|&emsp;&emsp;lightThrowingCoefficient|轻抛系数||true|integer(int32)||
|&emsp;&emsp;templateType|模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省||true|integer(int32)||
|&emsp;&emsp;transportType|运送类型：1-普快，2-特快||true|integer(int32)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|CarriageDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽|array||
|computeWeight|计费重量，单位：kg|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|created|创建时间|string(date-time)|string(date-time)|
|expense|运费|number(double)|number(double)|
|firstWeight|首重价格|number(double)|number(double)|
|id|运费模板id|integer(int64)|integer(int64)|
|lightThrowingCoefficient|轻抛系数|integer(int32)|integer(int32)|
|templateType|模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省|integer(int32)|integer(int32)|
|transportType|运送类型：1-普快，2-特快|integer(int32)|integer(int32)|
|updated|更新时间|string(date-time)|string(date-time)|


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


## 运费计算


**接口地址**:`/carriages/compute`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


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


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|waybillDTO|waybillDTO|body|true|WaybillDTO|WaybillDTO|
|&emsp;&emsp;measureHigh|高，单位cm||false|integer(int32)||
|&emsp;&emsp;measureLong|长，单位cm||false|integer(int32)||
|&emsp;&emsp;measureWidth|宽，单位cm||false|integer(int32)||
|&emsp;&emsp;receiverCityId|收件地址id，市级||true|integer(int64)||
|&emsp;&emsp;senderCityId|寄件地址id，市级||true|integer(int64)||
|&emsp;&emsp;volume|体积，单位cm^3||false|integer(int32)||
|&emsp;&emsp;weight|重量，单位kg||true|number(double)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|CarriageDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽|array||
|computeWeight|计费重量，单位：kg|number(double)|number(double)|
|continuousWeight|续重价格|number(double)|number(double)|
|created|创建时间|string(date-time)|string(date-time)|
|expense|运费|number(double)|number(double)|
|firstWeight|首重价格|number(double)|number(double)|
|id|运费模板id|integer(int64)|integer(int64)|
|lightThrowingCoefficient|轻抛系数|integer(int32)|integer(int32)|
|templateType|模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省|integer(int32)|integer(int32)|
|transportType|运送类型：1-普快，2-特快|integer(int32)|integer(int32)|
|updated|更新时间|string(date-time)|string(date-time)|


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


## 删除运费模板


**接口地址**:`/carriages/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运费模板id|path|true|string||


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