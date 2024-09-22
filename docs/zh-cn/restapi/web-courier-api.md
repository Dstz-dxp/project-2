# 神领物流 - 快递员端接口文档


**简介**:神领物流 - 快递员端接口文档


**HOST**:sl-express-gateway.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 任务（取件和派件）相关接口


## 批量删除


**接口地址**:`/courier/tasks/batch`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "idList": []
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|taskBatchVO|taskBatchVO|body|true|任务id列表|任务id列表|
|&emsp;&emsp;idList|id列表||true|array|string|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 运单费用计算


**接口地址**:`/courier/tasks/calculate`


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
  "receiverCountyId": 0,
  "senderCountyId": 0,
  "volume": 0,
  "weight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|carriageCalculateVO|carriageCalculateVO|body|true|运费计算条件|运费计算条件|
|&emsp;&emsp;measureHigh|高，单位cm||false|integer(int32)||
|&emsp;&emsp;measureLong|长，单位cm||false|integer(int32)||
|&emsp;&emsp;measureWidth|宽，单位cm||false|integer(int32)||
|&emsp;&emsp;receiverCountyId|收件地址id，这里指的是区/县的地址ID||true|integer(int64)||
|&emsp;&emsp;senderCountyId|寄件地址id，这里指的是区/县的地址ID||true|integer(int64)||
|&emsp;&emsp;volume|体积，单位：cm^3||true|integer(int32)||
|&emsp;&emsp;weight|重量，单位：kg||true|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«运单费用查询结果»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|运单费用查询结果|运单费用查询结果|
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;freight|运费合计|string||
|&emsp;&emsp;weight|重量|number||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"continuousWeight": 0,
		"firstWeight": 0,
		"freight": "",
		"weight": 0
	},
	"msg": ""
}
```


## 取消任务


**接口地址**:`/courier/tasks/cancel`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "id": "",
  "reason": "",
  "reasonDesc": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|tasksCancelVO|tasksCancelVO|body|true|订单取消|订单取消|
|&emsp;&emsp;id|任务id||true|string||
|&emsp;&emsp;reason|取消原因,可用值:ADDRESS_MISMATCH,CANCEL_BY_USER,FALSE_ADDRESS,FORBIDDEN_GOODS,MALICIOUS_ORDER,REPEAT_ORDER,RETURN_TO_AGENCY,UNABLE_TO_CONTACT||true|string||
|&emsp;&emsp;reasonDesc|原因描述||false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 获取任务详情


**接口地址**:`/courier/tasks/get/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|派件或取件id|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«任务详细新消息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|任务详细新消息|任务详细新消息|
|&emsp;&emsp;assignedStatus|任务分配状态(2已分配，3待人工分配),可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|&emsp;&emsp;freight|运费合计|string||
|&emsp;&emsp;goodsType|物品类型|string||
|&emsp;&emsp;id|任务id|string||
|&emsp;&emsp;idCardNo|身份证号|string||
|&emsp;&emsp;idCardNoVerify|身份证号是否验证0：未验证 1：验证通过 2：验证未通过|integer(int32)||
|&emsp;&emsp;orderId|订单号|string||
|&emsp;&emsp;paymentMethod|付款方式,1寄付，2到付|integer(int32)||
|&emsp;&emsp;paymentStatus|付款状态,1未付，2已付|integer(int32)||
|&emsp;&emsp;receiverAddress|收件人地址|string||
|&emsp;&emsp;receiverCountyId|收件地址id，这里指的是区/县的地址ID|integer(int64)||
|&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;receiverPhone|收件人手机号|string||
|&emsp;&emsp;remark|备注|string||
|&emsp;&emsp;senderAddress|寄件人详细地址|string||
|&emsp;&emsp;senderCountyId|寄件地址id，这里指的是区/县的地址ID|integer(int64)||
|&emsp;&emsp;senderName|寄件人姓名|string||
|&emsp;&emsp;senderPhone|寄件人手机号|string||
|&emsp;&emsp;signRecipient|签收人，1本人，2代收|integer(int32)||
|&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收),可用值:NOT_SIGNED,RECEIVED,REJECTION|string||
|&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消,可用值:CANCELLED,COMPLETED,NEW|string||
|&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务,可用值:DISPATCH,PICKUP|string||
|&emsp;&emsp;transportOrderId|运单id|string||
|&emsp;&emsp;volume|体积，单位：立方米|number||
|&emsp;&emsp;weight|重量，单位：kg|number||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"assignedStatus": "",
		"freight": "",
		"goodsType": "",
		"id": "",
		"idCardNo": "",
		"idCardNoVerify": 0,
		"orderId": "",
		"paymentMethod": 0,
		"paymentStatus": 0,
		"receiverAddress": "",
		"receiverCountyId": 0,
		"receiverName": "",
		"receiverPhone": "",
		"remark": "",
		"senderAddress": "",
		"senderCountyId": 0,
		"senderName": "",
		"senderPhone": "",
		"signRecipient": 0,
		"signStatus": "",
		"status": "",
		"taskType": "",
		"transportOrderId": "",
		"volume": 0,
		"weight": 0
	},
	"msg": ""
}
```


## 身份验证


**接口地址**:`/courier/tasks/idCard/check`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "idCard": "",
  "name": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|taskIdCardCheckVO|taskIdCardCheckVO|body|true|身份验证|身份验证|
|&emsp;&emsp;idCard|身份证号||true|string||
|&emsp;&emsp;name|姓名||true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«实名认证结果»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|实名认证结果|实名认证结果|
|&emsp;&emsp;flag|是否通过实名认证|boolean||
|&emsp;&emsp;idCard|身份证号|string||
|&emsp;&emsp;name|姓名|string||
|&emsp;&emsp;sex|性别,1-男，0-女|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"flag": true,
		"idCard": "",
		"name": "",
		"sex": 0
	},
	"msg": ""
}
```


