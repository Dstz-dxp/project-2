# 神领物流 - 司机微服务接口文档


**简介**:神领物流 - 司机微服务接口文档


**HOST**:sl-express-ms-driver-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 司机作业单


## 更新状态


**接口地址**:`/driver-job`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>更新司机作业状态，不允许 PENDING 状态，PROCESSING：出库业务，COMPLETED：入库业务</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|司机作业单id|query|true|integer(int64)||
|status|司机任务状态,可用值:CANCELLED,COMPLETED,CONFIRM,DELIVERED,PENDING,PROCESSING|query|true|||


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


## 根据运输任务生成司机作业单


**接口地址**:`/driver-job/createDriverJob/{transportTaskId}/{driverId}`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运输任务生成司机作业单</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverId|司机id|path|true|integer(int64)||
|transportTaskId|运输任务id|path|true|integer(int64)||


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


## 延迟提货


**接口地址**:`/driver-job/delayDelivery`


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
|driverDelayDeliveryDTO|driverDelayDeliveryDTO|body|true|延迟提货对象|延迟提货对象|
|&emsp;&emsp;delayReason|延迟原因||true|string||
|&emsp;&emsp;delayTime|延迟时间||true|string||
|&emsp;&emsp;id|司机作业单id||true|string||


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


## 司机入库


**接口地址**:`/driver-job/intoStorage`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>司机入库，修改运单的当前节点和下个节点 以及 修改运单为待调度状态，结束运输任务</p>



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
|driverDeliverDTO|driverDeliverDTO|body|true|司机交付对象|司机交付对象|
|&emsp;&emsp;deliverPicture|交付图片,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;id|司机作业id||true|string||
|&emsp;&emsp;transportCertificate|交付凭证,多个图片url以逗号分隔||true|string||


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


## 司机作业单月度统计


**接口地址**:`/driver-job/jobMonthlyStatistics/{driverId}/{month}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据月份统计司机作业单数据</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverId|司机id|path|true|string||
|month|月份|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|任务数据统计|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|completedAmounts|完成任务数量，基于实际完成时间统计|integer(int32)|integer(int32)|
|dailyMileage|每日里程，基于实际完成时间统计|array|每日里程|
|&emsp;&emsp;dateTime|日期,格式：2022-07-16 00:00:00|string(date-time)||
|&emsp;&emsp;mileage|里程，单位：公里;计算公式：原始数据（单位米）/1000 四舍五入取整|integer(int64)||
|taskAmounts|任务数量,基于计划完成时间统计|integer(int32)|integer(int32)|
|transportMileage|运输里程，单位：公里，基于实际完成时间统计|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"completedAmounts": 0,
	"dailyMileage": [
		{
			"dateTime": "",
			"mileage": 0
		}
	],
	"taskAmounts": 0,
	"transportMileage": 0
}
```


## 司机出库


**接口地址**:`/driver-job/outStorage`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>司机出库，修改运单为运输中状态，开始运输任务</p>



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
|driverPickUpDTO|driverPickUpDTO|body|true|提货对象|提货对象|
|&emsp;&emsp;cargoPickUpPicture|提货凭证,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;cargoPicture|货物照片,多个图片url以逗号分隔||true|string||
|&emsp;&emsp;id|司机作业id||true|string||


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


## 分页查询


**接口地址**:`/driver-job/pageQuery`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "driverId": 0,
  "id": 0,
  "maxTaskTime": "2022-07-13 23:59:59",
  "minTaskTime": "2022-07-13 00:00:00",
  "page": 1,
  "pageSize": 10,
  "statusList": [],
  "transportTaskId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverJobPageQueryDTO|driverJobPageQueryDTO|body|true|司机作业单分页查询|司机作业单分页查询|
|&emsp;&emsp;driverId|司机id||false|integer(int64)||
|&emsp;&emsp;id|司机作业单id||false|integer(int64)||
|&emsp;&emsp;maxTaskTime|最大任务时间||false|string(date-time)||
|&emsp;&emsp;minTaskTime|最小任务时间||false|string(date-time)||
|&emsp;&emsp;page|页码||true|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸||true|integer(int32)||
|&emsp;&emsp;statusList|作业状态，1为待提货）、2为在途(在途和已交付)、3为改派、5为已作废、6为已完成（已回车登记）||false|array|string|
|&emsp;&emsp;transportTaskId|运输任务id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«司机作业单»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|司机作业单|
|&emsp;&emsp;actualArrivalTime||string(date-time)||
|&emsp;&emsp;actualDepartureTime||string(date-time)||
|&emsp;&emsp;created||string(date-time)||
|&emsp;&emsp;driverId||integer(int64)||
|&emsp;&emsp;enablePickUp||boolean||
|&emsp;&emsp;endAgencyId||integer(int64)||
|&emsp;&emsp;finishHandover||string||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;planArrivalTime||string(date-time)||
|&emsp;&emsp;planDepartureTime||string(date-time)||
|&emsp;&emsp;startAgencyId||integer(int64)||
|&emsp;&emsp;startHandover||string||
|&emsp;&emsp;status|可用值:CANCELLED,COMPLETED,CONFIRM,DELIVERED,PENDING,PROCESSING|string||
|&emsp;&emsp;transportTaskId||integer(int64)||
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
			"created": "",
			"driverId": 0,
			"enablePickUp": true,
			"endAgencyId": 0,
			"finishHandover": "",
			"id": 0,
			"planArrivalTime": "",
			"planDepartureTime": "",
			"startAgencyId": 0,
			"startHandover": "",
			"status": "",
			"transportTaskId": 0
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 根据运输任务删除司机作业单


