# 神领物流 - work微服务接口文档


**简介**:神领物流 - work微服务接口文档


**HOST**:sl-express-ms-work-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 取派件任务


## 更新取派件任务状态


**接口地址**:`/pickup-dispatch-task`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>更新状态，不允许 NEW 状态</p>



**请求示例**:


```javascript
{
  "actualEndTime": "",
  "actualStartTime": "",
  "agencyId": 0,
  "assignedStatus": "",
  "cancelReason": "",
  "cancelReasonDescription": "",
  "cancelTime": "",
  "courierId": 0,
  "created": "",
  "estimatedEndTime": "",
  "estimatedStartTime": "",
  "id": 0,
  "ids": [],
  "isDeleted": "",
  "mark": "",
  "orderId": 0,
  "orderIds": [],
  "signRecipient": "",
  "signStatus": "",
  "status": "",
  "taskType": "",
  "updated": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|pickupDispatchTaskDTO|pickupDispatchTaskDTO|body|true|PickupDispatchTaskDTO|PickupDispatchTaskDTO|
|&emsp;&emsp;actualEndTime|||false|string(date-time)||
|&emsp;&emsp;actualStartTime|||false|string(date-time)||
|&emsp;&emsp;agencyId|||false|integer(int64)||
|&emsp;&emsp;assignedStatus|可用值:DISTRIBUTED,MANUAL_DISTRIBUTED||false|string||
|&emsp;&emsp;cancelReason|可用值:ADDRESS_MISMATCH,CANCEL_BY_USER,FALSE_ADDRESS,FORBIDDEN_GOODS,MALICIOUS_ORDER,REPEAT_ORDER,RETURN_TO_AGENCY,UNABLE_TO_CONTACT||false|string||
|&emsp;&emsp;cancelReasonDescription|||false|string||
|&emsp;&emsp;cancelTime|||false|string(date-time)||
|&emsp;&emsp;courierId|||false|integer(int64)||
|&emsp;&emsp;created|||false|string(date-time)||
|&emsp;&emsp;estimatedEndTime|||false|string(date-time)||
|&emsp;&emsp;estimatedStartTime|||false|string(date-time)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;ids|||false|array|integer|
|&emsp;&emsp;isDeleted|可用值:IS_DELETED,NOT_DELETED||false|string||
|&emsp;&emsp;mark|||false|string||
|&emsp;&emsp;orderId|||false|integer(int64)||
|&emsp;&emsp;orderIds|||false|array|integer|
|&emsp;&emsp;signRecipient|可用值:OTHER,OWN||false|string||
|&emsp;&emsp;signStatus|可用值:NOT_SIGNED,RECEIVED,REJECTION||false|string||
|&emsp;&emsp;status|可用值:CANCELLED,COMPLETED,NEW||false|string||
|&emsp;&emsp;taskType|可用值:DISPATCH,PICKUP||false|string||
|&emsp;&emsp;updated|||false|string(date-time)||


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


## 条件查询所有


**接口地址**:`/pickup-dispatch-task/all`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|courierId|快递员id|query|false|integer(int64)||
|isDeleted|是否逻辑删除,可用值:IS_DELETED,NOT_DELETED|query|false|||
|taskStatus|任务状态,1新任务，2已完成，3已取消,可用值:CANCELLED,COMPLETED,NEW|query|false|||
|taskType|任务类型，1为取件任务，2为派件任务,可用值:DISPATCH,PICKUP|query|false|||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|PickupDispatchTaskDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualEndTime||string(date-time)|string(date-time)|
|actualStartTime||string(date-time)|string(date-time)|
|agencyId||integer(int64)|integer(int64)|
|assignedStatus|可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|cancelReason|可用值:ADDRESS_MISMATCH,CANCEL_BY_USER,FALSE_ADDRESS,FORBIDDEN_GOODS,MALICIOUS_ORDER,REPEAT_ORDER,RETURN_TO_AGENCY,UNABLE_TO_CONTACT|string||
|cancelReasonDescription||string||
|cancelTime||string(date-time)|string(date-time)|
|courierId||integer(int64)|integer(int64)|
|created||string(date-time)|string(date-time)|
|estimatedEndTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|id||integer(int64)|integer(int64)|
|ids||array||
|isDeleted|可用值:IS_DELETED,NOT_DELETED|string||
|mark||string||
|orderId||integer(int64)|integer(int64)|
|orderIds||array||
|signRecipient|可用值:OTHER,OWN|string||
|signStatus|可用值:NOT_SIGNED,RECEIVED,REJECTION|string||
|status|可用值:CANCELLED,COMPLETED,NEW|string||
|taskType|可用值:DISPATCH,PICKUP|string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"actualEndTime": "",
		"actualStartTime": "",
		"agencyId": 0,
		"assignedStatus": "",
		"cancelReason": "",
		"cancelReasonDescription": "",
		"cancelTime": "",
		"courierId": 0,
		"created": "",
		"estimatedEndTime": "",
		"estimatedStartTime": "",
		"id": 0,
		"ids": [],
		"isDeleted": "",
		"mark": "",
		"orderId": 0,
		"orderIds": [],
		"signRecipient": "",
		"signStatus": "",
		"status": "",
		"taskType": "",
		"updated": ""
	}
]
```