## 标记为最近查找


**接口地址**:`/courier/tasks/markRecent/{transportOrderId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportOrderId|运单号|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 分页查询任务列表


**接口地址**:`/courier/tasks/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dateTime|日期,格式：2022-06-23 00:00:00|query|true|string(date-time)||
|latitude|纬度|query|true|number(double)||
|longitude|经度|query|true|number(double)||
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||
|filterOverTime|过滤超时|query|false|boolean||
|orderDistance|距离排序，1升序，2降序|query|false|integer(int32)||
|orderTime|时间排序，1升序，2降序|query|false|integer(int32)||
|status|任务状态，1为新任务、2为已完成、3为已取消|query|false|integer(int32)||
|taskStatus|任务状态，1待取件，2已取件，3已取消，4待派件，5已签收|query|false|integer(int32)||
|taskType|任务类型，1为取件任务，2为派件任务|query|false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«任务列表模型»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«任务列表模型»|分页数据消息体«任务列表模型»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|任务列表模型|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;address|寄/收件人地址|string||
|&emsp;&emsp;&emsp;&emsp;amount|运费|number||
|&emsp;&emsp;&emsp;&emsp;cancelReason|取消原因|string||
|&emsp;&emsp;&emsp;&emsp;cancelReasonDescription|取消原因描述|string||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;created|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位公里，待取件或者待派送才会计算距离|number||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取/派件开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|取件派件任务id|integer||
|&emsp;&emsp;&emsp;&emsp;isDelay|是否超时|boolean||
|&emsp;&emsp;&emsp;&emsp;location|经纬度|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;name|寄/收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;orderId|订单id|integer||
|&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1寄付，2到付|integer||
|&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1未付，2已付|integer||
|&emsp;&emsp;&emsp;&emsp;phone|寄/收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行、2为已完成、3为已取消,可用值:CANCELLED,COMPLETED,NEW|string||
|&emsp;&emsp;&emsp;&emsp;taskTime|任务时间|string||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务,可用值:DISPATCH,PICKUP|string||
|&emsp;&emsp;&emsp;&emsp;transportOrderId|运单id|string||
|&emsp;&emsp;&emsp;&emsp;updated|任务更新时间|string||
|&emsp;&emsp;page|页码|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸|integer(int32)||
|&emsp;&emsp;pages|总页数|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"counts": 0,
		"items": [
			{
				"actualEndTime": "",
				"actualStartTime": "",
				"address": "",
				"amount": 0,
				"cancelReason": "",
				"cancelReasonDescription": "",
				"cancelTime": "",
				"created": "",
				"distance": 0,
				"estimatedEndTime": "",
				"estimatedStartTime": "",
				"id": 0,
				"isDelay": true,
				"location": "",
				"mark": "",
				"name": "",
				"orderId": 0,
				"paymentMethod": 0,
				"paymentStatus": 0,
				"phone": "",
				"signStatus": 0,
				"status": "",
				"taskTime": "",
				"taskType": "",
				"transportOrderId": "",
				"updated": ""
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 取件


**接口地址**:`/courier/tasks/pickup`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "goodName": "",
  "id": "",
  "idCard": "",
  "name": "",
  "payMethod": 0,
  "remark": "",
  "volume": 0,
  "weight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|taskPickupVO|taskPickupVO|body|true|取件模型|取件模型|
|&emsp;&emsp;amount|金额||true|number||
|&emsp;&emsp;goodName|物品名称||false|string||
|&emsp;&emsp;id|取件任务id||true|string||
|&emsp;&emsp;idCard|身份证号||false|string||
|&emsp;&emsp;name|姓名||false|string||
|&emsp;&emsp;payMethod|付款方式,1.寄付，2到付||true|integer(int32)||
|&emsp;&emsp;remark|备注||false|string||
|&emsp;&emsp;volume|体积，单位m^3||true|number||
|&emsp;&emsp;weight|重量，单位kg||true|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 最近查找


**接口地址**:`/courier/tasks/recentSearch`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«string»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [],
	"msg": ""
}
```


## 清空最近查找


**接口地址**:`/courier/tasks/recentSearch`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 用户拒收


**接口地址**:`/courier/tasks/reject/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|派件或取件id|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 搜索任务


**接口地址**:`/courier/tasks/search`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "keyword": "",
  "latitude": 40.062595,
  "longitude": 116.372809,
  "page": 1,
  "pgeSize": 10,
  "status": 0,
  "taskType": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|taskSearchVO|taskSearchVO|body|true|快递员搜索|快递员搜索|
|&emsp;&emsp;keyword|关键词;可以是运单号、手机号、姓名、地址等字段||true|string||
|&emsp;&emsp;latitude|纬度||true|number(double)||
|&emsp;&emsp;longitude|经度||true|number(double)||
|&emsp;&emsp;page|页码||true|integer(int32)||
|&emsp;&emsp;pgeSize|页面大小||true|integer(int32)||
|&emsp;&emsp;status|任务状态，1-新任务，2-已完成，3-已取消||false|integer(int32)||
|&emsp;&emsp;taskType|任务类型，1-取件，2-派件||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«任务列表模型»»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«任务列表模型»|分页数据消息体«任务列表模型»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|任务列表模型|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;address|寄/收件人地址|string||
|&emsp;&emsp;&emsp;&emsp;amount|运费|number||
|&emsp;&emsp;&emsp;&emsp;cancelReason|取消原因|string||
|&emsp;&emsp;&emsp;&emsp;cancelReasonDescription|取消原因描述|string||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;created|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位公里，待取件或者待派送才会计算距离|number||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取/派件开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|取件派件任务id|integer||
|&emsp;&emsp;&emsp;&emsp;isDelay|是否超时|boolean||
|&emsp;&emsp;&emsp;&emsp;location|经纬度|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;name|寄/收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;orderId|订单id|integer||
|&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1寄付，2到付|integer||
|&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1未付，2已付|integer||
|&emsp;&emsp;&emsp;&emsp;phone|寄/收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行、2为已完成、3为已取消,可用值:CANCELLED,COMPLETED,NEW|string||
|&emsp;&emsp;&emsp;&emsp;taskTime|任务时间|string||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务,可用值:DISPATCH,PICKUP|string||
|&emsp;&emsp;&emsp;&emsp;transportOrderId|运单id|string||
|&emsp;&emsp;&emsp;&emsp;updated|任务更新时间|string||
|&emsp;&emsp;page|页码|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸|integer(int32)||
|&emsp;&emsp;pages|总页数|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"counts": 0,
		"items": [
			{
				"actualEndTime": "",
				"actualStartTime": "",
				"address": "",
				"amount": 0,
				"cancelReason": "",
				"cancelReasonDescription": "",
				"cancelTime": "",
				"created": "",
				"distance": 0,
				"estimatedEndTime": "",
				"estimatedStartTime": "",
				"id": 0,
				"isDelay": true,
				"location": "",
				"mark": "",
				"name": "",
				"orderId": 0,
				"paymentMethod": 0,
				"paymentStatus": 0,
				"phone": "",
				"signStatus": 0,
				"status": "",
				"taskTime": "",
				"taskType": "",
				"transportOrderId": "",
				"updated": ""
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 签收


**接口地址**:`/courier/tasks/sign`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "id": "",
  "signRecipient": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|taskSignVO|taskSignVO|body|true|签收模型|签收模型|
|&emsp;&emsp;id|派件任务id||true|string||
|&emsp;&emsp;signRecipient|签收人，1本人，2代收||true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 今日任务数据统计


**接口地址**:`/courier/tasks/taskStatistics`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«各类任务数量统计»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|各类任务数量统计|各类任务数量统计|
|&emsp;&emsp;cancelDispatchNum|派件--取消数量|integer(int32)||
|&emsp;&emsp;cancelPickUpNum|取件--取消数量|integer(int32)||
|&emsp;&emsp;completePickUpNum|取件--已取件数量|integer(int32)||
|&emsp;&emsp;dispatchNum|派件任务数量|integer(int32)||
|&emsp;&emsp;newDispatchNum|派件--待派件数量|integer(int32)||
|&emsp;&emsp;newPickUpNum|取件--待取件数量|integer(int32)||
|&emsp;&emsp;overTimeNum|超时任务数量|integer(int32)||
|&emsp;&emsp;pickupNum|取件任务数量|integer(int32)||
|&emsp;&emsp;signedNum|派件--已签收数量|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"cancelDispatchNum": 0,
		"cancelPickUpNum": 0,
		"completePickUpNum": 0,
		"dispatchNum": 0,
		"newDispatchNum": 0,
		"newPickUpNum": 0,
		"overTimeNum": 0,
		"pickupNum": 0,
		"signedNum": 0
	},
	"msg": ""
}
```


## 订单跟踪


**接口地址**:`/courier/tasks/tracks/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运单id|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«订单跟踪»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|订单跟踪|
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;status|状态|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"created": "",
			"info": "您的快件已到达【北京通州分拣中心】",
			"status": "运输中"
		}
	],
	"msg": ""
}
```


## 批量转单


**接口地址**:`/courier/tasks/transfer/batch`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "anotherCourierId": "",
  "idList": []
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|taskBatchTransferVO|taskBatchTransferVO|body|true|批量转单|批量转单|
|&emsp;&emsp;anotherCourierId|被转单快递员id||false|string||
|&emsp;&emsp;idList|任务id列表||false|array|string|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 删除任务


**接口地址**:`/courier/tasks/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|派件或取件id|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


