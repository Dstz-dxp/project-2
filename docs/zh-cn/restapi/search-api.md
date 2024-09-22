# 神领物流 - 搜索微服务接口文档


**简介**:神领物流 - 搜索微服务接口文档


**HOST**:sl-express-ms-search-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 快递员任务


## 新增-全量修改快递员任务


**接口地址**:`/courierSearch`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "actualEndTime": "",
  "actualStartTime": "",
  "address": "",
  "agencyId": 0,
  "courierId": 0,
  "created": "",
  "estimatedEndTime": "",
  "estimatedStartTime": "",
  "id": 0,
  "isDeleted": 0,
  "name": "",
  "orderId": 0,
  "phone": "",
  "status": 0,
  "taskType": 0,
  "transportOrderId": "",
  "updated": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|courierTaskDTO|courierTaskDTO|body|true|快递员任务|快递员任务|
|&emsp;&emsp;actualEndTime|实际结束时间||false|string(date-time)||
|&emsp;&emsp;actualStartTime|实际开始时间||false|string(date-time)||
|&emsp;&emsp;address|地址||false|string||
|&emsp;&emsp;agencyId|机构id||false|integer(int64)||
|&emsp;&emsp;courierId|快递员id||false|integer(int64)||
|&emsp;&emsp;created|创建时间||false|string(date-time)||
|&emsp;&emsp;estimatedEndTime|预计结束时间||false|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计开始时间||false|string(date-time)||
|&emsp;&emsp;id|取派件任务id||false|integer(int64)||
|&emsp;&emsp;isDeleted|是否删除,0-否，1-是||false|integer(int32)||
|&emsp;&emsp;name|姓名||false|string||
|&emsp;&emsp;orderId|订单id||false|integer(int64)||
|&emsp;&emsp;phone|电话||false|string||
|&emsp;&emsp;status|任务状态，1-新任务，2-已完成，3-已取消||false|integer(int32)||
|&emsp;&emsp;taskType|任务类型，1-取件，2-派件||false|integer(int32)||
|&emsp;&emsp;transportOrderId|运单id||false|string||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||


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


## 根据订单id查询快递员任务


**接口地址**:`/courierSearch/findByOrderId/{orderId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderId|订单id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|快递员任务|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualEndTime|实际结束时间|string(date-time)|string(date-time)|
|actualStartTime|实际开始时间|string(date-time)|string(date-time)|
|address|地址|string||
|agencyId|机构id|integer(int64)|integer(int64)|
|courierId|快递员id|integer(int64)|integer(int64)|
|created|创建时间|string(date-time)|string(date-time)|
|estimatedEndTime|预计结束时间|string(date-time)|string(date-time)|
|estimatedStartTime|预计开始时间|string(date-time)|string(date-time)|
|id|取派件任务id|integer(int64)|integer(int64)|
|isDeleted|是否删除,0-否，1-是|integer(int32)|integer(int32)|
|name|姓名|string||
|orderId|订单id|integer(int64)|integer(int64)|
|phone|电话|string||
|status|任务状态，1-新任务，2-已完成，3-已取消|integer(int32)|integer(int32)|
|taskType|任务类型，1-取件，2-派件|integer(int32)|integer(int32)|
|transportOrderId|运单id|string||
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"actualEndTime": "",
		"actualStartTime": "",
		"address": "",
		"agencyId": 0,
		"courierId": 0,
		"created": "",
		"estimatedEndTime": "",
		"estimatedStartTime": "",
		"id": 0,
		"isDeleted": 0,
		"name": "",
		"orderId": 0,
		"phone": "",
		"status": 0,
		"taskType": 0,
		"transportOrderId": "",
		"updated": ""
	}
]
```


## 初始化同步数据到es,仅适用于少量数据


**接口地址**:`/courierSearch/init`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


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


## 分页查询


**接口地址**:`/courierSearch/pageQuery`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "courierId": 0,
  "keyword": "",
  "page": 1,
  "pgeSize": 10,
  "status": 0,
  "taskType": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|pageQueryDTO|pageQueryDTO|body|true|快递员任务分页查询|快递员任务分页查询|
|&emsp;&emsp;courierId|快递员id||true|integer(int64)||
|&emsp;&emsp;keyword|关键词;可以是运单号、手机号、姓名、地址等字段||true|string||
|&emsp;&emsp;page|页码||true|integer(int32)||
|&emsp;&emsp;pgeSize|页面大小||true|integer(int32)||
|&emsp;&emsp;status|任务状态，1-新任务，2-已完成，3-已取消||false|integer(int32)||
|&emsp;&emsp;taskType|任务类型，1-取件，2-派件||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«快递员任务»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|快递员任务|
|&emsp;&emsp;actualEndTime|实际结束时间|string(date-time)||
|&emsp;&emsp;actualStartTime|实际开始时间|string(date-time)||
|&emsp;&emsp;address|地址|string||
|&emsp;&emsp;agencyId|机构id|integer(int64)||
|&emsp;&emsp;courierId|快递员id|integer(int64)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;estimatedEndTime|预计结束时间|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计开始时间|string(date-time)||
|&emsp;&emsp;id|取派件任务id|integer(int64)||
|&emsp;&emsp;isDeleted|是否删除,0-否，1-是|integer(int32)||
|&emsp;&emsp;name|姓名|string||
|&emsp;&emsp;orderId|订单id|integer(int64)||
|&emsp;&emsp;phone|电话|string||
|&emsp;&emsp;status|任务状态，1-新任务，2-已完成，3-已取消|integer(int32)||
|&emsp;&emsp;taskType|任务类型，1-取件，2-派件|integer(int32)||
|&emsp;&emsp;transportOrderId|运单id|string||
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
			"actualEndTime": "",
			"actualStartTime": "",
			"address": "",
			"agencyId": 0,
			"courierId": 0,
			"created": "",
			"estimatedEndTime": "",
			"estimatedStartTime": "",
			"id": 0,
			"isDeleted": 0,
			"name": "",
			"orderId": 0,
			"phone": "",
			"status": 0,
			"taskType": 0,
			"transportOrderId": "",
			"updated": ""
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 根据取派件id查询快递员任务


**接口地址**:`/courierSearch/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|取派件id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|快递员任务|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualEndTime|实际结束时间|string(date-time)|string(date-time)|
|actualStartTime|实际开始时间|string(date-time)|string(date-time)|
|address|地址|string||
|agencyId|机构id|integer(int64)|integer(int64)|
|courierId|快递员id|integer(int64)|integer(int64)|
|created|创建时间|string(date-time)|string(date-time)|
|estimatedEndTime|预计结束时间|string(date-time)|string(date-time)|
|estimatedStartTime|预计开始时间|string(date-time)|string(date-time)|
|id|取派件任务id|integer(int64)|integer(int64)|
|isDeleted|是否删除,0-否，1-是|integer(int32)|integer(int32)|
|name|姓名|string||
|orderId|订单id|integer(int64)|integer(int64)|
|phone|电话|string||
|status|任务状态，1-新任务，2-已完成，3-已取消|integer(int32)|integer(int32)|
|taskType|任务类型，1-取件，2-派件|integer(int32)|integer(int32)|
|transportOrderId|运单id|string||
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"actualEndTime": "",
	"actualStartTime": "",
	"address": "",
	"agencyId": 0,
	"courierId": 0,
	"created": "",
	"estimatedEndTime": "",
	"estimatedStartTime": "",
	"id": 0,
	"isDeleted": 0,
	"name": "",
	"orderId": 0,
	"phone": "",
	"status": 0,
	"taskType": 0,
	"transportOrderId": "",
	"updated": ""
}
```