## 任务数量查询


**接口地址**:`/pickup-dispatch-task/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>按照当日快递员id列表查询每个快递员的取派件任务数</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|courierIds|订单id列表|query|true|array|integer|
|date|日期，格式：yyyy-MM-dd 或 yyyyMMdd|query|true|string||
|taskType|任务类型,可用值:DISPATCH,PICKUP|query|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|CourierTaskCountDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|count||integer(int64)|integer(int64)|
|courierId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
	{
		"count": 0,
		"courierId": 0
	}
]
```


## 批量改派快递员


**接口地址**:`/pickup-dispatch-task/courier`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>批量改派快递员</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|任务id列表|query|true|array|integer|
|originalCourierId|原快递员id|query|true|integer(int64)||
|targetCourierId|目标快递员id|query|true|integer(int64)||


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


## id批量查询


**接口地址**:`/pickup-dispatch-task/ids`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据id批量查询取派件任务信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|任务id列表|query|true|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|PickupDispatchTaskDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualEndTime||string(date-time)|string(date-time)|
|actualStartTime||string(date-time)|string(date-time)|
|agencyId||integer(int64)|integer(int64)|
|assignedStatus|可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|cancelReason|可用值:ADDRESS_MISMATCH,CANCEL_BY_USER,FALSE_ADDRESS,FORBIDDEN_GOODS,MALICIOUS_ORDER,REPEAT_ORDER,RETURN_TO_AGENCY,UNABLE_TO_CONTACT|string||
|cancelReasonDescription||string||
|cancelTime||string(date-time)|string(date-time)|
|courierId||integer(int64)|integer(int64)|
|created||string(date-time)|string(date-time)|
|estimatedEndTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|id||integer(int64)|integer(int64)|
|ids||array||
|isDeleted|可用值:IS_DELETED,NOT_DELETED|string||
|mark||string||
|orderId||integer(int64)|integer(int64)|
|orderIds||array||
|signRecipient|可用值:OTHER,OWN|string||
|signStatus|可用值:NOT_SIGNED,RECEIVED,REJECTION|string||
|status|可用值:CANCELLED,COMPLETED,NEW|string||
|taskType|可用值:DISPATCH,PICKUP|string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"actualEndTime": "",
		"actualStartTime": "",
		"agencyId": 0,
		"assignedStatus": "",
		"cancelReason": "",
		"cancelReasonDescription": "",
		"cancelTime": "",
		"courierId": 0,
		"created": "",
		"estimatedEndTime": "",
		"estimatedStartTime": "",
		"id": 0,
		"ids": [],
		"isDeleted": "",
		"mark": "",
		"orderId": 0,
		"orderIds": [],
		"signRecipient": "",
		"signStatus": "",
		"status": "",
		"taskType": "",
		"updated": ""
	}
]
```


## id批量删除


**接口地址**:`/pickup-dispatch-task/ids`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据id批量删除取派件任务信息（逻辑删除）</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|任务id列表|query|true|array|integer|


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


## 订单id查询


**接口地址**:`/pickup-dispatch-task/orderId/{orderId}/{taskType}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据订单id获取取派件任务信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderId|订单id|path|true|integer(int64)||
|taskType|任务类型,可用值:DISPATCH,PICKUP|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|PickupDispatchTaskDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualEndTime||string(date-time)|string(date-time)|
|actualStartTime||string(date-time)|string(date-time)|
|agencyId||integer(int64)|integer(int64)|
|assignedStatus|可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|cancelReason|可用值:ADDRESS_MISMATCH,CANCEL_BY_USER,FALSE_ADDRESS,FORBIDDEN_GOODS,MALICIOUS_ORDER,REPEAT_ORDER,RETURN_TO_AGENCY,UNABLE_TO_CONTACT|string||
|cancelReasonDescription||string||
|cancelTime||string(date-time)|string(date-time)|
|courierId||integer(int64)|integer(int64)|
|created||string(date-time)|string(date-time)|
|estimatedEndTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|id||integer(int64)|integer(int64)|
|ids||array||
|isDeleted|可用值:IS_DELETED,NOT_DELETED|string||
|mark||string||
|orderId||integer(int64)|integer(int64)|
|orderIds||array||
|signRecipient|可用值:OTHER,OWN|string||
|signStatus|可用值:NOT_SIGNED,RECEIVED,REJECTION|string||
|status|可用值:CANCELLED,COMPLETED,NEW|string||
|taskType|可用值:DISPATCH,PICKUP|string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"actualEndTime": "",
		"actualStartTime": "",
		"agencyId": 0,
		"assignedStatus": "",
		"cancelReason": "",
		"cancelReasonDescription": "",
		"cancelTime": "",
		"courierId": 0,
		"created": "",
		"estimatedEndTime": "",
		"estimatedStartTime": "",
		"id": 0,
		"ids": [],
		"isDeleted": "",
		"mark": "",
		"orderId": 0,
		"orderIds": [],
		"signRecipient": "",
		"signStatus": "",
		"status": "",
		"taskType": "",
		"updated": ""
	}
]
```


## 分页查询


**接口地址**:`/pickup-dispatch-task/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>获取取派件任务分页数据</p>