# 地址相关接口


## 根据父id获取地址信息


**接口地址**:`/courier/areas/children`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|parentId|行政区域父id|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«行政区域简要信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|行政区域简要信息|
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;name|行政名称|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"id": 0,
			"lat": "",
			"lng": "",
			"name": ""
		}
	],
	"msg": ""
}
```


# 快递员信息相关接口


## 通过token获取用户信息


**接口地址**:`/courier/users/get`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«用户相关信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|用户相关信息|用户相关信息|
|&emsp;&emsp;account|账号|string||
|&emsp;&emsp;agencyName|所在网点|string||
|&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;endTime|下班时间|string(date-time)||
|&emsp;&emsp;exclusiveQrCodeUrl|专属二维码|string||
|&emsp;&emsp;id|用户id|string||
|&emsp;&emsp;name|姓名|string||
|&emsp;&emsp;phone|手机号码|string||
|&emsp;&emsp;starLevel|显示星级|integer(int32)||
|&emsp;&emsp;startTime|上班时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"account": "",
		"agencyName": "",
		"avatar": "",
		"endTime": "",
		"exclusiveQrCodeUrl": "",
		"id": "",
		"name": "",
		"phone": "",
		"starLevel": 0,
		"startTime": ""
	},
	"msg": ""
}
```