**接口地址**:`/driver-job/removeByTransportTaskId/{transportTaskId}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运输任务删除司机作业单</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportTaskId|运输任务id|path|true|integer(int64)||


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


## 回车登记


**接口地址**:`/driver-job/returnRegister`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>回车登记,并设置下一次车辆计划</p>



**请求示例**:


```javascript
{
  "accidentDescription": "",
  "accidentImages": "",
  "accidentType": "",
  "breakRulesDescription": "",
  "breakRulesType": "",
  "deductPoints": 0,
  "faultDescription": "",
  "faultImages": "",
  "faultType": "",
  "id": "",
  "intoStorageTime": "2022-07-18 17:00:00",
  "isAccident": true,
  "isAvailable": true,
  "isBreakRules": true,
  "isFault": true,
  "outStorageTime": "2022-07-18 17:00:00",
  "penaltyAmount": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverReturnRegisterDTO|driverReturnRegisterDTO|body|true|DriverReturnRegisterDTO|DriverReturnRegisterDTO|
|&emsp;&emsp;accidentDescription|事故说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;accidentImages|事故图片||false|string||
|&emsp;&emsp;accidentType|事故类型，1-直行事故，2-追尾事故，3-超车事故，4-左转弯事故，5-右转弯事故，6-弯道事故，7-坡道事故，8-会车事故，9-其他,可用值:CURVE_ACCIDENT,LEFT_TURN_ACCIDENT,OTHER_ACCIDENT,OVERTAKING_ACCIDENT,RAMP_ACCIDENT,REAR_END_COLLISION,RIGHT_TURN_ACCIDENT,STRAIGHT_ACCIDENT,TRAFFIC_ACCIDENT||false|string||
|&emsp;&emsp;breakRulesDescription|违章说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;breakRulesType|违章类型，1-闯红灯，2-无证驾驶，3-超载，4-酒后驾驶，5-超速行驶，6-其他,可用值:DRIVING_WITHOUT_LICENSE,DRUNK_DRIVING,OTHER_BREAK,OVERLOAD,OVER_SPEED,RUN_THE_RED_LIGHT||false|string||
|&emsp;&emsp;deductPoints|扣分数据||false|integer(int32)||
|&emsp;&emsp;faultDescription|故障说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;faultImages|故障图片||false|string||
|&emsp;&emsp;faultType|故障类型，1-发动机启动困难，2-不着车，3-漏油，4-漏水，5-照明失灵，6-有异响，7-排烟异常，8-温度异常，9-其他,可用值:ABNORMAL_NOISE,ABNORMAL_SMOKE,ABNORMAL_TEMPERATURE,DIFFICULTY_IN_STARTING_THE_ENGINE,LIGHTING_FAILURE,NO_TRUCK,OIL_LEAKAGE,OTHER_FAULT,WATER_LEAKAGE||false|string||
|&emsp;&emsp;id|运输任务id||true|string||
|&emsp;&emsp;intoStorageTime|回车时间||true|string||
|&emsp;&emsp;isAccident|是否出现事故||true|boolean||
|&emsp;&emsp;isAvailable|车辆是否可用||false|boolean||
|&emsp;&emsp;isBreakRules|车辆是否违章||true|boolean||
|&emsp;&emsp;isFault|车辆是否故障||true|boolean||
|&emsp;&emsp;outStorageTime|出车时间||true|string||
|&emsp;&emsp;penaltyAmount|罚款金额||false|number||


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


**接口地址**:`/driver-job/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据id获取司机作业单信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|司机作业单id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|司机作业单|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|actualArrivalTime||string(date-time)|string(date-time)|
|actualDepartureTime||string(date-time)|string(date-time)|
|created||string(date-time)|string(date-time)|
|driverId||integer(int64)|integer(int64)|
|enablePickUp||boolean||
|endAgencyId||integer(int64)|integer(int64)|
|finishHandover||string||
|id||integer(int64)|integer(int64)|
|planArrivalTime||string(date-time)|string(date-time)|
|planDepartureTime||string(date-time)|string(date-time)|
|startAgencyId||integer(int64)|integer(int64)|
|startHandover||string||
|status|可用值:CANCELLED,COMPLETED,CONFIRM,DELIVERED,PENDING,PROCESSING|string||
|transportTaskId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"actualArrivalTime": "",
	"actualDepartureTime": "",
	"created": "",
	"driverId": 0,
	"enablePickUp": true,
	"endAgencyId": 0,
	"finishHandover": "",
	"id": 0,
	"planArrivalTime": "",
	"planDepartureTime": "",
	"startAgencyId": 0,
	"startHandover": "",
	"status": "",
	"transportTaskId": 0
}
```