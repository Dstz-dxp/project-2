# 神领物流 - 司机端接口文档


**简介**:神领物流 - 司机端接口文档


**HOST**:sl-express-gateway.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 任务相关接口


## 延迟提货


**接口地址**:`/driver/tasks/delay`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>延迟时间以提货时间往后推最多不超过2小时</p>



**请求示例**:


```javascript
{
  "delayReason": "",
  "delayTime": "2022-07-18 15:20:00",
  "id": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverDelayDeliveryVO|driverDelayDeliveryVO|body|true|延迟提货对象|延迟提货对象|
|&emsp;&emsp;delayReason|延迟原因||true|string||
|&emsp;&emsp;delayTime|延迟时间||true|string||
|&emsp;&emsp;id|司机作业单id||true|string||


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


## 交付


**接口地址**:`/driver/tasks/deliver`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>交付需要更新关联司机作业单、运输任务</p>



**请求示例**:


```javascript
{
  "deliverPicture": "",
  "id": "",
  "transportCertificate": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverDeliverVO|driverDeliverVO|body|true|司机交付对象|司机交付对象|
|&emsp;&emsp;deliverPicture|交付图片,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;id|司机作业id||true|string||
|&emsp;&emsp;transportCertificate|交付凭证,多个图片url以逗号分隔||true|string||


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


## 任务详情


**接口地址**:`/driver/tasks/details/{jobId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>获取任务详情</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|jobId|作业id|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«司机作业单详情»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|司机作业单详情|司机作业单详情|
|&emsp;&emsp;actualArrivalTime|实际到达时间|string(date-time)||
|&emsp;&emsp;actualDepartureTime|实际发车时间|string(date-time)||
|&emsp;&emsp;cargoPickUpPicture|提货凭证|array|string|
|&emsp;&emsp;cargoPicture|提货图片|array|string|
|&emsp;&emsp;deliverPicture|回单图片|array|string|
|&emsp;&emsp;driverId|司机id|string||
|&emsp;&emsp;driverName|司机姓名|string||
|&emsp;&emsp;endAddress|目的市|string||
|&emsp;&emsp;endAgencyId|目的机构id|string||
|&emsp;&emsp;endCity|目的机构详细地址|string||
|&emsp;&emsp;endProvince|目的省份|string||
|&emsp;&emsp;finishHandover|交付对接人|string||
|&emsp;&emsp;finishHandoverPhone|交付对接人电话|string||
|&emsp;&emsp;id|司机作业单id|string||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;planArrivalTime|计划到达时间|string(date-time)||
|&emsp;&emsp;planDepartureTime|计划发车时间|string(date-time)||
|&emsp;&emsp;startAddress|起始机构详细地址|string||
|&emsp;&emsp;startAgencyId|起始机构id|string||
|&emsp;&emsp;startCity|起始市|string||
|&emsp;&emsp;startHandover|提货对接人|string||
|&emsp;&emsp;startHandoverPhone|提货对接人电话|string||
|&emsp;&emsp;startProvince|起始省份|string||
|&emsp;&emsp;status|作业状态，1为待提货）、2为在途）、3为改派）、4为已交付）、5为已作废|integer(int32)||
|&emsp;&emsp;transportCertificate|回单凭证|array|string|
|&emsp;&emsp;transportTaskId|运输任务id|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"actualArrivalTime": "",
		"actualDepartureTime": "",
		"cargoPickUpPicture": [],
		"cargoPicture": [],
		"deliverPicture": [],
		"driverId": "",
		"driverName": "",
		"endAddress": "",
		"endAgencyId": "",
		"endCity": "",
		"endProvince": "",
		"finishHandover": "",
		"finishHandoverPhone": "",
		"id": "",
		"licensePlate": "",
		"planArrivalTime": "",
		"planDepartureTime": "",
		"startAddress": "",
		"startAgencyId": "",
		"startCity": "",
		"startHandover": "",
		"startHandoverPhone": "",
		"startProvince": "",
		"status": 0,
		"transportCertificate": [],
		"transportTaskId": ""
	},
	"msg": ""
}
```


## 联系调度中心


**接口地址**:`/driver/tasks/dispatchCenterPhone`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>司机无法主动取消任务，需要联系调度中心</p>



**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«string»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": "",
	"msg": ""
}
```


## 任务列表


**接口地址**:`/driver/tasks/list`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>分页查询任务列表</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||
|status|作业状态，1为待提货）、2为在途(在途和已交付)、3为改派、5为已作废、6为已完成（已回车登记）|query|true|integer(int32)||
|endTime|结束时间|query|false|string||
|startTime|开始时间|query|false|string||
|transportTaskId|运输任务id|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«司机作业单»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«司机作业单»|分页数据消息体«司机作业单»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|司机作业单|
|&emsp;&emsp;&emsp;&emsp;actualArrivalTime|实际到达时间|string||
|&emsp;&emsp;&emsp;&emsp;actualDepartureTime|实际发车时间|string||
|&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;driverId|司机id|string||
|&emsp;&emsp;&emsp;&emsp;enablePickUp|是否可提货|boolean||
|&emsp;&emsp;&emsp;&emsp;endAddress|目的机构地址|string||
|&emsp;&emsp;&emsp;&emsp;endAgencyId|目的机构id|integer||
|&emsp;&emsp;&emsp;&emsp;finishHandover|交付对接人|string||
|&emsp;&emsp;&emsp;&emsp;id|司机作业单id|string||
|&emsp;&emsp;&emsp;&emsp;planArrivalTime|计划到达时间|string||
|&emsp;&emsp;&emsp;&emsp;planDepartureTime|计划发车时间|string||
|&emsp;&emsp;&emsp;&emsp;startAddress|起始机构地址|string||
|&emsp;&emsp;&emsp;&emsp;startAgencyId|起始机构id|integer||
|&emsp;&emsp;&emsp;&emsp;startHandover|提货对接人|string||
|&emsp;&emsp;&emsp;&emsp;status|作业状态，1为待提货）、2为在途）、3为改派）、4为已交付）、5为已作废,可用值:CANCELLED,COMPLETED,CONFIRM,DELIVERED,PENDING,PROCESSING|string||
|&emsp;&emsp;&emsp;&emsp;transportTaskId|运输任务id|string||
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
				"actualArrivalTime": "",
				"actualDepartureTime": "",
				"created": "",
				"driverId": "",
				"enablePickUp": true,
				"endAddress": "",
				"endAgencyId": 0,
				"finishHandover": "",
				"id": "",
				"planArrivalTime": "",
				"planDepartureTime": "",
				"startAddress": "",
				"startAgencyId": 0,
				"startHandover": "",
				"status": "",
				"transportTaskId": ""
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 条件查询货物信息列表


**接口地址**:`/driver/tasks/orders`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运输任务id分页查询运单列表</p>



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
|200|OK|R«分页数据消息体«运单»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«运单»|分页数据消息体«运单»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|运单|
|&emsp;&emsp;&emsp;&emsp;count|数量|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;id|运单id|string||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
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
				"count": 0,
				"createTime": "",
				"id": "",
				"totalWeight": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 提货


**接口地址**:`/driver/tasks/takeDelivery`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>提货需要更新关联司机作业单、运输任务</p>



**请求示例**:


```javascript
{
  "cargoPickUpPicture": "",
  "cargoPicture": "",
  "id": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverPickUpVO|driverPickUpVO|body|true|提货对象|提货对象|
|&emsp;&emsp;cargoPickUpPicture|提货凭证,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;cargoPicture|货物照片,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;id|司机作业id||true|string||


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


## 回车登记


**接口地址**:`/driver/tasks/truckRegistration`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>回车登记,并根据是否可用设置车辆状态</p>



**请求示例**:


```javascript
{
  "accidentDescription": "",
  "accidentImages": "",
  "accidentType": "",
  "breakRulesDescription": "",
  "breakRulesType": "",
  "deductPoints": 0,
  "endTime": "2022-07-18 17:00:00",
  "faultDescription": "",
  "faultImages": "",
  "faultType": "",
  "id": "",
  "isAccident": true,
  "isAvailable": true,
  "isBreakRules": true,
  "isFault": true,
  "penaltyAmount": 0,
  "startTime": "2022-07-18 17:00:00"
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverDeliverVO|driverDeliverVO|body|true|DriverReturnRegisterVO|DriverReturnRegisterVO|
|&emsp;&emsp;accidentDescription|事故说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;accidentImages|事故图片||false|string||
|&emsp;&emsp;accidentType|事故类型，1-直行事故，2-追尾事故，3-超车事故，4-左转弯事故，5-右转弯事故，6-弯道事故，7-坡道事故，8-会车事故，9-其他,可用值:CURVE_ACCIDENT,LEFT_TURN_ACCIDENT,OTHER_ACCIDENT,OVERTAKING_ACCIDENT,RAMP_ACCIDENT,REAR_END_COLLISION,RIGHT_TURN_ACCIDENT,STRAIGHT_ACCIDENT,TRAFFIC_ACCIDENT||false|string||
|&emsp;&emsp;breakRulesDescription|违章说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;breakRulesType|违章类型，1-闯红灯，2-无证驾驶，3-超载，4-酒后驾驶，5-超速行驶，6-其他,可用值:DRIVING_WITHOUT_LICENSE,DRUNK_DRIVING,OTHER_BREAK,OVERLOAD,OVER_SPEED,RUN_THE_RED_LIGHT||false|string||
|&emsp;&emsp;deductPoints|扣分数据||false|integer(int32)||
|&emsp;&emsp;endTime|回车时间||true|string||
|&emsp;&emsp;faultDescription|故障说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;faultImages|故障图片||false|string||
|&emsp;&emsp;faultType|故障类型，1-发动机启动困难，2-不着车，3-漏油，4-漏水，5-照明失灵，6-有异响，7-排烟异常，8-温度异常，9-其他,可用值:ABNORMAL_NOISE,ABNORMAL_SMOKE,ABNORMAL_TEMPERATURE,DIFFICULTY_IN_STARTING_THE_ENGINE,LIGHTING_FAILURE,NO_TRUCK,OIL_LEAKAGE,OTHER_FAULT,WATER_LEAKAGE||false|string||
|&emsp;&emsp;id|运输任务id||true|string||
|&emsp;&emsp;isAccident|是否出现事故||true|boolean||
|&emsp;&emsp;isAvailable|车辆是否可用||false|boolean||
|&emsp;&emsp;isBreakRules|车辆是否违章||true|boolean||
|&emsp;&emsp;isFault|车辆是否故障||true|boolean||
|&emsp;&emsp;penaltyAmount|罚款金额||false|number||
|&emsp;&emsp;startTime|出车时间||true|string||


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


# 我的相关接口


## 用户信息


**接口地址**:`/driver/users`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>获取当前用户信息</p>



**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«用户信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|用户信息|用户信息|
|&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;name|姓名|string||
|&emsp;&emsp;number|司机编号|string||
|&emsp;&emsp;phone|手机号|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"avatar": "",
		"name": "",
		"number": "",
		"phone": ""
	},
	"msg": ""
}
```


## 任务数据


**接口地址**:`/driver/users/taskReport`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>统计任务数量及每日里程数据</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|month|月份|query|true|string||
|year|年份|query|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«任务数据统计»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|任务数据统计|任务数据统计|
|&emsp;&emsp;completedAmounts|完成任务数量，基于实际完成时间统计|integer(int32)||
|&emsp;&emsp;dailyMileage|每日里程，基于实际完成时间统计|array|每日里程|
|&emsp;&emsp;&emsp;&emsp;dateTime|日期,格式：2022-07-16 00:00:00|string||
|&emsp;&emsp;&emsp;&emsp;mileage|里程，单位：公里;计算公式：原始数据（单位米）/1000 四舍五入取整|integer||
|&emsp;&emsp;taskAmounts|任务数量,基于计划完成时间统计|integer(int32)||
|&emsp;&emsp;transportMileage|运输里程，单位：公里，基于实际完成时间统计|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"completedAmounts": 0,
		"dailyMileage": [
			{
				"dateTime": "",
				"mileage": 0
			}
		],
		"taskAmounts": 0,
		"transportMileage": 0
	},
	"msg": ""
}
```


## 车辆信息


**接口地址**:`/driver/users/truck`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>获取关联用户的车辆信息</p>



**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车辆信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车辆信息|车辆信息|
|&emsp;&emsp;allowableLoad|载重|string||
|&emsp;&emsp;id|车辆编号|string||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;picture|图片|string||
|&emsp;&emsp;truckType|车辆类型名称|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableLoad": "",
		"id": "",
		"licensePlate": "",
		"picture": "",
		"truckType": ""
	},
	"msg": ""
}
```