**请求示例**:


```javascript
{
  "agencyId": 0,
  "assignedStatus": "",
  "courierId": 0,
  "id": 0,
  "isDeleted": "",
  "maxActualEndTime": "2022-08-15 00:00:00",
  "maxEstimatedEndTime": "2022-08-15 00:00:00",
  "minActualEndTime": "2022-08-15 00:00:00",
  "minEstimatedEndTime": "2022-08-15 00:00:00",
  "orderId": 0,
  "page": 1,
  "pageSize": 10,
  "signStatus": "",
  "status": "",
  "taskType": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|取派件任务分页查询|取派件任务分页查询|
|&emsp;&emsp;agencyId|营业部id||false|integer(int64)||
|&emsp;&emsp;assignedStatus|任务分配状态(2已分配，3待人工分配),可用值:DISTRIBUTED,MANUAL_DISTRIBUTED||false|string||
|&emsp;&emsp;courierId|快递员id||false|integer(int64)||
|&emsp;&emsp;id|取派件任务id，可模糊查询||false|integer(int64)||
|&emsp;&emsp;isDeleted|删除：0-否，1-是;不传则查全部,可用值:IS_DELETED,NOT_DELETED||false|string||
|&emsp;&emsp;maxActualEndTime|最大实际完成时间||false|string(date-time)||
|&emsp;&emsp;maxEstimatedEndTime|最大预计完成时间||false|string(date-time)||
|&emsp;&emsp;minActualEndTime|最小实际完成时间||false|string(date-time)||
|&emsp;&emsp;minEstimatedEndTime|最小预计完成时间||false|string(date-time)||
|&emsp;&emsp;orderId|订单id，可模糊查询||false|integer(int64)||
|&emsp;&emsp;page|当前页数||true|integer(int32)||
|&emsp;&emsp;pageSize|每页条数||true|integer(int32)||
|&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收),可用值:NOT_SIGNED,RECEIVED,REJECTION||false|string||
|&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消,可用值:CANCELLED,COMPLETED,NEW||false|string||
|&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务,可用值:DISPATCH,PICKUP||false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«PickupDispatchTaskDTO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|PickupDispatchTaskDTO|
|&emsp;&emsp;actualEndTime||string(date-time)||
|&emsp;&emsp;actualStartTime||string(date-time)||
|&emsp;&emsp;agencyId||integer(int64)||
|&emsp;&emsp;assignedStatus|可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|&emsp;&emsp;cancelReason|可用值:ADDRESS_MISMATCH,CANCEL_BY_USER,FALSE_ADDRESS,FORBIDDEN_GOODS,MALICIOUS_ORDER,REPEAT_ORDER,RETURN_TO_AGENCY,UNABLE_TO_CONTACT|string||
|&emsp;&emsp;cancelReasonDescription||string||
|&emsp;&emsp;cancelTime||string(date-time)||
|&emsp;&emsp;courierId||integer(int64)||
|&emsp;&emsp;created||string(date-time)||
|&emsp;&emsp;estimatedEndTime||string(date-time)||
|&emsp;&emsp;estimatedStartTime||string(date-time)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;ids||array|integer|
|&emsp;&emsp;isDeleted|可用值:IS_DELETED,NOT_DELETED|string||
|&emsp;&emsp;mark||string||
|&emsp;&emsp;orderId||integer(int64)||
|&emsp;&emsp;orderIds||array|integer|
|&emsp;&emsp;signRecipient|可用值:OTHER,OWN|string||
|&emsp;&emsp;signStatus|可用值:NOT_SIGNED,RECEIVED,REJECTION|string||
|&emsp;&emsp;status|可用值:CANCELLED,COMPLETED,NEW|string||
|&emsp;&emsp;taskType|可用值:DISPATCH,PICKUP|string||
|&emsp;&emsp;updated||string(date-time)||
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
			"agencyId": 0,
			"assignedStatus": "",
			"cancelReason": "",
			"cancelReasonDescription": "",
			"cancelTime": "",
			"courierId": 0,
			"created": "",
			"estimatedEndTime": "",
			"estimatedStartTime": "",
			"id": 0,
			"ids": [],
			"isDeleted": "",
			"mark": "",
			"orderId": 0,
			"orderIds": [],
			"signRecipient": "",
			"signStatus": "",
			"status": "",
			"taskType": "",
			"updated": ""
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 今日任务分类计数


**接口地址**:`/pickup-dispatch-task/todayTasks/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|courierId|快递员id|query|true|integer(int64)||
|isDeleted|是否逻辑删除,可用值:IS_DELETED,NOT_DELETED|query|false|||
|status|任务状态,1新任务，2已完成，3已取消,可用值:CANCELLED,COMPLETED,NEW|query|false|||
|taskType|任务类型，1为取件任务，2为派件任务,可用值:DISPATCH,PICKUP|query|false|||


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


## 今日任务分类统计