## 获取当前用户同一个网点的其他快递员


**接口地址**:`/courier/users/sameAgency`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|keyword|关键词|query|false|string||
|page|页码|query|false|integer(int32)||
|pageSize|页面大小|query|false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«用户简单信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«用户简单信息»|分页数据消息体«用户简单信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|用户简单信息|
|&emsp;&emsp;&emsp;&emsp;employeeNumber|雇员编号|string||
|&emsp;&emsp;&emsp;&emsp;name|姓名|string||
|&emsp;&emsp;&emsp;&emsp;userId|用户id|string||
|&emsp;&emsp;page|页码|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸|integer(int32)||
|&emsp;&emsp;pages|总页数|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"counts": 0,
		"items": [
			{
				"employeeNumber": "",
				"name": "",
				"userId": ""
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 获取作业范围


**接口地址**:`/courier/users/scope`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«业务范围信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|业务范围信息|业务范围信息|
|&emsp;&emsp;bid|业务id，可以是机构或快递员|integer(int64)||
|&emsp;&emsp;created|创建时间|integer(int64)||
|&emsp;&emsp;polygon|多边形坐标点，至少3个坐标点，首尾坐标必须相同|array|Coordinate|
|&emsp;&emsp;&emsp;&emsp;latitude||number||
|&emsp;&emsp;&emsp;&emsp;longitude||number||
|&emsp;&emsp;type|类型，1-机构，2-快递员|integer(int32)||
|&emsp;&emsp;updated|更新时间|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"bid": 0,
		"created": 0,
		"polygon": [
			{
				"latitude": 0,
				"longitude": 0
			}
		],
		"type": 0,
		"updated": 0
	},
	"msg": ""
}
```


# 支付相关接口


## 获取支付qrcode


**接口地址**:`/courier/pays/qrCode/get`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "memo": "",
  "payMethod": 2,
  "productOrderNo": "",
  "tradingAmount": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|tradeLaunchVO|tradeLaunchVO|body|true|支付发起对象|支付发起对象|
|&emsp;&emsp;memo|备注，如：运费||true|string||
|&emsp;&emsp;payMethod|支付渠道,1-支付宝，2-微信支付;默认为2||true|integer(int32)||
|&emsp;&emsp;productOrderNo|订单号||true|string||
|&emsp;&emsp;tradingAmount|交易金额，单位：元||true|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«支付二维码相关数据»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|支付二维码相关数据|支付二维码相关数据|
|&emsp;&emsp;qrCode|二维码base64数据|string||
|&emsp;&emsp;tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"qrCode": "",
		"tradingOrderNo": 0
	},
	"msg": ""
}
```