# 文件上传相关接口


## 图片上传


**接口地址**:`/driver/files/imageUpload`


**请求方式**:`POST`


**请求数据类型**:`multipart/form-data`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|file||formData|false|file||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«string»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": "",
	"msg": ""
}
```


## 文件上传


**接口地址**:`/driver/files/upload`


**请求方式**:`POST`


**请求数据类型**:`multipart/form-data`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|file||formData|false|file||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«string»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": "",
	"msg": ""
}
```


# 消息相关接口


## 根据类型查询未读消息数量


**接口地址**:`/driver/messages/countType/{contentType}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|contentType|消息类型，200：司机端公告，201：司机端系统通知;特别的，0代表查询全部未读|path|true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«int»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|integer(int32)|integer(int32)|
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": 0,
	"msg": ""
}
```


## 分页查询消息列表


**接口地址**:`/driver/messages/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|contentType|消息类型，200：司机端公告，201：司机端系统通知|query|true|integer(int32)||
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«消息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«消息»|分页数据消息体«消息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|消息|
|&emsp;&emsp;&emsp;&emsp;bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统|integer||
|&emsp;&emsp;&emsp;&emsp;content|消息内容|string||
|&emsp;&emsp;&emsp;&emsp;contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，200：司机端公告，201：司机端系统通知|integer||
|&emsp;&emsp;&emsp;&emsp;createUser|创建者|integer||
|&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;id|主键|integer||
|&emsp;&emsp;&emsp;&emsp;isRead|消息是否已读，0：未读，1：已读|integer||
|&emsp;&emsp;&emsp;&emsp;readTime|读时间|string||
|&emsp;&emsp;&emsp;&emsp;relevantId|相关id|integer||
|&emsp;&emsp;&emsp;&emsp;title|消息标题|string||
|&emsp;&emsp;&emsp;&emsp;updateUser|更新者|integer||
|&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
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
				"createUser": 0,
				"created": "",
				"id": 0,
				"isRead": 0,
				"readTime": "",
				"relevantId": 0,
				"title": "",
				"updateUser": 0,
				"updated": "",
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


## 标记已读


**接口地址**:`/driver/messages/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||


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


**接口地址**:`/driver/login/account`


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
|accountLoginVO|accountLoginVO|body|true|账号登录请求|账号登录请求|
|&emsp;&emsp;account|登录账号||true|string||
|&emsp;&emsp;password|登录密码||true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«string»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": "",
	"msg": ""
}
```


# 运输轨迹相关接口


## 车辆上报位置


**接口地址**:`/driver/track/upload`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>车辆上报位置</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|lat|纬度|query|true|string||
|lng|经度|query|true|string||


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