**接口地址**:`/pickup-dispatch-task/todayTasksStatistics`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|courierId|快递员id|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|各类任务数量统计|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cancelDispatchNum|派件--取消数量|integer(int32)|integer(int32)|
|cancelPickUpNum|取件--取消数量|integer(int32)|integer(int32)|
|completePickUpNum|取件--已取件数量|integer(int32)|integer(int32)|
|dispatchNum|派件任务数量|integer(int32)|integer(int32)|
|newDispatchNum|派件--待派件数量|integer(int32)|integer(int32)|
|newPickUpNum|取件--待取件数量|integer(int32)|integer(int32)|
|pickupNum|取件任务数量|integer(int32)|integer(int32)|
|signedNum|派件--已签收数量|integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"cancelDispatchNum": 0,
	"cancelPickUpNum": 0,
	"completePickUpNum": 0,
	"dispatchNum": 0,
	"newDispatchNum": 0,
	"newPickUpNum": 0,
	"pickupNum": 0,
	"signedNum": 0
}
```


## id查询


**接口地址**:`/pickup-dispatch-task/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据id获取取派件任务信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|任务id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|PickupDispatchTaskDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualEndTime||string(date-time)|string(date-time)|
|actualStartTime||string(date-time)|string(date-time)|
|agencyId||integer(int64)|integer(int64)|
|assignedStatus|可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|cancelReason|可用值:ADDRESS_MISMATCH,CANCEL_BY_USER,FALSE_ADDRESS,FORBIDDEN_GOODS,MALICIOUS_ORDER,REPEAT_ORDER,RETURN_TO_AGENCY,UNABLE_TO_CONTACT|string||
|cancelReasonDescription||string||
|cancelTime||string(date-time)|string(date-time)|
|courierId||integer(int64)|integer(int64)|
|created||string(date-time)|string(date-time)|
|estimatedEndTime||string(date-time)|string(date-time)|
|estimatedStartTime||string(date-time)|string(date-time)|
|id||integer(int64)|integer(int64)|
|ids||array||
|isDeleted|可用值:IS_DELETED,NOT_DELETED|string||
|mark||string||
|orderId||integer(int64)|integer(int64)|
|orderIds||array||
|signRecipient|可用值:OTHER,OWN|string||
|signStatus|可用值:NOT_SIGNED,RECEIVED,REJECTION|string||
|status|可用值:CANCELLED,COMPLETED,NEW|string||
|taskType|可用值:DISPATCH,PICKUP|string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"actualEndTime": "",
	"actualStartTime": "",
	"agencyId": 0,
	"assignedStatus": "",
	"cancelReason": "",
	"cancelReasonDescription": "",
	"cancelTime": "",
	"courierId": 0,
	"created": "",
	"estimatedEndTime": "",
	"estimatedStartTime": "",
	"id": 0,
	"ids": [],
	"isDeleted": "",
	"mark": "",
	"orderId": 0,
	"orderIds": [],
	"signRecipient": "",
	"signStatus": "",
	"status": "",
	"taskType": "",
	"updated": ""
}
```


# 运单服务


## 新增运单


**接口地址**:`/transport-order`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>新增运单（订单转运单）</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderId|订单id|query|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrderToTransportOrderDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||string(date-time)|string(date-time)|
|id||string||
|orderId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"created": "",
	"id": "",
	"orderId": 0
}
```


## 更新状态


**接口地址**:`/transport-order`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>更新状态，不允许 CREATED 状态</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运单id|query|true|string||
|status|订单状态,可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|query|true|string||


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


## id查询


**接口地址**:`/transport-order/batch`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运单ids批量获取订单id</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|ids|query|true|array|string|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportOrderDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|endAgencyId||integer(int64)|integer(int64)|
|id||string||
|isRejection||boolean||
|nextAgencyId||integer(int64)|integer(int64)|
|orderId||integer(int64)|integer(int64)|
|schedulingStatus|可用值:NO_MATCH_TRANSPORT_LINE,SCHEDULED,TO_BE_SCHEDULED|string||
|startAgencyId||integer(int64)|integer(int64)|
|status|可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|string||
|totalVolume||number||
|totalWeight||number||
|transportLine||string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"created": "",
		"currentAgencyId": 0,
		"endAgencyId": 0,
		"id": "",
		"isRejection": true,
		"nextAgencyId": 0,
		"orderId": 0,
		"schedulingStatus": "",
		"startAgencyId": 0,
		"status": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"transportLine": "",
		"updated": ""
	}
]
```


## 批量更新状态


**接口地址**:`/transport-order/batchUpdate`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>批量更新状态，不允许 CREATED 状态</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|运单id列表|query|true|array|string|
|status|订单状态,可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|query|true|string||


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


## 统计


**接口地址**:`/transport-order/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>统计各个状态的数量</p>



**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportOrderStatusCountDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|count|数量|integer(int64)|integer(int64)|
|status|状态枚举,可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|string||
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


## 订单id列表查询