## 获取支付状态


**接口地址**:`/courier/pays/status/{productOrderNo}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|productOrderNo|订单号|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«boolean»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|boolean||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": true,
	"msg": ""
}
```


# 消息相关接口


## 首页相关消息


**接口地址**:`/courier/messages/home/get`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«首页消息相关模型»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|首页消息相关模型|首页消息相关模型|
|&emsp;&emsp;contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息|integer(int32)||
|&emsp;&emsp;minutes|多少分钟前的订单|integer(int32)||
|&emsp;&emsp;newsNum|新消息|integer(int32)||
|&emsp;&emsp;recentMsg|最新信息|string||
|&emsp;&emsp;unRead|当前是否有未读消息|boolean||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"contentType": 0,
		"minutes": 0,
		"newsNum": 0,
		"recentMsg": "",
		"unRead": true
	},
	"msg": ""
}
```


## 获取新系统通知信息


**接口地址**:`/courier/messages/notice/new/get`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«新系统通知信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|新系统通知信息|新系统通知信息|
|&emsp;&emsp;haveNewCancelNotice|是否有快件取消消息|boolean||
|&emsp;&emsp;haveNewDispatchNotice|是否有派件消息|boolean||
|&emsp;&emsp;haveNewReceiveNotice|是否有新的签收消息|boolean||
|&emsp;&emsp;haveNewSendNotice|是否有新的寄件消息|boolean||
|&emsp;&emsp;newCancelNoticeTime|新快件取消消息时间|string(date-time)||
|&emsp;&emsp;newDispatchNoticeTime|新派件消息时间|string(date-time)||
|&emsp;&emsp;newReceiveNoticeTime|新签收消息时间|string(date-time)||
|&emsp;&emsp;newSendNoticeTime|新寄件消息时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"haveNewCancelNotice": true,
		"haveNewDispatchNotice": true,
		"haveNewReceiveNotice": true,
		"haveNewSendNotice": true,
		"newCancelNoticeTime": "",
		"newDispatchNoticeTime": "",
		"newReceiveNoticeTime": "",
		"newSendNoticeTime": ""
	},
	"msg": ""
}
```