**接口地址**:`/transport-order/list`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>根据多个订单id查询运单信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderIds|订单id列表|query|true|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportOrderDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|endAgencyId||integer(int64)|integer(int64)|
|id||string||
|isRejection||boolean||
|nextAgencyId||integer(int64)|integer(int64)|
|orderId||integer(int64)|integer(int64)|
|schedulingStatus|可用值:NO_MATCH_TRANSPORT_LINE,SCHEDULED,TO_BE_SCHEDULED|string||
|startAgencyId||integer(int64)|integer(int64)|
|status|可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|string||
|totalVolume||number||
|totalWeight||number||
|transportLine||string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"created": "",
		"currentAgencyId": 0,
		"endAgencyId": 0,
		"id": "",
		"isRejection": true,
		"nextAgencyId": 0,
		"orderId": 0,
		"schedulingStatus": "",
		"startAgencyId": 0,
		"status": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"transportLine": "",
		"updated": ""
	}
]
```


## 订单id查询


**接口地址**:`/transport-order/orderId/{orderId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据订单id获取运单信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderId|订单id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportOrderDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|endAgencyId||integer(int64)|integer(int64)|
|id||string||
|isRejection||boolean||
|nextAgencyId||integer(int64)|integer(int64)|
|orderId||integer(int64)|integer(int64)|
|schedulingStatus|可用值:NO_MATCH_TRANSPORT_LINE,SCHEDULED,TO_BE_SCHEDULED|string||
|startAgencyId||integer(int64)|integer(int64)|
|status|可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|string||
|totalVolume||number||
|totalWeight||number||
|transportLine||string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"created": "",
	"currentAgencyId": 0,
	"endAgencyId": 0,
	"id": "",
	"isRejection": true,
	"nextAgencyId": 0,
	"orderId": 0,
	"schedulingStatus": "",
	"startAgencyId": 0,
	"status": "",
	"totalVolume": 0,
	"totalWeight": 0,
	"transportLine": "",
	"updated": ""
}
```


## 分页查询


**接口地址**:`/transport-order/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>获取运单分页数据</p>



**请求示例**:


```javascript
{
  "currentAgencyId": 0,
  "endAgencyId": 0,
  "id": "",
  "orderId": 0,
  "page": 0,
  "pageSize": 0,
  "schedulingStatus": "",
  "startAgencyId": 0,
  "status": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportOrderQueryDTO|transportOrderQueryDTO|body|true|TransportOrderQueryDTO|TransportOrderQueryDTO|
|&emsp;&emsp;currentAgencyId|当前所在机构id||false|integer(int64)||
|&emsp;&emsp;endAgencyId|终点网点id||false|integer(int64)||
|&emsp;&emsp;id|id||false|string||
|&emsp;&emsp;orderId|订单Id||false|integer(int64)||
|&emsp;&emsp;page|页码||false|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸||false|integer(int32)||
|&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度),可用值:NO_MATCH_TRANSPORT_LINE,SCHEDULED,TO_BE_SCHEDULED||false|string||
|&emsp;&emsp;startAgencyId|起始网点id||false|integer(int64)||
|&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点 5.已签收 6.拒收)),可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED||false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«TransportOrderDTO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|TransportOrderDTO|
|&emsp;&emsp;created||string(date-time)||
|&emsp;&emsp;currentAgencyId||integer(int64)||
|&emsp;&emsp;endAgencyId||integer(int64)||
|&emsp;&emsp;id||string||
|&emsp;&emsp;isRejection||boolean||
|&emsp;&emsp;nextAgencyId||integer(int64)||
|&emsp;&emsp;orderId||integer(int64)||
|&emsp;&emsp;schedulingStatus|可用值:NO_MATCH_TRANSPORT_LINE,SCHEDULED,TO_BE_SCHEDULED|string||
|&emsp;&emsp;startAgencyId||integer(int64)||
|&emsp;&emsp;status|可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|string||
|&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;transportLine||string||
|&emsp;&emsp;updated||string(date-time)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"created": "",
			"currentAgencyId": 0,
			"endAgencyId": 0,
			"id": "",
			"isRejection": true,
			"nextAgencyId": 0,
			"orderId": 0,
			"schedulingStatus": "",
			"startAgencyId": 0,
			"status": "",
			"totalVolume": 0,
			"totalWeight": 0,
			"transportLine": "",
			"updated": ""
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 分页条件查询运单列表


**接口地址**:`/transport-order/pageQueryByTaskId`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运输任务id分页查询运单列表，并模糊查询运单id</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||
|taskId|运输任务id|query|true|string||
|transportOrderId|运单id|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«TransportOrderDTO»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|TransportOrderDTO|
|&emsp;&emsp;created||string(date-time)||
|&emsp;&emsp;currentAgencyId||integer(int64)||
|&emsp;&emsp;endAgencyId||integer(int64)||
|&emsp;&emsp;id||string||
|&emsp;&emsp;isRejection||boolean||
|&emsp;&emsp;nextAgencyId||integer(int64)||
|&emsp;&emsp;orderId||integer(int64)||
|&emsp;&emsp;schedulingStatus|可用值:NO_MATCH_TRANSPORT_LINE,SCHEDULED,TO_BE_SCHEDULED|string||
|&emsp;&emsp;startAgencyId||integer(int64)||
|&emsp;&emsp;status|可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|string||
|&emsp;&emsp;totalVolume||number||
|&emsp;&emsp;totalWeight||number||
|&emsp;&emsp;transportLine||string||
|&emsp;&emsp;updated||string(date-time)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"created": "",
			"currentAgencyId": 0,
			"endAgencyId": 0,
			"id": "",
			"isRejection": true,
			"nextAgencyId": 0,
			"orderId": 0,
			"schedulingStatus": "",
			"startAgencyId": 0,
			"status": "",
			"totalVolume": 0,
			"totalWeight": 0,
			"transportLine": "",
			"updated": ""
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 搜索运单


**接口地址**:`/transport-order/search`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运单号搜索运单</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运单号|query|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportOrderDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|endAgencyId||integer(int64)|integer(int64)|
|id||string||
|isRejection||boolean||
|nextAgencyId||integer(int64)|integer(int64)|
|orderId||integer(int64)|integer(int64)|
|schedulingStatus|可用值:NO_MATCH_TRANSPORT_LINE,SCHEDULED,TO_BE_SCHEDULED|string||
|startAgencyId||integer(int64)|integer(int64)|
|status|可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|string||
|totalVolume||number||
|totalWeight||number||
|transportLine||string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"created": "",
		"currentAgencyId": 0,
		"endAgencyId": 0,
		"id": "",
		"isRejection": true,
		"nextAgencyId": 0,
		"orderId": 0,
		"schedulingStatus": "",
		"startAgencyId": 0,
		"status": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"transportLine": "",
		"updated": ""
	}
]
```