## 分页查询消息列表


**接口地址**:`/courier/messages/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息,304:派件相关消息|query|false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«消息列表»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«消息列表»|分页数据消息体«消息列表»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|消息列表|
|&emsp;&emsp;&emsp;&emsp;bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统|integer||
|&emsp;&emsp;&emsp;&emsp;content|消息内容|string||
|&emsp;&emsp;&emsp;&emsp;contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，200：司机端公告，201：司机端系统通知|integer||
|&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;id|消息id|integer||
|&emsp;&emsp;&emsp;&emsp;isRead|消息是否已读，0：未读，1：已读|integer||
|&emsp;&emsp;&emsp;&emsp;readTime|读时间|string||
|&emsp;&emsp;&emsp;&emsp;relevantId|相关id|integer||
|&emsp;&emsp;&emsp;&emsp;title|消息标题|string||
|&emsp;&emsp;&emsp;&emsp;userId|消息接受者|integer||
|&emsp;&emsp;page|页码|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸|integer(int32)||
|&emsp;&emsp;pages|总页数|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"counts": 0,
		"items": [
			{
				"bussinessType": 0,
				"content": "",
				"contentType": 0,
				"created": "",
				"id": 0,
				"isRead": 0,
				"readTime": "",
				"relevantId": 0,
				"title": "",
				"userId": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 全部已读


**接口地址**:`/courier/messages/readAll/{contentType}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，304派件消息|path|true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


## 标记已读


**接口地址**:`/courier/messages/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|取派件任务id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Void»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"msg": ""
}
```


# 登录相关接口


## 账号登录


**接口地址**:`/courier/login/account`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>登录</p>



**请求示例**:


```javascript
{
  "account": "",
  "password": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|accountLoginVO|accountLoginVO|body|true|账号登录|账号登录|
|&emsp;&emsp;account|登录账号||true|string||
|&emsp;&emsp;password|登录密码||true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«登录返回信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|登录返回信息|登录返回信息|
|&emsp;&emsp;token|用户登录token|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"token": ""
	},
	"msg": ""
}
```


# 运输轨迹相关接口


## 快递员上报位置


**接口地址**:`/courier/track/upload`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>快递员上报位置</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|lat|纬度|query|true|number(double)||
|lng|经度|query|true|number(double)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«boolean»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|boolean||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": true,
	"msg": ""
}
```