## 根据运输任务id修改运单


**接口地址**:`/transport-order/updateByTaskId/{taskId}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运输任务id批量修改运单，其中会涉及到下一个节点的流转，已经发送消息的业务</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|taskId|运输任务id|path|true|string||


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


## id查询


**接口地址**:`/transport-order/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据id获取运单信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运单号|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportOrderDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||string(date-time)|string(date-time)|
|currentAgencyId||integer(int64)|integer(int64)|
|endAgencyId||integer(int64)|integer(int64)|
|id||string||
|isRejection||boolean||
|nextAgencyId||integer(int64)|integer(int64)|
|orderId||integer(int64)|integer(int64)|
|schedulingStatus|可用值:NO_MATCH_TRANSPORT_LINE,SCHEDULED,TO_BE_SCHEDULED|string||
|startAgencyId||integer(int64)|integer(int64)|
|status|可用值:ARRIVED_END,CREATED,LOADED,PROCESSING,REJECTED|string||
|totalVolume||number||
|totalWeight||number||
|transportLine||string||
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"created": "",
	"currentAgencyId": 0,
	"endAgencyId": 0,
	"id": "",
	"isRejection": true,
	"nextAgencyId": 0,
	"orderId": 0,
	"schedulingStatus": "",
	"startAgencyId": 0,
	"status": "",
	"totalVolume": 0,
	"totalWeight": 0,
	"transportLine": "",
	"updated": ""
}
```


# 运输任务


## 更新状态


**接口地址**:`/transport-task`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>更新状态，不允许 CREATED 状态</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运输任务id|query|true|integer(int64)||
|status|运输任务状态,可用值:CANCELLED,COMPLETED,CONFIRM,PENDING,PROCESSING|query|true|string||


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


## adjust


**接口地址**:`/transport-task/adjust/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "driverIds": [],
  "id": 0,
  "transportTripsId": 0,
  "truckId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|TaskTransportUpdateDTO|TaskTransportUpdateDTO|
|&emsp;&emsp;driverIds|司机Id||false|array|integer|
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;transportTripsId|车次Id||false|integer(int64)||
|&emsp;&emsp;truckId|车辆Id||false|integer(int64)||
|id|id|path|true|integer(int64)||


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


## 完成运输任务


**接口地址**:`/transport-task/completeTransportTask`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "deliverPicture": "",
  "transportCertificate": "",
  "transportTaskId": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportTaskCompleteDTO|transportTaskCompleteDTO|body|true|运输任务完成|运输任务完成|
|&emsp;&emsp;deliverPicture|交付图片,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;transportCertificate|交付凭证,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;transportTaskId|运输任务id||true|string||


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


## 统计


**接口地址**:`/transport-task/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>统计各个状态的数量</p>



**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportTaskStatusCountDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|count|数量|integer(int64)|integer(int64)|
|status|状态枚举,可用值:CANCELLED,COMPLETED,CONFIRM,PENDING,PROCESSING|string||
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


## 根据车辆ID统计


**接口地址**:`/transport-task/countByTruckId`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据车辆ID统计</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|truckId|车辆ID|query|false|integer(int64)||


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


## 延迟提货


**接口地址**:`/transport-task/delayDelivery`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>延迟时间以提货时间往后推最多不超过2小时</p>



**请求示例**:


```javascript
{
  "delayReason": "",
  "delayTime": "2022-07-18 15:20：00",
  "transportTaskId": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportTaskDelayDeliveryDTO|transportTaskDelayDeliveryDTO|body|true|延迟提货对象|延迟提货对象|
|&emsp;&emsp;delayReason|延迟原因||true|string||
|&emsp;&emsp;delayTime|延迟时间||true|string||
|&emsp;&emsp;transportTaskId|运输任务id||true|string||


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


## 根据起始机构查询运输任务id列表


**接口地址**:`/transport-task/findByAgencyId`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|endAgencyId|结束机构id|query|false|integer(int64)||
|startAgencyId|起始机构id|query|false|integer(int64)||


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


## 查询列表


**接口地址**:`/transport-task/listByOrderIdOrTaskId`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运单id或运输任务id获取运输任务列表</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|taskTransportId|运输任务id|query|false|integer(int64)||
|transportOrderId|运单id|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportTaskDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualArrivalTime|实际到达时间|string(date-time)|string(date-time)|
|actualDepartureTime|实际发车时间|string(date-time)|string(date-time)|
|assignedStatus|任务分配状态(1未分配2已分配3待人工分配),可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|cargoPickUpPicture|提货凭证|string||
|cargoPicture|货物照片|string||
|createTime|任务创建时间|string(date-time)|string(date-time)|
|deliverLatitude|交付纬度|string||
|deliverLongitude|交付经度|string||
|deliverPicture|交付货物照片|string||
|deliveryLatitude|提货纬度|string||
|deliveryLongitude|提货经度|string||
|distance|距离，单位：米|number(double)|number(double)|
|endAgencyId|目的机构id|integer(int64)|integer(int64)|
|id|id|integer(int64)|integer(int64)|
|ids|id列表|array||
|loadingStatus|满载状态(1.半载2.满载3.空载),可用值:EMPTY,FULL,HALF|string||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|planArrivalTime|计划到达时间|string(date-time)|string(date-time)|
|planDepartureTime|计划发车时间|string(date-time)|string(date-time)|
|startAgencyId|起始机构id|integer(int64)|integer(int64)|
|status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消,可用值:CANCELLED,COMPLETED,CONFIRM,PENDING,PROCESSING|string||
|transportCertificate|运回单凭证|string||
|transportOrderCount|运单数量|integer(int32)|integer(int32)|
|transportOrderIds|运单id列表|array||
|transportTripsId|车次id|integer(int64)|integer(int64)|
|truckId|车辆id|integer(int64)|integer(int64)|
|truckPlanId|车辆计划id|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"actualArrivalTime": "",
		"actualDepartureTime": "",
		"assignedStatus": "",
		"cargoPickUpPicture": "",
		"cargoPicture": "",
		"createTime": "",
		"deliverLatitude": "",
		"deliverLongitude": "",
		"deliverPicture": "",
		"deliveryLatitude": "",
		"deliveryLongitude": "",
		"distance": 0,
		"endAgencyId": 0,
		"id": 0,
		"ids": [],
		"loadingStatus": "",
		"page": 0,
		"pageSize": 0,
		"planArrivalTime": "",
		"planDepartureTime": "",
		"startAgencyId": 0,
		"status": "",
		"transportCertificate": "",
		"transportOrderCount": 0,
		"transportOrderIds": [],
		"transportTripsId": 0,
		"truckId": 0,
		"truckPlanId": 0,
		"updated": ""
	}
]
```


## 任务里程统计


**接口地址**:`/transport-task/monthlyDistanceStatistics`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>按月统计已完成任务的每日里程</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|month|月份|query|true|string||
|transportTaskIds|运输任务id列表|query|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportTaskMonthlyDistanceDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|dateTime|日期，格式：2022-07-16 00:00:00|string(date-time)|string(date-time)|
|mileage|里程|number(double)|number(double)|


**响应示例**:
```javascript
[
	{
		"dateTime": "",
		"mileage": 0
	}
]
```


## findByPage


**接口地址**:`/transport-task/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "actualArrivalTime": "",
  "actualDepartureTime": "",
  "assignedStatus": 0,
  "createTime": "",
  "endAgencyId": 0,
  "id": 0,
  "loadingStatus": 0,
  "page": 0,
  "pageSize": 0,
  "planArrivalTime": "",
  "planDepartureTime": "",
  "startAgencyId": 0,
  "status": 0,
  "transportTripsId": 0,
  "truckId": 0,
  "truckIds": [],
  "truckPlanId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|pageQueryDTO|pageQueryDTO|body|true|TransportTaskPageQueryDTO|TransportTaskPageQueryDTO|
|&emsp;&emsp;actualArrivalTime|实际到达时间||false|string(date-time)||
|&emsp;&emsp;actualDepartureTime|实际发车时间||false|string(date-time)||
|&emsp;&emsp;assignedStatus|任务分配状态(1未分配2已分配3待人工分配)||false|integer(int32)||
|&emsp;&emsp;createTime|任务创建时间||false|string(date-time)||
|&emsp;&emsp;endAgencyId|目的机构id||false|integer(int64)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)||false|integer(int32)||
|&emsp;&emsp;page|页码||false|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸||false|integer(int32)||
|&emsp;&emsp;planArrivalTime|计划到达时间||false|string(date-time)||
|&emsp;&emsp;planDepartureTime|计划发车时间||false|string(date-time)||
|&emsp;&emsp;startAgencyId|起始机构id||false|integer(int64)||
|&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消||false|integer(int32)||
|&emsp;&emsp;transportTripsId|车次id||false|integer(int64)||
|&emsp;&emsp;truckId|车辆id||false|integer(int64)||
|&emsp;&emsp;truckIds|车辆id||false|array|integer|
|&emsp;&emsp;truckPlanId|车辆计划id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«TransportTaskDTO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|TransportTaskDTO|
|&emsp;&emsp;actualArrivalTime|实际到达时间|string(date-time)||
|&emsp;&emsp;actualDepartureTime|实际发车时间|string(date-time)||
|&emsp;&emsp;assignedStatus|任务分配状态(1未分配2已分配3待人工分配),可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;createTime|任务创建时间|string(date-time)||
|&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;endAgencyId|目的机构id|integer(int64)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;ids|id列表|array|integer|
|&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载),可用值:EMPTY,FULL,HALF|string||
|&emsp;&emsp;page|页码|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸|integer(int32)||
|&emsp;&emsp;planArrivalTime|计划到达时间|string(date-time)||
|&emsp;&emsp;planDepartureTime|计划发车时间|string(date-time)||
|&emsp;&emsp;startAgencyId|起始机构id|integer(int64)||
|&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消,可用值:CANCELLED,COMPLETED,CONFIRM,PENDING,PROCESSING|string||
|&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;transportOrderCount|运单数量|integer(int32)||
|&emsp;&emsp;transportOrderIds|运单id列表|array|string|
|&emsp;&emsp;transportTripsId|车次id|integer(int64)||
|&emsp;&emsp;truckId|车辆id|integer(int64)||
|&emsp;&emsp;truckPlanId|车辆计划id|integer(int64)||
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
			"actualArrivalTime": "",
			"actualDepartureTime": "",
			"assignedStatus": "",
			"cargoPickUpPicture": "",
			"cargoPicture": "",
			"createTime": "",
			"deliverLatitude": "",
			"deliverLongitude": "",
			"deliverPicture": "",
			"deliveryLatitude": "",
			"deliveryLongitude": "",
			"distance": 0,
			"endAgencyId": 0,
			"id": 0,
			"ids": [],
			"loadingStatus": "",
			"page": 0,
			"pageSize": 0,
			"planArrivalTime": "",
			"planDepartureTime": "",
			"startAgencyId": 0,
			"status": "",
			"transportCertificate": "",
			"transportOrderCount": 0,
			"transportOrderIds": [],
			"transportTripsId": 0,
			"truckId": 0,
			"truckPlanId": 0,
			"updated": ""
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 根据运输任务id查询运单id列表


**接口地址**:`/transport-task/queryTransportOrderIdListById/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运输任务id查询所对应的运单id列表</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运输任务id|path|true|integer(int64)||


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


## 开始运输任务


**接口地址**:`/transport-task/startTransportTask`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "cargoPickUpPicture": "",
  "cargoPicture": "",
  "transportTaskId": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportTaskStartDTO|transportTaskStartDTO|body|true|运输任务开始|运输任务开始|
|&emsp;&emsp;cargoPickUpPicture|提货凭证,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;cargoPicture|货物照片,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;transportTaskId|运输任务id||true|string||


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


## id查询


**接口地址**:`/transport-task/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据id获取运输任务信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运输任务id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportTaskDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualArrivalTime|实际到达时间|string(date-time)|string(date-time)|
|actualDepartureTime|实际发车时间|string(date-time)|string(date-time)|
|assignedStatus|任务分配状态(1未分配2已分配3待人工分配),可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|cargoPickUpPicture|提货凭证|string||
|cargoPicture|货物照片|string||
|createTime|任务创建时间|string(date-time)|string(date-time)|
|deliverLatitude|交付纬度|string||
|deliverLongitude|交付经度|string||
|deliverPicture|交付货物照片|string||
|deliveryLatitude|提货纬度|string||
|deliveryLongitude|提货经度|string||
|distance|距离，单位：米|number(double)|number(double)|
|endAgencyId|目的机构id|integer(int64)|integer(int64)|
|id|id|integer(int64)|integer(int64)|
|ids|id列表|array||
|loadingStatus|满载状态(1.半载2.满载3.空载),可用值:EMPTY,FULL,HALF|string||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|planArrivalTime|计划到达时间|string(date-time)|string(date-time)|
|planDepartureTime|计划发车时间|string(date-time)|string(date-time)|
|startAgencyId|起始机构id|integer(int64)|integer(int64)|
|status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消,可用值:CANCELLED,COMPLETED,CONFIRM,PENDING,PROCESSING|string||
|transportCertificate|运回单凭证|string||
|transportOrderCount|运单数量|integer(int32)|integer(int32)|
|transportOrderIds|运单id列表|array||
|transportTripsId|车次id|integer(int64)|integer(int64)|
|truckId|车辆id|integer(int64)|integer(int64)|
|truckPlanId|车辆计划id|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"actualArrivalTime": "",
	"actualDepartureTime": "",
	"assignedStatus": "",
	"cargoPickUpPicture": "",
	"cargoPicture": "",
	"createTime": "",
	"deliverLatitude": "",
	"deliverLongitude": "",
	"deliverPicture": "",
	"deliveryLatitude": "",
	"deliveryLongitude": "",
	"distance": 0,
	"endAgencyId": 0,
	"id": 0,
	"ids": [],
	"loadingStatus": "",
	"page": 0,
	"pageSize": 0,
	"planArrivalTime": "",
	"planDepartureTime": "",
	"startAgencyId": 0,
	"status": "",
	"transportCertificate": "",
	"transportOrderCount": 0,
	"transportOrderIds": [],
	"transportTripsId": 0,
	"truckId": 0,
	"truckPlanId": 0,
	"updated": ""
}
```