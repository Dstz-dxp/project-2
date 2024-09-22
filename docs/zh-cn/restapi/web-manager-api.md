# 神领物流 - 管理后台微服务接口文档


**简介**:神领物流 - 管理后台微服务接口文档


**HOST**:sl-express-gateway.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 司机管理


## 获取司机分页数据


**接口地址**:`/manager/driver/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页尺寸|query|true|integer(int32)||
|account|司机编号 账号|query|false|string||
|agentId|机构ID|query|false|integer(int64)||
|name|司机名称|query|false|string||
|phone|电话|query|false|string||
|workStatus|工作状态|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«司机基本信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«司机基本信息»|分页数据消息体«司机基本信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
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
				"account": "",
				"age": 0,
				"agency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"id": 0,
				"mobile": "",
				"name": "",
				"picture": "",
				"truck": {
					"allowableLoad": 0,
					"allowableVolume": 0,
					"brand": "",
					"deviceGpsId": "",
					"driverName": "",
					"driverNum": 0,
					"id": 0,
					"licensePlate": "",
					"loadingRatio": 0,
					"picture": "",
					"runStatus": 0,
					"status": 0,
					"transportLineName": "",
					"truckLicenseId": 0,
					"truckTypeId": 0,
					"truckTypeName": "",
					"workStatus": 0
				},
				"userId": 0,
				"workDate": "",
				"workStatus": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 司机安排车辆 【司机：车辆 = n:1】


**接口地址**:`/manager/driver/truckDrivers`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "driverIds": [],
  "truckId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bindingDriversVO|bindingDriversVO|body|true|BindingDriversVO|BindingDriversVO|
|&emsp;&emsp;driverIds|司机id列表||false|array|integer|
|&emsp;&emsp;truckId|车辆id||false|integer(int64)||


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


## 获取司机基本信息详情


**接口地址**:`/manager/driver/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|司机id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«司机基本信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|司机基本信息|司机基本信息|
|&emsp;&emsp;account|工号|string||
|&emsp;&emsp;age|年龄|integer(int32)||
|&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;id|司机ID|integer(int64)||
|&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;userId|用户ID|integer(int64)||
|&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"account": "",
		"age": 0,
		"agency": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"id": 0,
		"mobile": "",
		"name": "",
		"picture": "",
		"truck": {
			"allowableLoad": 0,
			"allowableVolume": 0,
			"brand": "",
			"deviceGpsId": "",
			"driverName": "",
			"driverNum": 0,
			"id": 0,
			"licensePlate": "",
			"loadingRatio": 0,
			"picture": "",
			"runStatus": 0,
			"status": 0,
			"transportLineName": "",
			"truckLicenseId": 0,
			"truckTypeId": 0,
			"truckTypeName": "",
			"workStatus": 0
		},
		"userId": 0,
		"workDate": "",
		"workStatus": 0
	},
	"msg": ""
}
```


## 保存司机信息


**接口地址**:`/manager/driver/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "age": 0,
  "avatar": "",
  "mobile": "",
  "name": "",
  "userId": 0,
  "workNumber": "",
  "workStatus": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|司机id|path|true|integer(int64)||
|vo|vo|body|true|DriverUpdateVO|DriverUpdateVO|
|&emsp;&emsp;age|年龄||false|integer(int32)||
|&emsp;&emsp;avatar|头像||false|string||
|&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;name|司机姓名||false|string||
|&emsp;&emsp;userId|司机id||false|integer(int64)||
|&emsp;&emsp;workNumber|工号||false|string||
|&emsp;&emsp;workStatus|工作状态||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«DriverUpdateVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|DriverUpdateVO|DriverUpdateVO|
|&emsp;&emsp;age|年龄|integer(int32)||
|&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;userId|司机id|integer(int64)||
|&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;workStatus|工作状态|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"age": 0,
		"avatar": "",
		"mobile": "",
		"name": "",
		"userId": 0,
		"workNumber": "",
		"workStatus": 0
	},
	"msg": ""
}
```


## 保存司机驾驶证信息


**接口地址**:`/manager/driverLicense`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "allowableType": "",
  "driverAge": 0,
  "id": 0,
  "initialCertificateDate": "",
  "licenseNumber": "",
  "licenseType": "",
  "passCertificate": "",
  "picture": "",
  "qualificationCertificate": "",
  "userId": 0,
  "validPeriod": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|司机驾驶证信息|司机驾驶证信息|
|&emsp;&emsp;allowableType|准驾车型||false|string||
|&emsp;&emsp;driverAge|驾龄||false|integer(int32)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;initialCertificateDate|初次领证日期||false|string||
|&emsp;&emsp;licenseNumber|驾驶证号||false|string||
|&emsp;&emsp;licenseType|驾驶证类型||false|string||
|&emsp;&emsp;passCertificate|入场证信息||false|string||
|&emsp;&emsp;picture|图片||false|string||
|&emsp;&emsp;qualificationCertificate|从业资格证信息||false|string||
|&emsp;&emsp;userId|司机id||false|integer(int64)||
|&emsp;&emsp;validPeriod|有效期限||false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«司机驾驶证信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|司机驾驶证信息|司机驾驶证信息|
|&emsp;&emsp;allowableType|准驾车型|string||
|&emsp;&emsp;driverAge|驾龄|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;initialCertificateDate|初次领证日期|string||
|&emsp;&emsp;licenseNumber|驾驶证号|string||
|&emsp;&emsp;licenseType|驾驶证类型|string||
|&emsp;&emsp;passCertificate|入场证信息|string||
|&emsp;&emsp;picture|图片|string||
|&emsp;&emsp;qualificationCertificate|从业资格证信息|string||
|&emsp;&emsp;userId|司机id|integer(int64)||
|&emsp;&emsp;validPeriod|有效期限|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableType": "",
		"driverAge": 0,
		"id": 0,
		"initialCertificateDate": "",
		"licenseNumber": "",
		"licenseType": "",
		"passCertificate": "",
		"picture": "",
		"qualificationCertificate": "",
		"userId": 0,
		"validPeriod": ""
	},
	"msg": ""
}
```


## 获取司机驾驶证信息


**接口地址**:`/manager/driverLicense/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|司机id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«司机驾驶证信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|司机驾驶证信息|司机驾驶证信息|
|&emsp;&emsp;allowableType|准驾车型|string||
|&emsp;&emsp;driverAge|驾龄|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;initialCertificateDate|初次领证日期|string||
|&emsp;&emsp;licenseNumber|驾驶证号|string||
|&emsp;&emsp;licenseType|驾驶证类型|string||
|&emsp;&emsp;passCertificate|入场证信息|string||
|&emsp;&emsp;picture|图片|string||
|&emsp;&emsp;qualificationCertificate|从业资格证信息|string||
|&emsp;&emsp;userId|司机id|integer(int64)||
|&emsp;&emsp;validPeriod|有效期限|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableType": "",
		"driverAge": 0,
		"id": 0,
		"initialCertificateDate": "",
		"licenseNumber": "",
		"licenseType": "",
		"passCertificate": "",
		"picture": "",
		"qualificationCertificate": "",
		"userId": 0,
		"validPeriod": ""
	},
	"msg": ""
}
```


# 回车登记


## 回车登记详情


**接口地址**:`/manager/truck-return-register/detail/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|回车登记id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«回车登记详情»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|回车登记详情|回车登记详情|
|&emsp;&emsp;accidentDescription|事故说明，类型为“其他”时填写|string||
|&emsp;&emsp;accidentImages|事故图片|string||
|&emsp;&emsp;accidentType|事故类型，1-直行事故，2-追尾事故，3-超车事故，4-左转弯事故，5-右转弯事故，6-弯道事故，7-坡道事故，8-会车事故，9-其他,可用值:CURVE_ACCIDENT,LEFT_TURN_ACCIDENT,OTHER_ACCIDENT,OVERTAKING_ACCIDENT,RAMP_ACCIDENT,REAR_END_COLLISION,RIGHT_TURN_ACCIDENT,STRAIGHT_ACCIDENT,TRAFFIC_ACCIDENT|string||
|&emsp;&emsp;breakRulesDescription|违章说明，类型为“其他”时填写|string||
|&emsp;&emsp;breakRulesType|违章类型，1-闯红灯，2-无证驾驶，3-超载，4-酒后驾驶，5-超速行驶,可用值:DRIVING_WITHOUT_LICENSE,DRUNK_DRIVING,OTHER_BREAK,OVERLOAD,OVER_SPEED,RUN_THE_RED_LIGHT|string||
|&emsp;&emsp;deductPoints|扣分|integer(int32)||
|&emsp;&emsp;driverIds|司机id列表|array|integer|
|&emsp;&emsp;driverName|司机姓名|string||
|&emsp;&emsp;endAgencyId|结束机构id|integer(int64)||
|&emsp;&emsp;endAgencyName|结束机构名称|string||
|&emsp;&emsp;faultDescription|故障说明，类型为“其他”时填写|string||
|&emsp;&emsp;faultImages|故障图片|string||
|&emsp;&emsp;faultType|故障类型，1-发动机启动困难，2-不着车，3-漏油，4-漏水，5-照明失灵，6-有异响，7-排烟异常，8-温度异常，9-其他,可用值:ABNORMAL_NOISE,ABNORMAL_SMOKE,ABNORMAL_TEMPERATURE,DIFFICULTY_IN_STARTING_THE_ENGINE,LIGHTING_FAILURE,NO_TRUCK,OIL_LEAKAGE,OTHER_FAULT,WATER_LEAKAGE|string||
|&emsp;&emsp;id|回车登记id|integer(int64)||
|&emsp;&emsp;intoStorageTime|回车时间|string(date-time)||
|&emsp;&emsp;isAccident|车辆是否发生事故|boolean||
|&emsp;&emsp;isAvailable|车辆是否可用|boolean||
|&emsp;&emsp;isBreakRules|车辆是否违章|boolean||
|&emsp;&emsp;isFault|车辆是否故障|boolean||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;outStorageTime|出车时间|string(date-time)||
|&emsp;&emsp;penaltyAmount|罚款金额|number||
|&emsp;&emsp;startAgencyId|起始机构id|integer(int64)||
|&emsp;&emsp;startAgencyName|起始机构名称|string||
|&emsp;&emsp;transportTaskId|运输任务id|integer(int64)||
|&emsp;&emsp;truckId|车辆id|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"accidentDescription": "",
		"accidentImages": "",
		"accidentType": "",
		"breakRulesDescription": "",
		"breakRulesType": "",
		"deductPoints": 0,
		"driverIds": [],
		"driverName": "",
		"endAgencyId": 0,
		"endAgencyName": "",
		"faultDescription": "",
		"faultImages": "",
		"faultType": "",
		"id": 0,
		"intoStorageTime": "",
		"isAccident": true,
		"isAvailable": true,
		"isBreakRules": true,
		"isFault": true,
		"licensePlate": "",
		"outStorageTime": "",
		"penaltyAmount": 0,
		"startAgencyId": 0,
		"startAgencyName": "",
		"transportTaskId": 0,
		"truckId": 0
	},
	"msg": ""
}
```


## 分页查询回车登记列表


**接口地址**:`/manager/truck-return-register/pageQuery`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "endAgencyId": 0,
  "intoStorageEndTime": "2022-09-13 15:37:00",
  "intoStorageStartTime": "2022-09-12 15:37:00",
  "isAvailable": true,
  "page": 1,
  "pageSize": 10,
  "startAgencyId": 0,
  "transportTaskId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|回车登记分页查询条件|回车登记分页查询条件|
|&emsp;&emsp;endAgencyId|结束机构id||false|integer(int64)||
|&emsp;&emsp;intoStorageEndTime|结束回车时间||false|string(date-time)||
|&emsp;&emsp;intoStorageStartTime|开始回车时间||false|string(date-time)||
|&emsp;&emsp;isAvailable|车辆是否可用||false|boolean||
|&emsp;&emsp;page|页码||true|integer(int32)||
|&emsp;&emsp;pageSize|页面大小||true|integer(int32)||
|&emsp;&emsp;startAgencyId|起始机构id||false|integer(int64)||
|&emsp;&emsp;transportTaskId|运输任务id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«回车登记列表元素»»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«回车登记列表元素»|分页数据消息体«回车登记列表元素»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|回车登记列表元素|
|&emsp;&emsp;&emsp;&emsp;endAgencyId|结束机构id|integer||
|&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构名称|string||
|&emsp;&emsp;&emsp;&emsp;id|回车登记id|integer||
|&emsp;&emsp;&emsp;&emsp;intoStorageTime|回车时间|string||
|&emsp;&emsp;&emsp;&emsp;isAvailable|车辆是否可用|boolean||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;outStorageTime|出车时间|string||
|&emsp;&emsp;&emsp;&emsp;startAgencyId|起始机构id|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyName|起始机构名称|string||
|&emsp;&emsp;&emsp;&emsp;transportOrderNumber|运单数量|integer||
|&emsp;&emsp;&emsp;&emsp;transportTaskId|运输任务id|integer||
|&emsp;&emsp;&emsp;&emsp;truckId|车辆id|integer||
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
				"endAgencyId": 0,
				"endAgencyName": "",
				"id": 0,
				"intoStorageTime": "2022-09-12 15:37:00",
				"isAvailable": true,
				"licensePlate": "",
				"outStorageTime": "2022-09-12 15:16:00",
				"startAgencyId": 0,
				"startAgencyName": "",
				"transportOrderNumber": 0,
				"transportTaskId": 0,
				"truckId": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


# 工作台


## 查询一条数据


**接口地址**:`/manager/workspace`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«工作台数据»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|工作台数据Res|工作台数据Res|
|&emsp;&emsp;backlog|待办事项|待办事项|待办事项|
|&emsp;&emsp;&emsp;&emsp;timeoutTransportTaskNumber|超时运输任务数量|integer||
|&emsp;&emsp;&emsp;&emsp;timeoutTransportTaskRate|超时运输任务比率|number||
|&emsp;&emsp;&emsp;&emsp;unassignedTransportTaskNumber|未分配运输任务数量|integer||
|&emsp;&emsp;&emsp;&emsp;unassignedTransportTaskRate|未分配运输任务比率|number||
|&emsp;&emsp;&emsp;&emsp;waitingDispatchNumber|待派送数量|integer||
|&emsp;&emsp;&emsp;&emsp;waitingDispatchRate|待派送任务比率|number||
|&emsp;&emsp;&emsp;&emsp;waitingPickupNumber|待取件数量|integer||
|&emsp;&emsp;&emsp;&emsp;waitingPickupRate|待取件任务比率|number||
|&emsp;&emsp;orderLineChart|近期订单总量|近期订单总量(折线图)|近期订单总量(折线图)|
|&emsp;&emsp;&emsp;&emsp;monthlyOrderList|月度数据|array|月度订单数量Res|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;dateTime|日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderNumber|订单数量|integer||
|&emsp;&emsp;&emsp;&emsp;orderAverageNumber|订单平均值|integer||
|&emsp;&emsp;&emsp;&emsp;orderMaxNumber|订单最高值|integer||
|&emsp;&emsp;&emsp;&emsp;orderMinNumber|订单最低值|integer||
|&emsp;&emsp;organOverview|机构概述|机构概述|机构概述|
|&emsp;&emsp;&emsp;&emsp;agencyNumber|营业部数量|integer||
|&emsp;&emsp;&emsp;&emsp;courierNumber|快递员人数|integer||
|&emsp;&emsp;&emsp;&emsp;driverNumber|司机人数|integer||
|&emsp;&emsp;&emsp;&emsp;organAddress|机构地址|string||
|&emsp;&emsp;&emsp;&emsp;organName|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;phone|电话|string||
|&emsp;&emsp;&emsp;&emsp;principal|负责人|string||
|&emsp;&emsp;&emsp;&emsp;sortingCenterNumber|分拣中心数量|integer||
|&emsp;&emsp;todayData|今日数据|今日数据|今日数据|
|&emsp;&emsp;&emsp;&emsp;orderAmount|订单金额|number||
|&emsp;&emsp;&emsp;&emsp;orderAmountChanges|订单金额变化数值|number||
|&emsp;&emsp;&emsp;&emsp;orderNumber|订单笔数|integer||
|&emsp;&emsp;&emsp;&emsp;orderNumberChanges|订单笔数变化数值|integer||
|&emsp;&emsp;&emsp;&emsp;taskInDeliveryNumber|派送中任务数量|integer||
|&emsp;&emsp;&emsp;&emsp;taskInDeliveryRate|派送中任务比率|number||
|&emsp;&emsp;&emsp;&emsp;taskInTransitNumber|运输中任务数量|integer||
|&emsp;&emsp;&emsp;&emsp;taskInTransitRate|运输中任务比率|number||
|&emsp;&emsp;&emsp;&emsp;transportTaskNumber|运输任务数量|integer||
|&emsp;&emsp;&emsp;&emsp;transportTaskNumberChanges|运输任务变化数值|integer||
|&emsp;&emsp;transportTaskList|运输任务 从后台数据导入|array|运输任务|
|&emsp;&emsp;&emsp;&emsp;endAgency|目的机构|string||
|&emsp;&emsp;&emsp;&emsp;id|运输任务id|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;startAgency|起始机构|string||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"backlog": {
			"timeoutTransportTaskNumber": 0,
			"timeoutTransportTaskRate": 0,
			"unassignedTransportTaskNumber": 0,
			"unassignedTransportTaskRate": 0,
			"waitingDispatchNumber": 0,
			"waitingDispatchRate": 0,
			"waitingPickupNumber": 0,
			"waitingPickupRate": 0
		},
		"orderLineChart": {
			"monthlyOrderList": [
				{
					"dateTime": "2022-06",
					"orderNumber": 0
				}
			],
			"orderAverageNumber": 0,
			"orderMaxNumber": 0,
			"orderMinNumber": 0
		},
		"organOverview": {
			"agencyNumber": 0,
			"courierNumber": 0,
			"driverNumber": 0,
			"organAddress": "",
			"organName": "",
			"phone": "",
			"principal": "",
			"sortingCenterNumber": 0
		},
		"todayData": {
			"orderAmount": 0,
			"orderAmountChanges": 0,
			"orderNumber": 0,
			"orderNumberChanges": 0,
			"taskInDeliveryNumber": 0,
			"taskInDeliveryRate": 0,
			"taskInTransitNumber": 0,
			"taskInTransitRate": 0,
			"transportTaskNumber": 0,
			"transportTaskNumberChanges": 0
		},
		"transportTaskList": [
			{
				"endAgency": "",
				"id": 0,
				"licensePlate": "",
				"startAgency": "",
				"status": 0
			}
		]
	},
	"msg": ""
}
```


## 新增数据


**接口地址**:`/manager/workspace`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "backlog": {
    "timeoutTransportTaskNumber": 0,
    "timeoutTransportTaskRate": 0,
    "unassignedTransportTaskNumber": 0,
    "unassignedTransportTaskRate": 0,
    "waitingDispatchNumber": 0,
    "waitingDispatchRate": 0,
    "waitingPickupNumber": 0,
    "waitingPickupRate": 0
  },
  "organOverview": {
    "agencyNumber": 0,
    "courierNumber": 0,
    "driverNumber": 0,
    "organAddress": "",
    "organName": "",
    "phone": "",
    "principal": "",
    "sortingCenterNumber": 0
  },
  "todayData": {
    "orderAmount": 0,
    "orderAmountChanges": 0,
    "orderNumber": 0,
    "orderNumberChanges": 0,
    "taskInDeliveryNumber": 0,
    "taskInDeliveryRate": 0,
    "taskInTransitNumber": 0,
    "taskInTransitRate": 0,
    "transportTaskNumber": 0,
    "transportTaskNumberChanges": 0
  },
  "transportTaskList": [
    {
      "endAgency": "",
      "id": 0,
      "licensePlate": "",
      "startAgency": "",
      "status": 0
    }
  ]
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|workbenchVO|workbenchVO|body|true|工作台数据Req|工作台数据Req|
|&emsp;&emsp;backlog|待办事项||true|待办事项|待办事项|
|&emsp;&emsp;&emsp;&emsp;timeoutTransportTaskNumber|超时运输任务数量||true|integer||
|&emsp;&emsp;&emsp;&emsp;timeoutTransportTaskRate|超时运输任务比率||true|number||
|&emsp;&emsp;&emsp;&emsp;unassignedTransportTaskNumber|未分配运输任务数量||true|integer||
|&emsp;&emsp;&emsp;&emsp;unassignedTransportTaskRate|未分配运输任务比率||true|number||
|&emsp;&emsp;&emsp;&emsp;waitingDispatchNumber|待派送数量||true|integer||
|&emsp;&emsp;&emsp;&emsp;waitingDispatchRate|待派送任务比率||true|number||
|&emsp;&emsp;&emsp;&emsp;waitingPickupNumber|待取件数量||true|integer||
|&emsp;&emsp;&emsp;&emsp;waitingPickupRate|待取件任务比率||true|number||
|&emsp;&emsp;organOverview|机构概述||true|机构概述|机构概述|
|&emsp;&emsp;&emsp;&emsp;agencyNumber|营业部数量||true|integer||
|&emsp;&emsp;&emsp;&emsp;courierNumber|快递员人数||true|integer||
|&emsp;&emsp;&emsp;&emsp;driverNumber|司机人数||true|integer||
|&emsp;&emsp;&emsp;&emsp;organAddress|机构地址||true|string||
|&emsp;&emsp;&emsp;&emsp;organName|机构名称||true|string||
|&emsp;&emsp;&emsp;&emsp;phone|电话||true|string||
|&emsp;&emsp;&emsp;&emsp;principal|负责人||true|string||
|&emsp;&emsp;&emsp;&emsp;sortingCenterNumber|分拣中心数量||true|integer||
|&emsp;&emsp;todayData|今日数据||true|今日数据|今日数据|
|&emsp;&emsp;&emsp;&emsp;orderAmount|订单金额||true|number||
|&emsp;&emsp;&emsp;&emsp;orderAmountChanges|订单金额变化数值||true|number||
|&emsp;&emsp;&emsp;&emsp;orderNumber|订单笔数||true|integer||
|&emsp;&emsp;&emsp;&emsp;orderNumberChanges|订单笔数变化数值||true|integer||
|&emsp;&emsp;&emsp;&emsp;taskInDeliveryNumber|派送中任务数量||true|integer||
|&emsp;&emsp;&emsp;&emsp;taskInDeliveryRate|派送中任务比率||true|number||
|&emsp;&emsp;&emsp;&emsp;taskInTransitNumber|运输中任务数量||true|integer||
|&emsp;&emsp;&emsp;&emsp;taskInTransitRate|运输中任务比率||true|number||
|&emsp;&emsp;&emsp;&emsp;transportTaskNumber|运输任务数量||true|integer||
|&emsp;&emsp;&emsp;&emsp;transportTaskNumberChanges|运输任务变化数值||true|integer||
|&emsp;&emsp;transportTaskList|运输任务 从后台数据导入||true|array|运输任务|
|&emsp;&emsp;&emsp;&emsp;endAgency|目的机构||true|string||
|&emsp;&emsp;&emsp;&emsp;id|运输任务id||true|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码||true|string||
|&emsp;&emsp;&emsp;&emsp;startAgency|起始机构||true|string||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消||true|integer||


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


## 删除所有


**接口地址**:`/manager/workspace/deleteAll`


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


## 新增订单总量数据


**接口地址**:`/manager/workspace/saveOrderNumber`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
[
  {
    "month": 6,
    "orderNumber": 0
  }
]
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|monthlyOrderList|monthlyOrderList|body|true|array|月度订单数量Req|
|&emsp;&emsp;month|月份||true|integer(int32)||
|&emsp;&emsp;orderNumber|订单数量||true|integer(int32)||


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


# 工作排班相关接口


## 分页查询排班


**接口地址**:`/manager/work-schedulings`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|agencyId|网点|query|false|integer(int64)||
|employeeNumber|员工账号|query|false|string||
|month|月份,该值为空默认当前月份yy-mm|query|false|string||
|name|员工名称|query|false|string||
|page|页数|query|false|integer(int32)||
|pageSize|每页条数|query|false|integer(int32)||
|userType|用户类型：1：员工，2：快递员，3:司机|query|false|string(byte)||
|workPatternId|工作模式ID 默认 0 ：无工作模式|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«排班分页查询»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«排班分页查询»|分页数据消息体«排班分页查询»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|排班分页查询|
|&emsp;&emsp;&emsp;&emsp;agencyId|网点|integer||
|&emsp;&emsp;&emsp;&emsp;agencyName|网点名称|string||
|&emsp;&emsp;&emsp;&emsp;employeeNumber|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;id|工作排班信息id|integer||
|&emsp;&emsp;&emsp;&emsp;name|姓名|string||
|&emsp;&emsp;&emsp;&emsp;phone|手机号|string||
|&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;userType|用户类型：1：员工，2：快递员，3:司机|string||
|&emsp;&emsp;&emsp;&emsp;workEndMinute1|结束下班时间1|integer||
|&emsp;&emsp;&emsp;&emsp;workPatternId||integer||
|&emsp;&emsp;&emsp;&emsp;workPatternName|工作模式名称|string||
|&emsp;&emsp;&emsp;&emsp;workSchedules|工作计划|array|boolean|
|&emsp;&emsp;&emsp;&emsp;workStartMinute1|开始上班时间1|integer||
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
				"agencyId": 0,
				"agencyName": "",
				"employeeNumber": "",
				"id": 0,
				"name": "",
				"phone": "",
				"userId": 0,
				"userType": "",
				"workEndMinute1": 0,
				"workPatternId": 0,
				"workPatternName": "",
				"workSchedules": [],
				"workStartMinute1": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 批量关联排班


**接口地址**:`/manager/work-schedulings`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "userIdList": [],
  "userType": "",
  "workPatternId": 0,
  "workPatternType": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|workSchedulingAddVO|workSchedulingAddVO|body|true|WorkSchedulingAddVO|WorkSchedulingAddVO|
|&emsp;&emsp;userIdList|用户ID列表||false|array|integer|
|&emsp;&emsp;userType|||false|string(byte)||
|&emsp;&emsp;workPatternId|工作模式id||false|integer(int64)||
|&emsp;&emsp;workPatternType|工作模式类型，1:礼拜制，2：连续制||false|string(byte)||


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


## 人工调整


**接口地址**:`/manager/work-schedulings`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "userIdList": [],
  "userType": "",
  "workPatternId": 0,
  "workPatternType": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|workSchedulingVO|workSchedulingVO|body|true|WorkSchedulingVO|WorkSchedulingVO|
|&emsp;&emsp;userIdList|排班id列表||false|array|integer|
|&emsp;&emsp;userType|||false|string(byte)||
|&emsp;&emsp;workPatternId|工作模式id||false|integer(int64)||
|&emsp;&emsp;workPatternType|工作模式类型，1:礼拜制，2：连续制||false|string(byte)||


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


## 下载排班模板


**接口地址**:`/manager/work-schedulings/downExcelTemplate`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|ResponseEntity|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|body||object||
|statusCode|可用值:ACCEPTED,ALREADY_REPORTED,BAD_GATEWAY,BAD_REQUEST,BANDWIDTH_LIMIT_EXCEEDED,CHECKPOINT,CONFLICT,CONTINUE,CREATED,DESTINATION_LOCKED,EXPECTATION_FAILED,FAILED_DEPENDENCY,FORBIDDEN,FOUND,GATEWAY_TIMEOUT,GONE,HTTP_VERSION_NOT_SUPPORTED,IM_USED,INSUFFICIENT_SPACE_ON_RESOURCE,INSUFFICIENT_STORAGE,INTERNAL_SERVER_ERROR,I_AM_A_TEAPOT,LENGTH_REQUIRED,LOCKED,LOOP_DETECTED,METHOD_FAILURE,METHOD_NOT_ALLOWED,MOVED_PERMANENTLY,MOVED_TEMPORARILY,MULTIPLE_CHOICES,MULTI_STATUS,NETWORK_AUTHENTICATION_REQUIRED,NON_AUTHORITATIVE_INFORMATION,NOT_ACCEPTABLE,NOT_EXTENDED,NOT_FOUND,NOT_IMPLEMENTED,NOT_MODIFIED,NO_CONTENT,OK,PARTIAL_CONTENT,PAYLOAD_TOO_LARGE,PAYMENT_REQUIRED,PERMANENT_REDIRECT,PRECONDITION_FAILED,PRECONDITION_REQUIRED,PROCESSING,PROXY_AUTHENTICATION_REQUIRED,REQUESTED_RANGE_NOT_SATISFIABLE,REQUEST_ENTITY_TOO_LARGE,REQUEST_HEADER_FIELDS_TOO_LARGE,REQUEST_TIMEOUT,REQUEST_URI_TOO_LONG,RESET_CONTENT,SEE_OTHER,SERVICE_UNAVAILABLE,SWITCHING_PROTOCOLS,TEMPORARY_REDIRECT,TOO_EARLY,TOO_MANY_REQUESTS,UNAUTHORIZED,UNAVAILABLE_FOR_LEGAL_REASONS,UNPROCESSABLE_ENTITY,UNSUPPORTED_MEDIA_TYPE,UPGRADE_REQUIRED,URI_TOO_LONG,USE_PROXY,VARIANT_ALSO_NEGOTIATES|string||
|statusCodeValue||integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"body": {},
	"statusCode": "",
	"statusCodeValue": 0
}
```


## 导入排班


**接口地址**:`/manager/work-schedulings/uploadExcel`


**请求方式**:`POST`


**请求数据类型**:`multipart/form-data`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|file|file|body|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|object||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {},
	"msg": ""
}
```


## 删除


**接口地址**:`/manager/work-schedulings/{id}/{operator}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|排班id|path|true|integer(int64)||
|operator|操作人|path|true|integer(int64)||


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


# 工作模式相关接口


## 新增工作模式


**接口地址**:`/manager/work-patterns`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "friday": "",
  "monday": "",
  "name": "",
  "operator": 0,
  "restDayNum": 0,
  "saturday": "",
  "sunday": "",
  "thursday": "",
  "tuesday": "",
  "userType": "",
  "wednesday": "",
  "workDayNum": 0,
  "workEndMinute1": 0,
  "workPatternType": "",
  "workStartMinute1": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|workPatternAddDTO|workPatternAddDTO|body|true|工作模式新增接口|工作模式新增接口|
|&emsp;&emsp;friday|星期五，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;monday|星期一，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;name|名称||false|string||
|&emsp;&emsp;operator|操作人||false|integer(int64)||
|&emsp;&emsp;restDayNum|休息天数||false|integer(int32)||
|&emsp;&emsp;saturday|星期六，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;sunday|星日，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;thursday|星期四，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;tuesday|星期二，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;userType|用户类型,1:员工，2:快递员，3:司机||false|string(byte)||
|&emsp;&emsp;wednesday|星期三，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;workDayNum|连续工作天数||false|integer(int32)||
|&emsp;&emsp;workEndMinute1|工作结束时间1，分钟数||false|integer(int32)||
|&emsp;&emsp;workPatternType|工作模式：1：礼拜制，2：连续制||false|string(byte)||
|&emsp;&emsp;workStartMinute1|工作开始时间1，分钟数||false|integer(int32)||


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


## 修改工作模式


**接口地址**:`/manager/work-patterns`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "friday": "",
  "id": 0,
  "monday": "",
  "name": "",
  "operator": 0,
  "restDayNum": 0,
  "saturday": "",
  "sunday": "",
  "thursday": "",
  "tuesday": "",
  "wednesday": "",
  "workDayNum": 0,
  "workEndMinute1": 0,
  "workStartMinute1": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|workPatternUpdateDTO|workPatternUpdateDTO|body|true|工作模式修改|工作模式修改|
|&emsp;&emsp;friday|星期五，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;id|工作模式id||false|integer(int64)||
|&emsp;&emsp;monday|星期一，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;name|名称||false|string||
|&emsp;&emsp;operator|操作人||false|integer(int64)||
|&emsp;&emsp;restDayNum|休息天数||false|integer(int32)||
|&emsp;&emsp;saturday|星期六，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;sunday|星日，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;thursday|星期四，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;tuesday|星期二，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;wednesday|星期三，0:不填充，1:工作，2:休息||false|string(byte)||
|&emsp;&emsp;workDayNum|连续工作天数||false|integer(int32)||
|&emsp;&emsp;workEndMinute1|工作结束时间1，分钟数||false|integer(int32)||
|&emsp;&emsp;workStartMinute1|工作开始时间1，分钟数||false|integer(int32)||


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


## 工作模式列表查询


**接口地址**:`/manager/work-patterns/all`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Map«byte,List«工作模式»»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|工作模式|工作模式|
|&emsp;&emsp;creater||integer(int64)||
|&emsp;&emsp;friday||string(byte)||
|&emsp;&emsp;id|工作模式id|integer(int64)||
|&emsp;&emsp;isDelete||boolean||
|&emsp;&emsp;monday||string(byte)||
|&emsp;&emsp;name|工作模式名称|string||
|&emsp;&emsp;restDayNum||integer(int32)||
|&emsp;&emsp;saturday||string(byte)||
|&emsp;&emsp;status||string(byte)||
|&emsp;&emsp;sunday||string(byte)||
|&emsp;&emsp;thursday||string(byte)||
|&emsp;&emsp;tuesday||string(byte)||
|&emsp;&emsp;updater||integer(int64)||
|&emsp;&emsp;userType||string(byte)||
|&emsp;&emsp;wednesday||string(byte)||
|&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;workDayNum||integer(int32)||
|&emsp;&emsp;workEndMinute1||integer(int32)||
|&emsp;&emsp;workPatternType|工作模式类型描述|string(byte)||
|&emsp;&emsp;workPatternTypeDesc|工作模式类型描述|string||
|&emsp;&emsp;workStartMinute1||integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"additionalProperties1": {
			"creater": 0,
			"friday": "",
			"id": 0,
			"isDelete": true,
			"monday": "",
			"name": "",
			"restDayNum": 0,
			"saturday": "",
			"status": "",
			"sunday": "",
			"thursday": "",
			"tuesday": "",
			"updater": 0,
			"userType": "",
			"wednesday": "",
			"workDate": "",
			"workDayNum": 0,
			"workEndMinute1": 0,
			"workPatternType": "",
			"workPatternTypeDesc": "",
			"workStartMinute1": 0
		}
	},
	"msg": ""
}
```


## 工作模式分页查询


**接口地址**:`/manager/work-patterns/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页数|query|false|integer(int32)||
|pageSize|每页条数|query|false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«工作模式»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«工作模式»|分页数据消息体«工作模式»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|工作模式|
|&emsp;&emsp;&emsp;&emsp;creater||integer||
|&emsp;&emsp;&emsp;&emsp;friday||string||
|&emsp;&emsp;&emsp;&emsp;id|工作模式id|integer||
|&emsp;&emsp;&emsp;&emsp;isDelete||boolean||
|&emsp;&emsp;&emsp;&emsp;monday||string||
|&emsp;&emsp;&emsp;&emsp;name|工作模式名称|string||
|&emsp;&emsp;&emsp;&emsp;restDayNum||integer||
|&emsp;&emsp;&emsp;&emsp;saturday||string||
|&emsp;&emsp;&emsp;&emsp;status||string||
|&emsp;&emsp;&emsp;&emsp;sunday||string||
|&emsp;&emsp;&emsp;&emsp;thursday||string||
|&emsp;&emsp;&emsp;&emsp;tuesday||string||
|&emsp;&emsp;&emsp;&emsp;updater||integer||
|&emsp;&emsp;&emsp;&emsp;userType||string||
|&emsp;&emsp;&emsp;&emsp;wednesday||string||
|&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;workDayNum||integer||
|&emsp;&emsp;&emsp;&emsp;workEndMinute1||integer||
|&emsp;&emsp;&emsp;&emsp;workPatternType|工作模式类型描述|string||
|&emsp;&emsp;&emsp;&emsp;workPatternTypeDesc|工作模式类型描述|string||
|&emsp;&emsp;&emsp;&emsp;workStartMinute1||integer||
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
				"creater": 0,
				"friday": "",
				"id": 0,
				"isDelete": true,
				"monday": "",
				"name": "",
				"restDayNum": 0,
				"saturday": "",
				"status": "",
				"sunday": "",
				"thursday": "",
				"tuesday": "",
				"updater": 0,
				"userType": "",
				"wednesday": "",
				"workDate": "",
				"workDayNum": 0,
				"workEndMinute1": 0,
				"workPatternType": "",
				"workPatternTypeDesc": "",
				"workStartMinute1": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 根据工作模式id获取工作模式详情


**接口地址**:`/manager/work-patterns/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|工作模式id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«工作模式»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|工作模式|工作模式|
|&emsp;&emsp;creater||integer(int64)||
|&emsp;&emsp;friday||string(byte)||
|&emsp;&emsp;id|工作模式id|integer(int64)||
|&emsp;&emsp;isDelete||boolean||
|&emsp;&emsp;monday||string(byte)||
|&emsp;&emsp;name|工作模式名称|string||
|&emsp;&emsp;restDayNum||integer(int32)||
|&emsp;&emsp;saturday||string(byte)||
|&emsp;&emsp;status||string(byte)||
|&emsp;&emsp;sunday||string(byte)||
|&emsp;&emsp;thursday||string(byte)||
|&emsp;&emsp;tuesday||string(byte)||
|&emsp;&emsp;updater||integer(int64)||
|&emsp;&emsp;userType||string(byte)||
|&emsp;&emsp;wednesday||string(byte)||
|&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;workDayNum||integer(int32)||
|&emsp;&emsp;workEndMinute1||integer(int32)||
|&emsp;&emsp;workPatternType|工作模式类型描述|string(byte)||
|&emsp;&emsp;workPatternTypeDesc|工作模式类型描述|string||
|&emsp;&emsp;workStartMinute1||integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"creater": 0,
		"friday": "",
		"id": 0,
		"isDelete": true,
		"monday": "",
		"name": "",
		"restDayNum": 0,
		"saturday": "",
		"status": "",
		"sunday": "",
		"thursday": "",
		"tuesday": "",
		"updater": 0,
		"userType": "",
		"wednesday": "",
		"workDate": "",
		"workDayNum": 0,
		"workEndMinute1": 0,
		"workPatternType": "",
		"workPatternTypeDesc": "",
		"workStartMinute1": 0
	},
	"msg": ""
}
```


## 工作模式删除


**接口地址**:`/manager/work-patterns/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|工作模式id|path|true|integer(int64)||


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


# 成本配置


## 查询成本配置


**接口地址**:`/manager/cost-configuration-manager`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«成本配置»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|成本配置|
|&emsp;&emsp;cost|成本，只支持输入数字，小数点后2位，不能为空\n默认值：干线0.8元、支线1.2元、接驳1.5|number(double)||
|&emsp;&emsp;transportLineType|线路类型，    TRUNK_LINE(1, "干线", "一级转运中心到一级转运中心"),\n    BRANCH_LINE(2, "支线", "一级转运中心与二级转运中心之间线路"),\n    CONNECT_LINE(3, "接驳路线", "二级转运中心到网点"),|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"cost": 0,
			"transportLineType": 0
		}
	],
	"msg": ""
}
```


## 保存成本配置


**接口地址**:`/manager/cost-configuration-manager`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
[
  {
    "cost": 0,
    "transportLineType": 0
  }
]
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|array|成本配置|
|&emsp;&emsp;cost|成本，只支持输入数字，小数点后2位，不能为空\n默认值：干线0.8元、支线1.2元、接驳1.5||true|number(double)||
|&emsp;&emsp;transportLineType|线路类型，    TRUNK_LINE(1, "干线", "一级转运中心到一级转运中心"),\n    BRANCH_LINE(2, "支线", "一级转运中心与二级转运中心之间线路"),\n    CONNECT_LINE(3, "接驳路线", "二级转运中心到网点"),||true|integer(int32)||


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


# 文件上传相关接口


## 图片上传


**接口地址**:`/manager/files/imageUpload`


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


**接口地址**:`/manager/files/upload`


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


# 派件、取件任务


## 获取取派件分页数据


**接口地址**:`/manager/pickup-dispatch-task-manager/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "agencyId": 0,
  "assignedStatus": "",
  "id": 0,
  "isDeleted": "",
  "maxActualEndTime": "2022-09-15 00:00:00",
  "maxEstimatedEndTime": "2022-09-15 00:00:00",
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
|vo|vo|body|true|TaskPickupDispatchQueryVO|TaskPickupDispatchQueryVO|
|&emsp;&emsp;agencyId|营业部id||false|integer(int64)||
|&emsp;&emsp;assignedStatus|任务分配状态(2已分配，3待人工分配),可用值:DISTRIBUTED,MANUAL_DISTRIBUTED||false|string||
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
|&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务,可用值:DISPATCH,PICKUP||true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«取派件任务列表数据»»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«取派件任务列表数据»|分页数据消息体«取派件任务列表数据»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|取派件任务列表数据|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agencyId|所在营业部id|integer||
|&emsp;&emsp;&emsp;&emsp;agencyName|所在营业部名称|string||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配),可用值:DISTRIBUTED,MANUAL_DISTRIBUTED|string||
|&emsp;&emsp;&emsp;&emsp;cancelReason|取消原因|string||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courierId|快递员id|integer||
|&emsp;&emsp;&emsp;&emsp;courierName|快递员姓名|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|取派件任务id|string||
|&emsp;&emsp;&emsp;&emsp;orderId|订单id|integer||
|&emsp;&emsp;&emsp;&emsp;signRecipient|签收人,1本人，2代收,可用值:OTHER,OWN|string||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收),可用值:NOT_SIGNED,RECEIVED,REJECTION|string||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消,可用值:CANCELLED,COMPLETED,NEW|string||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务,可用值:DISPATCH,PICKUP|string||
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
				"agencyId": 0,
				"agencyName": "",
				"assignedStatus": "",
				"cancelReason": "",
				"cancelTime": "",
				"courierId": 0,
				"courierName": "",
				"estimatedEndTime": "",
				"estimatedStartTime": "",
				"id": "",
				"orderId": 0,
				"signRecipient": "",
				"signStatus": "",
				"status": "",
				"taskType": ""
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 分配快递员


**接口地址**:`/manager/pickup-dispatch-task-manager/{courierId}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
[]
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|courierId|快递员id|path|true|integer(int64)||
|ids|ids|body|true|array|string|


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


# 线路管理


## 添加线路


**接口地址**:`/manager/transportLine`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "cost": 0,
  "created": 0,
  "distance": 0,
  "endOrganId": 0,
  "endOrganName": "",
  "extra": "",
  "id": 0,
  "name": "",
  "number": "",
  "startOrganId": 0,
  "startOrganName": "",
  "time": 0,
  "type": 0,
  "updated": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|线路信息|线路信息|
|&emsp;&emsp;cost|成本||false|number(double)||
|&emsp;&emsp;created|创建时间||false|integer(int64)||
|&emsp;&emsp;distance|距离，单位：千米||false|number(double)||
|&emsp;&emsp;endOrganId|终点机构id||false|integer(int64)||
|&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储||false|string||
|&emsp;&emsp;id|ID||true|integer(int64)||
|&emsp;&emsp;name|路线名称||false|string||
|&emsp;&emsp;number|编号||false|string||
|&emsp;&emsp;startOrganId|起点机构id||false|integer(int64)||
|&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;time|时间，单位：分钟||false|integer(int64)||
|&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线||true|integer(int32)||
|&emsp;&emsp;updated|修改时间||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«线路信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|线路信息|线路信息|
|&emsp;&emsp;cost|成本|number(double)||
|&emsp;&emsp;created|创建时间|integer(int64)||
|&emsp;&emsp;distance|距离，单位：千米|number(double)||
|&emsp;&emsp;endOrganId|终点机构id|integer(int64)||
|&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|ID|integer(int64)||
|&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;number|编号|string||
|&emsp;&emsp;startOrganId|起点机构id|integer(int64)||
|&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;time|时间，单位：分钟|integer(int64)||
|&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer(int32)||
|&emsp;&emsp;updated|修改时间|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"cost": 0,
		"created": 0,
		"distance": 0,
		"endOrganId": 0,
		"endOrganName": "",
		"extra": "",
		"id": 0,
		"name": "",
		"number": "",
		"startOrganId": 0,
		"startOrganName": "",
		"time": 0,
		"type": 0,
		"updated": 0
	},
	"msg": ""
}
```


## 获取线路分页数据


**接口地址**:`/manager/transportLine/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "endOrganId": 0,
  "name": "",
  "number": "",
  "page": 0,
  "pageSize": 0,
  "startOrganId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportLineQueryVO|transportLineQueryVO|body|true|TransportLineQueryVO|TransportLineQueryVO|
|&emsp;&emsp;endOrganId|终点机构id||false|integer(int64)||
|&emsp;&emsp;name|路线名称||false|string||
|&emsp;&emsp;number|编号||false|string||
|&emsp;&emsp;page|页数||false|integer(int32)||
|&emsp;&emsp;pageSize|页数大小||false|integer(int32)||
|&emsp;&emsp;startOrganId|起点机构id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«线路信息»»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«线路信息»|分页数据消息体«线路信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|线路信息|
|&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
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
				"cost": 0,
				"created": 0,
				"distance": 0,
				"endOrganId": 0,
				"endOrganName": "",
				"extra": "",
				"id": 0,
				"name": "",
				"number": "",
				"startOrganId": 0,
				"startOrganName": "",
				"time": 0,
				"type": 0,
				"updated": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 获取线路详情


**接口地址**:`/manager/transportLine/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|线路id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«线路信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|线路信息|线路信息|
|&emsp;&emsp;cost|成本|number(double)||
|&emsp;&emsp;created|创建时间|integer(int64)||
|&emsp;&emsp;distance|距离，单位：千米|number(double)||
|&emsp;&emsp;endOrganId|终点机构id|integer(int64)||
|&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|ID|integer(int64)||
|&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;number|编号|string||
|&emsp;&emsp;startOrganId|起点机构id|integer(int64)||
|&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;time|时间，单位：分钟|integer(int64)||
|&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer(int32)||
|&emsp;&emsp;updated|修改时间|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"cost": 0,
		"created": 0,
		"distance": 0,
		"endOrganId": 0,
		"endOrganName": "",
		"extra": "",
		"id": 0,
		"name": "",
		"number": "",
		"startOrganId": 0,
		"startOrganName": "",
		"time": 0,
		"type": 0,
		"updated": 0
	},
	"msg": ""
}
```


## 更新线路


**接口地址**:`/manager/transportLine/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "cost": 0,
  "created": 0,
  "distance": 0,
  "endOrganId": 0,
  "endOrganName": "",
  "extra": "",
  "id": 0,
  "name": "",
  "number": "",
  "startOrganId": 0,
  "startOrganName": "",
  "time": 0,
  "type": 0,
  "updated": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|线路id|path|true|integer(int64)||
|vo|vo|body|true|线路信息|线路信息|
|&emsp;&emsp;cost|成本||false|number(double)||
|&emsp;&emsp;created|创建时间||false|integer(int64)||
|&emsp;&emsp;distance|距离，单位：千米||false|number(double)||
|&emsp;&emsp;endOrganId|终点机构id||false|integer(int64)||
|&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储||false|string||
|&emsp;&emsp;id|ID||true|integer(int64)||
|&emsp;&emsp;name|路线名称||false|string||
|&emsp;&emsp;number|编号||false|string||
|&emsp;&emsp;startOrganId|起点机构id||false|integer(int64)||
|&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;time|时间，单位：分钟||false|integer(int64)||
|&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线||true|integer(int32)||
|&emsp;&emsp;updated|修改时间||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«线路信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|线路信息|线路信息|
|&emsp;&emsp;cost|成本|number(double)||
|&emsp;&emsp;created|创建时间|integer(int64)||
|&emsp;&emsp;distance|距离，单位：千米|number(double)||
|&emsp;&emsp;endOrganId|终点机构id|integer(int64)||
|&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|ID|integer(int64)||
|&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;number|编号|string||
|&emsp;&emsp;startOrganId|起点机构id|integer(int64)||
|&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;time|时间，单位：分钟|integer(int64)||
|&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer(int32)||
|&emsp;&emsp;updated|修改时间|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"cost": 0,
		"created": 0,
		"distance": 0,
		"endOrganId": 0,
		"endOrganName": "",
		"extra": "",
		"id": 0,
		"name": "",
		"number": "",
		"startOrganId": 0,
		"startOrganName": "",
		"time": 0,
		"type": 0,
		"updated": 0
	},
	"msg": ""
}
```


## 删除线路


**接口地址**:`/manager/transportLine/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|线路id|path|true|integer(int64)||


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


# 网点管理


## 编辑机构


**接口地址**:`/manager/business-hall`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "address": "",
  "cityId": 0,
  "countyId": 0,
  "extra": "",
  "id": 0,
  "latitude": 0,
  "longitude": 0,
  "managerName": "",
  "name": "",
  "parent": {
    "id": 0,
    "name": "",
    "subAgencies": [
      {
        "id": 0,
        "name": "",
        "subAgencies": [
          {}
        ],
        "type": 0
      }
    ],
    "type": 0
  },
  "parentId": 0,
  "phone": "",
  "provinceId": 0,
  "status": true,
  "type": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|agencyVO|agencyVO|body|true|机构信息Req|机构信息Req|
|&emsp;&emsp;address|地址||true|string||
|&emsp;&emsp;cityId|市级行政机构ID||false|integer(int64)||
|&emsp;&emsp;countyId|县级行政机构ID||false|integer(int64)||
|&emsp;&emsp;extra|扩展字段，以json格式存储||false|string||
|&emsp;&emsp;id|机构id||true|integer(int64)||
|&emsp;&emsp;latitude|纬度||true|number(double)||
|&emsp;&emsp;longitude|经度||true|number(double)||
|&emsp;&emsp;managerName|负责人||true|string||
|&emsp;&emsp;name|名称||true|string||
|&emsp;&emsp;parent|父级机构||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;parentId|父节点id||true|integer(int64)||
|&emsp;&emsp;phone|电话||true|string||
|&emsp;&emsp;provinceId|省级行政机构ID||false|integer(int64)||
|&emsp;&emsp;status|是否可用||true|boolean||
|&emsp;&emsp;type|类型，1:一级转运，2：二级转运，3:网点||true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«机构信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|机构信息Res|机构信息Res|
|&emsp;&emsp;address|地址|string||
|&emsp;&emsp;city|所属城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;county|所属区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|机构id|integer(int64)||
|&emsp;&emsp;latitude|纬度|number(double)||
|&emsp;&emsp;longitude|经度|number(double)||
|&emsp;&emsp;managerName|负责人|string||
|&emsp;&emsp;name|名称|string||
|&emsp;&emsp;parent|父级机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;parentId|父节点id|integer(int64)||
|&emsp;&emsp;phone|电话|string||
|&emsp;&emsp;province|所属省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;status|是否可用|boolean||
|&emsp;&emsp;type|类型，1:一级转运，2：二级转运，3:网点|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"address": "",
		"city": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"county": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"extra": "",
		"id": 0,
		"latitude": 0,
		"longitude": 0,
		"managerName": "",
		"name": "",
		"parent": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"parentId": 0,
		"phone": "",
		"province": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"status": true,
		"type": 0
	},
	"msg": ""
}
```


## 根据机构查询快递员


**接口地址**:`/manager/business-hall/courier/findByAgencyId/{agencyId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|agencyId|机构ID|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«快递员信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|快递员信息|
|&emsp;&emsp;id|快递员id|integer(int64)||
|&emsp;&emsp;name|快递员姓名|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"id": 0,
			"name": ""
		}
	],
	"msg": ""
}
```


## 获取快递员分页数据


**接口地址**:`/manager/business-hall/courier/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页尺寸|query|true|integer(int32)||
|account|司机编号 账号|query|false|string||
|agentId|机构ID|query|false|integer(int64)||
|name|司机名称|query|false|string||
|phone|电话|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«用户信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«用户信息»|分页数据消息体«用户信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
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
				"account": "",
				"age": 0,
				"agency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"avatar": "",
				"createTime": "",
				"creator": {},
				"email": "",
				"mobile": "",
				"name": "",
				"password": "",
				"roleNames": [],
				"station": 0,
				"stationName": "",
				"status": 0,
				"userId": 0,
				"workDate": "",
				"workNumber": "",
				"workStatus": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 获取快递员详情


**接口地址**:`/manager/business-hall/courier/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|快递员id|path|true|string||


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
|&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;age|年龄|integer(int32)||
|&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;password|密码|string||
|&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer(int32)||
|&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer(int32)||
|&emsp;&emsp;userId|用户id|integer(int64)||
|&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"account": "",
		"age": 0,
		"agency": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"avatar": "",
		"createTime": "",
		"creator": {},
		"email": "",
		"mobile": "",
		"name": "",
		"password": "",
		"roleNames": [],
		"station": 0,
		"stationName": "",
		"status": 0,
		"userId": 0,
		"workDate": "",
		"workNumber": "",
		"workStatus": 0
	},
	"msg": ""
}
```


## 保存业务范围


**接口地址**:`/manager/business-hall/scope`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "bid": 0,
  "created": 0,
  "latitude": 0,
  "longitude": 0,
  "polygon": [
    {
      "latitude": 0,
      "longitude": 0
    }
  ],
  "type": 0,
  "updated": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|业务范围信息|业务范围信息|
|&emsp;&emsp;bid|业务id，可以是机构或快递员||true|integer(int64)||
|&emsp;&emsp;created|创建时间||false|integer(int64)||
|&emsp;&emsp;latitude|纬度||true|number(double)||
|&emsp;&emsp;longitude|经度||true|number(double)||
|&emsp;&emsp;polygon|多边形坐标点，至少3个坐标点，首尾坐标必须相同||true|array|Coordinate|
|&emsp;&emsp;&emsp;&emsp;latitude|||false|number||
|&emsp;&emsp;&emsp;&emsp;longitude|||false|number||
|&emsp;&emsp;type|类型，1-机构，2-快递员||true|integer(int32)||
|&emsp;&emsp;updated|更新时间||false|integer(int64)||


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


## 获取业务范围


**接口地址**:`/manager/business-hall/scope/{id}/{type}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||
|type|type|path|true|integer(int32)||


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
|&emsp;&emsp;latitude|纬度|number(double)||
|&emsp;&emsp;longitude|经度|number(double)||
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
		"latitude": 0,
		"longitude": 0,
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


## 删除作业范围


**接口地址**:`/manager/business-hall/scope/{id}/{type}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|integer(int64)||
|type|type|path|true|integer(int32)||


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


## 获取树状机构信息


**接口地址**:`/manager/business-hall/tree`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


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


## 获取员工分页数据


**接口地址**:`/manager/business-hall/user/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页尺寸|query|true|integer(int32)||
|account|司机编号 账号|query|false|string||
|agencyId|机构ID|query|false|integer(int64)||
|name|司机名称|query|false|string||
|phone|电话|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«用户信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«用户信息»|分页数据消息体«用户信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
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
				"account": "",
				"age": 0,
				"agency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"avatar": "",
				"createTime": "",
				"creator": {},
				"email": "",
				"mobile": "",
				"name": "",
				"password": "",
				"roleNames": [],
				"station": 0,
				"stationName": "",
				"status": 0,
				"userId": 0,
				"workDate": "",
				"workNumber": "",
				"workStatus": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 获取员工详情


**接口地址**:`/manager/business-hall/user/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|员工id|path|true|integer(int64)||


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
|&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;age|年龄|integer(int32)||
|&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;password|密码|string||
|&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer(int32)||
|&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer(int32)||
|&emsp;&emsp;userId|用户id|integer(int64)||
|&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"account": "",
		"age": 0,
		"agency": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"avatar": "",
		"createTime": "",
		"creator": {},
		"email": "",
		"mobile": "",
		"name": "",
		"password": "",
		"roleNames": [],
		"station": 0,
		"stationName": "",
		"status": 0,
		"userId": 0,
		"workDate": "",
		"workNumber": "",
		"workStatus": 0
	},
	"msg": ""
}
```


## 获取机构详情


**接口地址**:`/manager/business-hall/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|机构id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«机构信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|机构信息Res|机构信息Res|
|&emsp;&emsp;address|地址|string||
|&emsp;&emsp;city|所属城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;county|所属区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|机构id|integer(int64)||
|&emsp;&emsp;latitude|纬度|number(double)||
|&emsp;&emsp;longitude|经度|number(double)||
|&emsp;&emsp;managerName|负责人|string||
|&emsp;&emsp;name|名称|string||
|&emsp;&emsp;parent|父级机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;parentId|父节点id|integer(int64)||
|&emsp;&emsp;phone|电话|string||
|&emsp;&emsp;province|所属省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;status|是否可用|boolean||
|&emsp;&emsp;type|类型，1:一级转运，2：二级转运，3:网点|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"address": "",
		"city": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"county": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"extra": "",
		"id": 0,
		"latitude": 0,
		"longitude": 0,
		"managerName": "",
		"name": "",
		"parent": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"parentId": 0,
		"phone": "",
		"province": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"status": true,
		"type": 0
	},
	"msg": ""
}
```


# 行政机构


## 根据父id获取地址信息


**接口地址**:`/manager/areas/children`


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
|&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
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
			"mutiPoints": [],
			"name": ""
		}
	],
	"msg": ""
}
```


# 订单管理


## 获取订单分页数据


**接口地址**:`/manager/order-manager/order/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "createTime": "",
  "estimatedArrivalTime": "",
  "id": 0,
  "memberId": 0,
  "orderType": 0,
  "page": 0,
  "pageSize": 0,
  "paymentMethod": 0,
  "paymentStatus": 0,
  "pickupType": 0,
  "receiverAddress": "",
  "receiverCityId": 0,
  "receiverCountyId": 0,
  "receiverName": "",
  "receiverPhone": "",
  "receiverProvinceId": 0,
  "senderAddress": "",
  "senderCityId": 0,
  "senderCountyId": 0,
  "senderName": "",
  "senderPhone": "",
  "senderProvinceId": 0,
  "status": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|OrderQueryVO|OrderQueryVO|
|&emsp;&emsp;amount|金额||false|number||
|&emsp;&emsp;createTime|下单时间||false|string(date-time)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间||false|string(date-time)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;memberId|客户id||false|integer(int64)||
|&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单||false|integer(int32)||
|&emsp;&emsp;page|页码||false|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸||false|integer(int32)||
|&emsp;&emsp;paymentMethod|付款方式,1.预结2到付||false|integer(int32)||
|&emsp;&emsp;paymentStatus|付款状态,1.未付2已付||false|integer(int32)||
|&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件||false|integer(int32)||
|&emsp;&emsp;receiverAddress|收件人详细地址||false|string||
|&emsp;&emsp;receiverCityId|收件人城市id||false|integer(int64)||
|&emsp;&emsp;receiverCountyId|收件人区域id||false|integer(int64)||
|&emsp;&emsp;receiverName|收件人姓名||false|string||
|&emsp;&emsp;receiverPhone|收件人电话||false|string||
|&emsp;&emsp;receiverProvinceId|收件人省份id||false|integer(int64)||
|&emsp;&emsp;senderAddress|发件人详细地址||false|string||
|&emsp;&emsp;senderCityId|发件人城市id||false|integer(int64)||
|&emsp;&emsp;senderCountyId|发件人区域id||false|integer(int64)||
|&emsp;&emsp;senderName|发件人姓名||false|string||
|&emsp;&emsp;senderPhone|发件人电话||false|string||
|&emsp;&emsp;senderProvinceId|发件人省份id||false|integer(int64)||
|&emsp;&emsp;status|订单状态: 23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«订单信息»»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«订单信息»|分页数据消息体«订单信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|订单信息|
|&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created||string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;currentAgencyId|当前所在机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;currentAgencyName|当前机构|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgencyId|终点网点id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;nextAgencyId|下一个机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;nextAgencyName|下一个机构|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderId|订单ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgencyId|起始网点id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgencyName|开始机构|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;statusText|运单状态|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskTransports|运输信息|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualArrivalTime|实际到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualDepartureTime|实际发车时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|司机姓名，查询条件|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;drivers|司机列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgency|目的机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planArrivalTime|计划到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planDepartureTime|计划发车时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remainingTime|剩余时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgency|起始机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineId|线路Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|线路名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderCount|运单数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrders|运单列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportTrips|车次|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|完整的运输路线|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated||string||
|&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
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
				"amount": 0,
				"createTime": "",
				"distance": 0,
				"estimatedArrivalTime": "",
				"estimatedStartTime": "",
				"id": 0,
				"mark": "",
				"memberId": 0,
				"orderCargoDTOS": [
					{
						"cargoBarcode": "",
						"cargoValue": 0,
						"goodsType": {
							"defaultVolume": 0,
							"defaultWeight": 0,
							"id": 0,
							"name": "",
							"remark": "",
							"status": 0,
							"truckTypes": [
								{
									"allowableLoad": 0,
									"allowableVolume": 0,
									"goodsTypes": [
										{}
									],
									"id": 0,
									"measureHigh": 0,
									"measureLong": 0,
									"measureWidth": 0,
									"name": "",
									"num": 0
								}
							]
						},
						"id": 0,
						"name": "",
						"quantity": 0,
						"remark": "",
						"totalVolume": 0,
						"totalWeight": 0,
						"unit": "",
						"volume": 0,
						"weight": 0
					}
				],
				"orderType": 0,
				"page": 0,
				"pageSize": 0,
				"paymentMethod": 0,
				"paymentStatus": 0,
				"pickupType": 0,
				"receiverAddress": "",
				"receiverCity": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"receiverCounty": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"receiverName": "",
				"receiverPhone": "",
				"receiverProvince": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"senderAddress": "",
				"senderCity": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"senderCounty": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"senderName": "",
				"senderPhone": "",
				"senderProvince": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"status": 0,
				"taskDispatch": {
					"actualEndTime": "",
					"actualStartTime": "",
					"agency": {
						"id": 0,
						"name": "",
						"subAgencies": [
							{
								"id": 0,
								"name": "",
								"subAgencies": [
									{}
								],
								"type": 0
							}
						],
						"type": 0
					},
					"assignedStatus": 0,
					"cancelTime": "",
					"courier": {
						"account": "",
						"age": 0,
						"agency": {
							"id": 0,
							"name": "",
							"subAgencies": [
								{
									"id": 0,
									"name": "",
									"subAgencies": [
										{}
									],
									"type": 0
								}
							],
							"type": 0
						},
						"avatar": "",
						"createTime": "",
						"creator": {},
						"email": "",
						"mobile": "",
						"name": "",
						"password": "",
						"roleNames": [],
						"station": 0,
						"stationName": "",
						"status": 0,
						"userId": 0,
						"workDate": "",
						"workNumber": "",
						"workStatus": 0
					},
					"createTime": "",
					"estimatedEndTime": "",
					"estimatedStartTime": "",
					"id": "",
					"mark": "",
					"order": {},
					"page": 0,
					"pageSize": 0,
					"signStatus": 0,
					"status": 0,
					"taskType": 0
				},
				"taskPickup": {},
				"taskRejectionDispatch": {},
				"transportOrder": {
					"created": "",
					"currentAgencyId": 0,
					"currentAgencyName": "",
					"endAgencyId": 0,
					"endAgencyName": "",
					"id": "",
					"nextAgencyId": 0,
					"nextAgencyName": "",
					"order": {},
					"orderId": 0,
					"schedulingStatus": 0,
					"startAgencyId": 0,
					"startAgencyName": "",
					"status": 0,
					"statusText": "",
					"taskDispatch": {},
					"taskPickup": {},
					"taskRejectionDispatch": {},
					"taskTransports": [
						{
							"actualArrivalTime": "",
							"actualDepartureTime": "",
							"assignedStatus": 0,
							"cargoPickUpPicture": "",
							"cargoPicture": "",
							"createTime": "",
							"deliverLatitude": "",
							"deliverLongitude": "",
							"deliverPicture": "",
							"deliveryLatitude": "",
							"deliveryLongitude": "",
							"driverName": "",
							"drivers": [
								{
									"account": "",
									"age": 0,
									"agency": {
										"id": 0,
										"name": "",
										"subAgencies": [
											{
												"id": 0,
												"name": "",
												"subAgencies": [
													{}
												],
												"type": 0
											}
										],
										"type": 0
									},
									"avatar": "",
									"createTime": "",
									"creator": {},
									"email": "",
									"mobile": "",
									"name": "",
									"password": "",
									"roleNames": [],
									"station": 0,
									"stationName": "",
									"status": 0,
									"userId": 0,
									"workDate": "",
									"workNumber": "",
									"workStatus": 0
								}
							],
							"endAgency": {
								"id": 0,
								"name": "",
								"subAgencies": [
									{
										"id": 0,
										"name": "",
										"subAgencies": [
											{}
										],
										"type": 0
									}
								],
								"type": 0
							},
							"id": 0,
							"loadingStatus": 0,
							"planArrivalTime": "",
							"planDepartureTime": "",
							"remainingTime": "",
							"startAgency": {
								"id": 0,
								"name": "",
								"subAgencies": [
									{
										"id": 0,
										"name": "",
										"subAgencies": [
											{}
										],
										"type": 0
									}
								],
								"type": 0
							},
							"status": 0,
							"transportCertificate": "",
							"transportLineId": 0,
							"transportLineName": "",
							"transportOrderCount": 0,
							"transportOrders": [
								{}
							],
							"transportTrips": {
								"arriveTime": 0,
								"departureTime": 0,
								"estimatedTime": 0,
								"id": 0,
								"name": "",
								"period": 0,
								"periodName": "",
								"transportLine": {
									"cost": 0,
									"created": 0,
									"distance": 0,
									"endOrganId": 0,
									"endOrganName": "",
									"extra": "",
									"id": 0,
									"name": "",
									"number": "",
									"startOrganId": 0,
									"startOrganName": "",
									"time": 0,
									"type": 0,
									"updated": 0
								},
								"truckDrivers": [
									{
										"driver": {
											"account": "",
											"age": 0,
											"agency": {
												"id": 0,
												"name": "",
												"subAgencies": [
													{
														"id": 0,
														"name": "",
														"subAgencies": [
															{}
														],
														"type": 0
													}
												],
												"type": 0
											},
											"id": 0,
											"mobile": "",
											"name": "",
											"picture": "",
											"truck": {
												"allowableLoad": 0,
												"allowableVolume": 0,
												"brand": "",
												"deviceGpsId": "",
												"driverName": "",
												"driverNum": 0,
												"id": 0,
												"licensePlate": "",
												"loadingRatio": 0,
												"picture": "",
												"runStatus": 0,
												"status": 0,
												"transportLineName": "",
												"truckLicenseId": 0,
												"truckTypeId": 0,
												"truckTypeName": "",
												"workStatus": 0
											},
											"userId": 0,
											"workDate": "",
											"workStatus": 0
										},
										"truck": {
											"allowableLoad": 0,
											"allowableVolume": 0,
											"brand": "",
											"deviceGpsId": "",
											"driverName": "",
											"driverNum": 0,
											"id": 0,
											"licensePlate": "",
											"loadingRatio": 0,
											"picture": "",
											"runStatus": 0,
											"status": 0,
											"transportLineName": "",
											"truckLicenseId": 0,
											"truckTypeId": 0,
											"truckTypeName": "",
											"workStatus": 0
										}
									}
								]
							},
							"truck": {
								"allowableLoad": 0,
								"allowableVolume": 0,
								"brand": "",
								"deviceGpsId": "",
								"driverName": "",
								"driverNum": 0,
								"id": 0,
								"licensePlate": "",
								"loadingRatio": 0,
								"picture": "",
								"runStatus": 0,
								"status": 0,
								"transportLineName": "",
								"truckLicenseId": 0,
								"truckTypeId": 0,
								"truckTypeName": "",
								"workStatus": 0
							},
							"updated": ""
						}
					],
					"totalVolume": 0,
					"totalWeight": 0,
					"transportLine": "",
					"updated": ""
				},
				"transportOrderPointVOS": [
					{
						"created": "",
						"info": "例如：您的快件已到达【北京通州分拣中心】",
						"status": "例如：运输中"
					}
				],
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


## 获取订单详情


**接口地址**:`/manager/order-manager/order/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|订单id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«订单信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|订单信息|订单信息|
|&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;createTime|下单时间|string(date-time)||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计取件时间|string(date-time)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;memberId|客户id|integer(int64)||
|&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer(int32)||
|&emsp;&emsp;page|页码|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸|integer(int32)||
|&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer(int32)||
|&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer(int32)||
|&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer(int32)||
|&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer(int32)||
|&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;created||string||
|&emsp;&emsp;&emsp;&emsp;currentAgencyId|当前所在机构id|integer||
|&emsp;&emsp;&emsp;&emsp;currentAgencyName|当前机构|string||
|&emsp;&emsp;&emsp;&emsp;endAgencyId|终点网点id|integer||
|&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;nextAgencyId|下一个机构id|integer||
|&emsp;&emsp;&emsp;&emsp;nextAgencyName|下一个机构|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;orderId|订单ID|integer||
|&emsp;&emsp;&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyId|起始网点id|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyName|开始机构|string||
|&emsp;&emsp;&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)|integer||
|&emsp;&emsp;&emsp;&emsp;statusText|运单状态|string||
|&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskTransports|运输信息|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualArrivalTime|实际到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualDepartureTime|实际发车时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|司机姓名，查询条件|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;drivers|司机列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgency|目的机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planArrivalTime|计划到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planDepartureTime|计划发车时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remainingTime|剩余时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgency|起始机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineId|线路Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|线路名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderCount|运单数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrders|运单列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportTrips|车次|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;transportLine|完整的运输路线|string||
|&emsp;&emsp;&emsp;&emsp;updated||string||
|&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"amount": 0,
		"createTime": "",
		"distance": 0,
		"estimatedArrivalTime": "",
		"estimatedStartTime": "",
		"id": 0,
		"mark": "",
		"memberId": 0,
		"orderCargoDTOS": [
			{
				"cargoBarcode": "",
				"cargoValue": 0,
				"goodsType": {
					"defaultVolume": 0,
					"defaultWeight": 0,
					"id": 0,
					"name": "",
					"remark": "",
					"status": 0,
					"truckTypes": [
						{
							"allowableLoad": 0,
							"allowableVolume": 0,
							"goodsTypes": [
								{}
							],
							"id": 0,
							"measureHigh": 0,
							"measureLong": 0,
							"measureWidth": 0,
							"name": "",
							"num": 0
						}
					]
				},
				"id": 0,
				"name": "",
				"quantity": 0,
				"remark": "",
				"totalVolume": 0,
				"totalWeight": 0,
				"unit": "",
				"volume": 0,
				"weight": 0
			}
		],
		"orderType": 0,
		"page": 0,
		"pageSize": 0,
		"paymentMethod": 0,
		"paymentStatus": 0,
		"pickupType": 0,
		"receiverAddress": "",
		"receiverCity": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"receiverCounty": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"receiverName": "",
		"receiverPhone": "",
		"receiverProvince": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"senderAddress": "",
		"senderCity": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"senderCounty": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"senderName": "",
		"senderPhone": "",
		"senderProvince": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"status": 0,
		"taskDispatch": {
			"actualEndTime": "",
			"actualStartTime": "",
			"agency": {
				"id": 0,
				"name": "",
				"subAgencies": [
					{
						"id": 0,
						"name": "",
						"subAgencies": [
							{}
						],
						"type": 0
					}
				],
				"type": 0
			},
			"assignedStatus": 0,
			"cancelTime": "",
			"courier": {
				"account": "",
				"age": 0,
				"agency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"avatar": "",
				"createTime": "",
				"creator": {},
				"email": "",
				"mobile": "",
				"name": "",
				"password": "",
				"roleNames": [],
				"station": 0,
				"stationName": "",
				"status": 0,
				"userId": 0,
				"workDate": "",
				"workNumber": "",
				"workStatus": 0
			},
			"createTime": "",
			"estimatedEndTime": "",
			"estimatedStartTime": "",
			"id": "",
			"mark": "",
			"order": {},
			"page": 0,
			"pageSize": 0,
			"signStatus": 0,
			"status": 0,
			"taskType": 0
		},
		"taskPickup": {},
		"taskRejectionDispatch": {},
		"transportOrder": {
			"created": "",
			"currentAgencyId": 0,
			"currentAgencyName": "",
			"endAgencyId": 0,
			"endAgencyName": "",
			"id": "",
			"nextAgencyId": 0,
			"nextAgencyName": "",
			"order": {},
			"orderId": 0,
			"schedulingStatus": 0,
			"startAgencyId": 0,
			"startAgencyName": "",
			"status": 0,
			"statusText": "",
			"taskDispatch": {},
			"taskPickup": {},
			"taskRejectionDispatch": {},
			"taskTransports": [
				{
					"actualArrivalTime": "",
					"actualDepartureTime": "",
					"assignedStatus": 0,
					"cargoPickUpPicture": "",
					"cargoPicture": "",
					"createTime": "",
					"deliverLatitude": "",
					"deliverLongitude": "",
					"deliverPicture": "",
					"deliveryLatitude": "",
					"deliveryLongitude": "",
					"driverName": "",
					"drivers": [
						{
							"account": "",
							"age": 0,
							"agency": {
								"id": 0,
								"name": "",
								"subAgencies": [
									{
										"id": 0,
										"name": "",
										"subAgencies": [
											{}
										],
										"type": 0
									}
								],
								"type": 0
							},
							"avatar": "",
							"createTime": "",
							"creator": {},
							"email": "",
							"mobile": "",
							"name": "",
							"password": "",
							"roleNames": [],
							"station": 0,
							"stationName": "",
							"status": 0,
							"userId": 0,
							"workDate": "",
							"workNumber": "",
							"workStatus": 0
						}
					],
					"endAgency": {
						"id": 0,
						"name": "",
						"subAgencies": [
							{
								"id": 0,
								"name": "",
								"subAgencies": [
									{}
								],
								"type": 0
							}
						],
						"type": 0
					},
					"id": 0,
					"loadingStatus": 0,
					"planArrivalTime": "",
					"planDepartureTime": "",
					"remainingTime": "",
					"startAgency": {
						"id": 0,
						"name": "",
						"subAgencies": [
							{
								"id": 0,
								"name": "",
								"subAgencies": [
									{}
								],
								"type": 0
							}
						],
						"type": 0
					},
					"status": 0,
					"transportCertificate": "",
					"transportLineId": 0,
					"transportLineName": "",
					"transportOrderCount": 0,
					"transportOrders": [
						{}
					],
					"transportTrips": {
						"arriveTime": 0,
						"departureTime": 0,
						"estimatedTime": 0,
						"id": 0,
						"name": "",
						"period": 0,
						"periodName": "",
						"transportLine": {
							"cost": 0,
							"created": 0,
							"distance": 0,
							"endOrganId": 0,
							"endOrganName": "",
							"extra": "",
							"id": 0,
							"name": "",
							"number": "",
							"startOrganId": 0,
							"startOrganName": "",
							"time": 0,
							"type": 0,
							"updated": 0
						},
						"truckDrivers": [
							{
								"driver": {
									"account": "",
									"age": 0,
									"agency": {
										"id": 0,
										"name": "",
										"subAgencies": [
											{
												"id": 0,
												"name": "",
												"subAgencies": [
													{}
												],
												"type": 0
											}
										],
										"type": 0
									},
									"id": 0,
									"mobile": "",
									"name": "",
									"picture": "",
									"truck": {
										"allowableLoad": 0,
										"allowableVolume": 0,
										"brand": "",
										"deviceGpsId": "",
										"driverName": "",
										"driverNum": 0,
										"id": 0,
										"licensePlate": "",
										"loadingRatio": 0,
										"picture": "",
										"runStatus": 0,
										"status": 0,
										"transportLineName": "",
										"truckLicenseId": 0,
										"truckTypeId": 0,
										"truckTypeName": "",
										"workStatus": 0
									},
									"userId": 0,
									"workDate": "",
									"workStatus": 0
								},
								"truck": {
									"allowableLoad": 0,
									"allowableVolume": 0,
									"brand": "",
									"deviceGpsId": "",
									"driverName": "",
									"driverNum": 0,
									"id": 0,
									"licensePlate": "",
									"loadingRatio": 0,
									"picture": "",
									"runStatus": 0,
									"status": 0,
									"transportLineName": "",
									"truckLicenseId": 0,
									"truckTypeId": 0,
									"truckTypeName": "",
									"workStatus": 0
								}
							}
						]
					},
					"truck": {
						"allowableLoad": 0,
						"allowableVolume": 0,
						"brand": "",
						"deviceGpsId": "",
						"driverName": "",
						"driverNum": 0,
						"id": 0,
						"licensePlate": "",
						"loadingRatio": 0,
						"picture": "",
						"runStatus": 0,
						"status": 0,
						"transportLineName": "",
						"truckLicenseId": 0,
						"truckTypeId": 0,
						"truckTypeName": "",
						"workStatus": 0
					},
					"updated": ""
				}
			],
			"totalVolume": 0,
			"totalWeight": 0,
			"transportLine": "",
			"updated": ""
		},
		"transportOrderPointVOS": [
			{
				"created": "",
				"info": "例如：您的快件已到达【北京通州分拣中心】",
				"status": "例如：运输中"
			}
		],
		"updated": ""
	},
	"msg": ""
}
```


## 更新订单


**接口地址**:`/manager/order-manager/order/{id}`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "createTime": "",
  "distance": 0,
  "estimatedArrivalTime": "",
  "estimatedStartTime": "",
  "id": 0,
  "mark": "",
  "memberId": 0,
  "orderCargoDTOS": [
    {
      "cargoBarcode": "",
      "cargoValue": 0,
      "goodsType": {
        "defaultVolume": 0,
        "defaultWeight": 0,
        "id": 0,
        "name": "",
        "remark": "",
        "status": 0,
        "truckTypes": [
          {
            "allowableLoad": 0,
            "allowableVolume": 0,
            "goodsTypes": [
              {}
            ],
            "id": 0,
            "measureHigh": 0,
            "measureLong": 0,
            "measureWidth": 0,
            "name": "",
            "num": 0
          }
        ]
      },
      "id": 0,
      "name": "",
      "quantity": 0,
      "remark": "",
      "totalVolume": 0,
      "totalWeight": 0,
      "unit": "",
      "volume": 0,
      "weight": 0
    }
  ],
  "orderType": 0,
  "page": 0,
  "pageSize": 0,
  "paymentMethod": 0,
  "paymentStatus": 0,
  "pickupType": 0,
  "receiverAddress": "",
  "receiverCity": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "receiverCounty": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "receiverName": "",
  "receiverPhone": "",
  "receiverProvince": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "senderAddress": "",
  "senderCity": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "senderCounty": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "senderName": "",
  "senderPhone": "",
  "senderProvince": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "status": 0,
  "taskDispatch": {
    "actualEndTime": "",
    "actualStartTime": "",
    "agency": {
      "id": 0,
      "name": "",
      "subAgencies": [
        {
          "id": 0,
          "name": "",
          "subAgencies": [
            {}
          ],
          "type": 0
        }
      ],
      "type": 0
    },
    "assignedStatus": 0,
    "cancelTime": "",
    "courier": {
      "account": "",
      "age": 0,
      "agency": {
        "id": 0,
        "name": "",
        "subAgencies": [
          {
            "id": 0,
            "name": "",
            "subAgencies": [
              {}
            ],
            "type": 0
          }
        ],
        "type": 0
      },
      "avatar": "",
      "createTime": "",
      "creator": {},
      "email": "",
      "mobile": "",
      "name": "",
      "password": "",
      "roleNames": [],
      "station": 0,
      "stationName": "",
      "status": 0,
      "userId": 0,
      "workDate": "",
      "workNumber": "",
      "workStatus": 0
    },
    "createTime": "",
    "estimatedEndTime": "",
    "estimatedStartTime": "",
    "id": "",
    "mark": "",
    "order": {},
    "page": 0,
    "pageSize": 0,
    "signStatus": 0,
    "status": 0,
    "taskType": 0
  },
  "taskPickup": {
    "actualEndTime": "",
    "actualStartTime": "",
    "agency": {
      "id": 0,
      "name": "",
      "subAgencies": [
        {
          "id": 0,
          "name": "",
          "subAgencies": [
            {}
          ],
          "type": 0
        }
      ],
      "type": 0
    },
    "assignedStatus": 0,
    "cancelTime": "",
    "courier": {
      "account": "",
      "age": 0,
      "agency": {
        "id": 0,
        "name": "",
        "subAgencies": [
          {
            "id": 0,
            "name": "",
            "subAgencies": [
              {}
            ],
            "type": 0
          }
        ],
        "type": 0
      },
      "avatar": "",
      "createTime": "",
      "creator": {},
      "email": "",
      "mobile": "",
      "name": "",
      "password": "",
      "roleNames": [],
      "station": 0,
      "stationName": "",
      "status": 0,
      "userId": 0,
      "workDate": "",
      "workNumber": "",
      "workStatus": 0
    },
    "createTime": "",
    "estimatedEndTime": "",
    "estimatedStartTime": "",
    "id": "",
    "mark": "",
    "order": {},
    "page": 0,
    "pageSize": 0,
    "signStatus": 0,
    "status": 0,
    "taskType": 0
  },
  "taskRejectionDispatch": {
    "actualEndTime": "",
    "actualStartTime": "",
    "agency": {
      "id": 0,
      "name": "",
      "subAgencies": [
        {
          "id": 0,
          "name": "",
          "subAgencies": [
            {}
          ],
          "type": 0
        }
      ],
      "type": 0
    },
    "assignedStatus": 0,
    "cancelTime": "",
    "courier": {
      "account": "",
      "age": 0,
      "agency": {
        "id": 0,
        "name": "",
        "subAgencies": [
          {
            "id": 0,
            "name": "",
            "subAgencies": [
              {}
            ],
            "type": 0
          }
        ],
        "type": 0
      },
      "avatar": "",
      "createTime": "",
      "creator": {},
      "email": "",
      "mobile": "",
      "name": "",
      "password": "",
      "roleNames": [],
      "station": 0,
      "stationName": "",
      "status": 0,
      "userId": 0,
      "workDate": "",
      "workNumber": "",
      "workStatus": 0
    },
    "createTime": "",
    "estimatedEndTime": "",
    "estimatedStartTime": "",
    "id": "",
    "mark": "",
    "order": {},
    "page": 0,
    "pageSize": 0,
    "signStatus": 0,
    "status": 0,
    "taskType": 0
  },
  "transportOrder": {
    "created": "",
    "currentAgencyId": 0,
    "currentAgencyName": "",
    "endAgencyId": 0,
    "endAgencyName": "",
    "id": "",
    "nextAgencyId": 0,
    "nextAgencyName": "",
    "order": {},
    "orderId": 0,
    "schedulingStatus": 0,
    "startAgencyId": 0,
    "startAgencyName": "",
    "status": 0,
    "statusText": "",
    "taskDispatch": {},
    "taskPickup": {},
    "taskRejectionDispatch": {},
    "taskTransports": [
      {
        "actualArrivalTime": "",
        "actualDepartureTime": "",
        "assignedStatus": 0,
        "cargoPickUpPicture": "",
        "cargoPicture": "",
        "createTime": "",
        "deliverLatitude": "",
        "deliverLongitude": "",
        "deliverPicture": "",
        "deliveryLatitude": "",
        "deliveryLongitude": "",
        "driverName": "",
        "drivers": [
          {
            "account": "",
            "age": 0,
            "agency": {
              "id": 0,
              "name": "",
              "subAgencies": [
                {
                  "id": 0,
                  "name": "",
                  "subAgencies": [
                    {}
                  ],
                  "type": 0
                }
              ],
              "type": 0
            },
            "avatar": "",
            "createTime": "",
            "creator": {},
            "email": "",
            "mobile": "",
            "name": "",
            "password": "",
            "roleNames": [],
            "station": 0,
            "stationName": "",
            "status": 0,
            "userId": 0,
            "workDate": "",
            "workNumber": "",
            "workStatus": 0
          }
        ],
        "endAgency": {
          "id": 0,
          "name": "",
          "subAgencies": [
            {
              "id": 0,
              "name": "",
              "subAgencies": [
                {}
              ],
              "type": 0
            }
          ],
          "type": 0
        },
        "id": 0,
        "loadingStatus": 0,
        "planArrivalTime": "",
        "planDepartureTime": "",
        "remainingTime": "",
        "startAgency": {
          "id": 0,
          "name": "",
          "subAgencies": [
            {
              "id": 0,
              "name": "",
              "subAgencies": [
                {}
              ],
              "type": 0
            }
          ],
          "type": 0
        },
        "status": 0,
        "transportCertificate": "",
        "transportLineId": 0,
        "transportLineName": "",
        "transportOrderCount": 0,
        "transportOrders": [
          {}
        ],
        "transportTrips": {
          "arriveTime": 0,
          "departureTime": 0,
          "estimatedTime": 0,
          "id": 0,
          "name": "",
          "period": 0,
          "periodName": "",
          "transportLine": {
            "cost": 0,
            "created": 0,
            "distance": 0,
            "endOrganId": 0,
            "endOrganName": "",
            "extra": "",
            "id": 0,
            "name": "",
            "number": "",
            "startOrganId": 0,
            "startOrganName": "",
            "time": 0,
            "type": 0,
            "updated": 0
          },
          "truckDrivers": [
            {
              "driver": {
                "account": "",
                "age": 0,
                "agency": {
                  "id": 0,
                  "name": "",
                  "subAgencies": [
                    {
                      "id": 0,
                      "name": "",
                      "subAgencies": [
                        {}
                      ],
                      "type": 0
                    }
                  ],
                  "type": 0
                },
                "id": 0,
                "mobile": "",
                "name": "",
                "picture": "",
                "truck": {
                  "allowableLoad": 0,
                  "allowableVolume": 0,
                  "brand": "",
                  "deviceGpsId": "",
                  "driverName": "",
                  "driverNum": 0,
                  "id": 0,
                  "licensePlate": "",
                  "loadingRatio": 0,
                  "picture": "",
                  "runStatus": 0,
                  "status": 0,
                  "transportLineName": "",
                  "truckLicenseId": 0,
                  "truckTypeId": 0,
                  "truckTypeName": "",
                  "workStatus": 0
                },
                "userId": 0,
                "workDate": "",
                "workStatus": 0
              },
              "truck": {
                "allowableLoad": 0,
                "allowableVolume": 0,
                "brand": "",
                "deviceGpsId": "",
                "driverName": "",
                "driverNum": 0,
                "id": 0,
                "licensePlate": "",
                "loadingRatio": 0,
                "picture": "",
                "runStatus": 0,
                "status": 0,
                "transportLineName": "",
                "truckLicenseId": 0,
                "truckTypeId": 0,
                "truckTypeName": "",
                "workStatus": 0
              }
            }
          ]
        },
        "truck": {
          "allowableLoad": 0,
          "allowableVolume": 0,
          "brand": "",
          "deviceGpsId": "",
          "driverName": "",
          "driverNum": 0,
          "id": 0,
          "licensePlate": "",
          "loadingRatio": 0,
          "picture": "",
          "runStatus": 0,
          "status": 0,
          "transportLineName": "",
          "truckLicenseId": 0,
          "truckTypeId": 0,
          "truckTypeName": "",
          "workStatus": 0
        },
        "updated": ""
      }
    ],
    "totalVolume": 0,
    "totalWeight": 0,
    "transportLine": "",
    "updated": ""
  },
  "transportOrderPointVOS": [
    {
      "created": "",
      "info": "例如：您的快件已到达【北京通州分拣中心】",
      "status": "例如：运输中"
    }
  ],
  "updated": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|订单id|path|true|integer(int64)||
|vo|vo|body|true|订单信息|订单信息|
|&emsp;&emsp;amount|金额||false|number||
|&emsp;&emsp;createTime|下单时间||false|string(date-time)||
|&emsp;&emsp;distance|距离，单位：米||false|number(double)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间||false|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计取件时间||false|string(date-time)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;memberId|客户id||false|integer(int64)||
|&emsp;&emsp;orderCargoDTOS|货品集合||false|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码||false|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值||false|number||
|&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息||false|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型||false|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表||false|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量||false|integer||
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物名称||false|string||
|&emsp;&emsp;&emsp;&emsp;quantity|货品数量||false|integer||
|&emsp;&emsp;&emsp;&emsp;remark|货品备注||false|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积||false|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量||false|number||
|&emsp;&emsp;&emsp;&emsp;unit|货物单位||false|string||
|&emsp;&emsp;&emsp;&emsp;volume|货品体积||false|number||
|&emsp;&emsp;&emsp;&emsp;weight|货品重量||false|number||
|&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单||false|integer(int32)||
|&emsp;&emsp;page|页码||false|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸||false|integer(int32)||
|&emsp;&emsp;paymentMethod|付款方式,1.预结2到付||false|integer(int32)||
|&emsp;&emsp;paymentStatus|付款状态,1.未付2已付||false|integer(int32)||
|&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件||false|integer(int32)||
|&emsp;&emsp;receiverAddress|收件人详细地址||false|string||
|&emsp;&emsp;receiverCity|收件人城市||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;receiverCounty|收件人区县||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;receiverName|收件人姓名||false|string||
|&emsp;&emsp;receiverPhone|收件人电话||false|string||
|&emsp;&emsp;receiverProvince|收件人省份||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;senderAddress|发件人详细地址||false|string||
|&emsp;&emsp;senderCity|发件人城市||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;senderCounty|发件人区县||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;senderName|发件人姓名||false|string||
|&emsp;&emsp;senderPhone|发件人电话||false|string||
|&emsp;&emsp;senderProvince|发件人省份||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消||false|integer(int32)||
|&emsp;&emsp;taskDispatch|派件信息||false|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)||false|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间||false|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息||false|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班||false|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;id|id||false|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息||false|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码||false|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸||false|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)||false|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消||false|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务||false|integer||
|&emsp;&emsp;taskPickup|取件信息||false|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)||false|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间||false|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息||false|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班||false|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;id|id||false|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息||false|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码||false|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸||false|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)||false|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消||false|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务||false|integer||
|&emsp;&emsp;taskRejectionDispatch|拒收派件信息||false|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)||false|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间||false|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息||false|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班||false|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;id|id||false|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息||false|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码||false|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸||false|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)||false|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消||false|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务||false|integer||
|&emsp;&emsp;transportOrder|运单信息||false|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;created|||false|string||
|&emsp;&emsp;&emsp;&emsp;currentAgencyId|当前所在机构id||false|integer||
|&emsp;&emsp;&emsp;&emsp;currentAgencyName|当前机构||false|string||
|&emsp;&emsp;&emsp;&emsp;endAgencyId|终点网点id||false|integer||
|&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构||false|string||
|&emsp;&emsp;&emsp;&emsp;id|id||false|string||
|&emsp;&emsp;&emsp;&emsp;nextAgencyId|下一个机构id||false|integer||
|&emsp;&emsp;&emsp;&emsp;nextAgencyName|下一个机构||false|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息||false|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;orderId|订单ID||false|integer||
|&emsp;&emsp;&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)||false|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyId|起始网点id||false|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyName|开始机构||false|string||
|&emsp;&emsp;&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)||false|integer||
|&emsp;&emsp;&emsp;&emsp;statusText|运单状态||false|string||
|&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息||false|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息||false|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息||false|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务||false|integer||
|&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息||false|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息||false|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息||false|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务||false|integer||
|&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息||false|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息||false|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息||false|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务||false|integer||
|&emsp;&emsp;&emsp;&emsp;taskTransports|运输信息||false|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualArrivalTime|实际到达时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualDepartureTime|实际发车时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPickUpPicture|提货凭证||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPicture|货物照片||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLatitude|交付纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLongitude|交付经度||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverPicture|交付货物照片||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLatitude|提货纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLongitude|提货经度||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|司机姓名，查询条件||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;drivers|司机列表||false|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息||false|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息||false|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgency|目的机构||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planArrivalTime|计划到达时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planDepartureTime|计划发车时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remainingTime|剩余时间||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgency|起始机构||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportCertificate|运回单凭证||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineId|线路Id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|线路名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderCount|运单数量||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrders|运单列表||false|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportTrips|车次||false|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;departureTime|发车时间||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车次名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;periodName|周期名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|所属线路||false|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID||true|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线||true|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机||false|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机||false|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息||false|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表||false|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆||false|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆||false|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆||false|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间||false|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积||false|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量||false|number||
|&emsp;&emsp;&emsp;&emsp;transportLine|完整的运输路线||false|string||
|&emsp;&emsp;&emsp;&emsp;updated|||false|string||
|&emsp;&emsp;transportOrderPointVOS|运单信息流||false|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;created|创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;info|详细信息||true|string||
|&emsp;&emsp;&emsp;&emsp;status|状态，||true|string||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«订单信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|订单信息|订单信息|
|&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;createTime|下单时间|string(date-time)||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计取件时间|string(date-time)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;memberId|客户id|integer(int64)||
|&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer(int32)||
|&emsp;&emsp;page|页码|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸|integer(int32)||
|&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer(int32)||
|&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer(int32)||
|&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer(int32)||
|&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer(int32)||
|&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;created||string||
|&emsp;&emsp;&emsp;&emsp;currentAgencyId|当前所在机构id|integer||
|&emsp;&emsp;&emsp;&emsp;currentAgencyName|当前机构|string||
|&emsp;&emsp;&emsp;&emsp;endAgencyId|终点网点id|integer||
|&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;nextAgencyId|下一个机构id|integer||
|&emsp;&emsp;&emsp;&emsp;nextAgencyName|下一个机构|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;orderId|订单ID|integer||
|&emsp;&emsp;&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyId|起始网点id|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyName|开始机构|string||
|&emsp;&emsp;&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)|integer||
|&emsp;&emsp;&emsp;&emsp;statusText|运单状态|string||
|&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskTransports|运输信息|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualArrivalTime|实际到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualDepartureTime|实际发车时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|司机姓名，查询条件|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;drivers|司机列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgency|目的机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planArrivalTime|计划到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planDepartureTime|计划发车时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remainingTime|剩余时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgency|起始机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineId|线路Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|线路名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderCount|运单数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrders|运单列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportTrips|车次|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;transportLine|完整的运输路线|string||
|&emsp;&emsp;&emsp;&emsp;updated||string||
|&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"amount": 0,
		"createTime": "",
		"distance": 0,
		"estimatedArrivalTime": "",
		"estimatedStartTime": "",
		"id": 0,
		"mark": "",
		"memberId": 0,
		"orderCargoDTOS": [
			{
				"cargoBarcode": "",
				"cargoValue": 0,
				"goodsType": {
					"defaultVolume": 0,
					"defaultWeight": 0,
					"id": 0,
					"name": "",
					"remark": "",
					"status": 0,
					"truckTypes": [
						{
							"allowableLoad": 0,
							"allowableVolume": 0,
							"goodsTypes": [
								{}
							],
							"id": 0,
							"measureHigh": 0,
							"measureLong": 0,
							"measureWidth": 0,
							"name": "",
							"num": 0
						}
					]
				},
				"id": 0,
				"name": "",
				"quantity": 0,
				"remark": "",
				"totalVolume": 0,
				"totalWeight": 0,
				"unit": "",
				"volume": 0,
				"weight": 0
			}
		],
		"orderType": 0,
		"page": 0,
		"pageSize": 0,
		"paymentMethod": 0,
		"paymentStatus": 0,
		"pickupType": 0,
		"receiverAddress": "",
		"receiverCity": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"receiverCounty": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"receiverName": "",
		"receiverPhone": "",
		"receiverProvince": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"senderAddress": "",
		"senderCity": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"senderCounty": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"senderName": "",
		"senderPhone": "",
		"senderProvince": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"status": 0,
		"taskDispatch": {
			"actualEndTime": "",
			"actualStartTime": "",
			"agency": {
				"id": 0,
				"name": "",
				"subAgencies": [
					{
						"id": 0,
						"name": "",
						"subAgencies": [
							{}
						],
						"type": 0
					}
				],
				"type": 0
			},
			"assignedStatus": 0,
			"cancelTime": "",
			"courier": {
				"account": "",
				"age": 0,
				"agency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"avatar": "",
				"createTime": "",
				"creator": {},
				"email": "",
				"mobile": "",
				"name": "",
				"password": "",
				"roleNames": [],
				"station": 0,
				"stationName": "",
				"status": 0,
				"userId": 0,
				"workDate": "",
				"workNumber": "",
				"workStatus": 0
			},
			"createTime": "",
			"estimatedEndTime": "",
			"estimatedStartTime": "",
			"id": "",
			"mark": "",
			"order": {},
			"page": 0,
			"pageSize": 0,
			"signStatus": 0,
			"status": 0,
			"taskType": 0
		},
		"taskPickup": {},
		"taskRejectionDispatch": {},
		"transportOrder": {
			"created": "",
			"currentAgencyId": 0,
			"currentAgencyName": "",
			"endAgencyId": 0,
			"endAgencyName": "",
			"id": "",
			"nextAgencyId": 0,
			"nextAgencyName": "",
			"order": {},
			"orderId": 0,
			"schedulingStatus": 0,
			"startAgencyId": 0,
			"startAgencyName": "",
			"status": 0,
			"statusText": "",
			"taskDispatch": {},
			"taskPickup": {},
			"taskRejectionDispatch": {},
			"taskTransports": [
				{
					"actualArrivalTime": "",
					"actualDepartureTime": "",
					"assignedStatus": 0,
					"cargoPickUpPicture": "",
					"cargoPicture": "",
					"createTime": "",
					"deliverLatitude": "",
					"deliverLongitude": "",
					"deliverPicture": "",
					"deliveryLatitude": "",
					"deliveryLongitude": "",
					"driverName": "",
					"drivers": [
						{
							"account": "",
							"age": 0,
							"agency": {
								"id": 0,
								"name": "",
								"subAgencies": [
									{
										"id": 0,
										"name": "",
										"subAgencies": [
											{}
										],
										"type": 0
									}
								],
								"type": 0
							},
							"avatar": "",
							"createTime": "",
							"creator": {},
							"email": "",
							"mobile": "",
							"name": "",
							"password": "",
							"roleNames": [],
							"station": 0,
							"stationName": "",
							"status": 0,
							"userId": 0,
							"workDate": "",
							"workNumber": "",
							"workStatus": 0
						}
					],
					"endAgency": {
						"id": 0,
						"name": "",
						"subAgencies": [
							{
								"id": 0,
								"name": "",
								"subAgencies": [
									{}
								],
								"type": 0
							}
						],
						"type": 0
					},
					"id": 0,
					"loadingStatus": 0,
					"planArrivalTime": "",
					"planDepartureTime": "",
					"remainingTime": "",
					"startAgency": {
						"id": 0,
						"name": "",
						"subAgencies": [
							{
								"id": 0,
								"name": "",
								"subAgencies": [
									{}
								],
								"type": 0
							}
						],
						"type": 0
					},
					"status": 0,
					"transportCertificate": "",
					"transportLineId": 0,
					"transportLineName": "",
					"transportOrderCount": 0,
					"transportOrders": [
						{}
					],
					"transportTrips": {
						"arriveTime": 0,
						"departureTime": 0,
						"estimatedTime": 0,
						"id": 0,
						"name": "",
						"period": 0,
						"periodName": "",
						"transportLine": {
							"cost": 0,
							"created": 0,
							"distance": 0,
							"endOrganId": 0,
							"endOrganName": "",
							"extra": "",
							"id": 0,
							"name": "",
							"number": "",
							"startOrganId": 0,
							"startOrganName": "",
							"time": 0,
							"type": 0,
							"updated": 0
						},
						"truckDrivers": [
							{
								"driver": {
									"account": "",
									"age": 0,
									"agency": {
										"id": 0,
										"name": "",
										"subAgencies": [
											{
												"id": 0,
												"name": "",
												"subAgencies": [
													{}
												],
												"type": 0
											}
										],
										"type": 0
									},
									"id": 0,
									"mobile": "",
									"name": "",
									"picture": "",
									"truck": {
										"allowableLoad": 0,
										"allowableVolume": 0,
										"brand": "",
										"deviceGpsId": "",
										"driverName": "",
										"driverNum": 0,
										"id": 0,
										"licensePlate": "",
										"loadingRatio": 0,
										"picture": "",
										"runStatus": 0,
										"status": 0,
										"transportLineName": "",
										"truckLicenseId": 0,
										"truckTypeId": 0,
										"truckTypeName": "",
										"workStatus": 0
									},
									"userId": 0,
									"workDate": "",
									"workStatus": 0
								},
								"truck": {
									"allowableLoad": 0,
									"allowableVolume": 0,
									"brand": "",
									"deviceGpsId": "",
									"driverName": "",
									"driverNum": 0,
									"id": 0,
									"licensePlate": "",
									"loadingRatio": 0,
									"picture": "",
									"runStatus": 0,
									"status": 0,
									"transportLineName": "",
									"truckLicenseId": 0,
									"truckTypeId": 0,
									"truckTypeName": "",
									"workStatus": 0
								}
							}
						]
					},
					"truck": {
						"allowableLoad": 0,
						"allowableVolume": 0,
						"brand": "",
						"deviceGpsId": "",
						"driverName": "",
						"driverNum": 0,
						"id": 0,
						"licensePlate": "",
						"loadingRatio": 0,
						"picture": "",
						"runStatus": 0,
						"status": 0,
						"transportLineName": "",
						"truckLicenseId": 0,
						"truckTypeId": 0,
						"truckTypeName": "",
						"workStatus": 0
					},
					"updated": ""
				}
			],
			"totalVolume": 0,
			"totalWeight": 0,
			"transportLine": "",
			"updated": ""
		},
		"transportOrderPointVOS": [
			{
				"created": "",
				"info": "例如：您的快件已到达【北京通州分拣中心】",
				"status": "例如：运输中"
			}
		],
		"updated": ""
	},
	"msg": ""
}
```


# 调度配置


## 查询调度配置


**接口地址**:`/manager/dispatch-configuration-manager`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«调度配置»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|调度配置|调度配置|
|&emsp;&emsp;dispatchMethod|调度方式，1转运次数最少，2成本最低；默认成本最低|integer(int32)||
|&emsp;&emsp;dispatchTime|调度时间，单位：小时。分配运输任务的提前量，限定1-48小时|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"dispatchMethod": 0,
		"dispatchTime": 0
	},
	"msg": ""
}
```


## 保存调度配置


**接口地址**:`/manager/dispatch-configuration-manager`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "dispatchMethod": 0,
  "dispatchTime": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|调度配置|调度配置|
|&emsp;&emsp;dispatchMethod|调度方式，1转运次数最少，2成本最低；默认成本最低||true|integer(int32)||
|&emsp;&emsp;dispatchTime|调度时间，单位：小时。分配运输任务的提前量，限定1-48小时||true|integer(int32)||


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


# 货品管理


## 获取货物列表


**接口地址**:`/manager/order-manager/cargo`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|orderId|订单id|query|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«货物信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|货物信息|
|&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;quantity|货品数量|integer(int32)||
|&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;weight|货品重量|number||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"cargoBarcode": "",
			"cargoValue": 0,
			"goodsType": {
				"defaultVolume": 0,
				"defaultWeight": 0,
				"id": 0,
				"name": "",
				"remark": "",
				"status": 0,
				"truckTypes": [
					{
						"allowableLoad": 0,
						"allowableVolume": 0,
						"goodsTypes": [
							{}
						],
						"id": 0,
						"measureHigh": 0,
						"measureLong": 0,
						"measureWidth": 0,
						"name": "",
						"num": 0
					}
				]
			},
			"id": 0,
			"name": "",
			"quantity": 0,
			"remark": "",
			"totalVolume": 0,
			"totalWeight": 0,
			"unit": "",
			"volume": 0,
			"weight": 0
		}
	],
	"msg": ""
}
```


## 添加货物


**接口地址**:`/manager/order-manager/cargo`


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
  "unit": "",
  "volume": 0,
  "weight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|OrderCargoUpdateVO|OrderCargoUpdateVO|
|&emsp;&emsp;cargoBarcode|货品条码||false|string||
|&emsp;&emsp;cargoValue|货品货值||false|number||
|&emsp;&emsp;goodsTypeId|货物类型信息||false|integer(int64)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;name|货物名称||false|string||
|&emsp;&emsp;orderId|订单信息||false|integer(int64)||
|&emsp;&emsp;quantity|货品数量||false|integer(int32)||
|&emsp;&emsp;remark|货品备注||false|string||
|&emsp;&emsp;totalVolume|货品总体积||false|number||
|&emsp;&emsp;totalWeight|货品总重量||false|number||
|&emsp;&emsp;unit|货物单位||false|string||
|&emsp;&emsp;volume|货品体积||false|number||
|&emsp;&emsp;weight|货品重量||false|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«OrderCargoUpdateVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|OrderCargoUpdateVO|OrderCargoUpdateVO|
|&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;goodsTypeId|货物类型信息|integer(int64)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;orderId|订单信息|integer(int64)||
|&emsp;&emsp;quantity|货品数量|integer(int32)||
|&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;weight|货品重量|number||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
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
		"unit": "",
		"volume": 0,
		"weight": 0
	},
	"msg": ""
}
```


## 更新货物信息


**接口地址**:`/manager/order-manager/cargo/{id}`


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
  "unit": "",
  "volume": 0,
  "weight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|货物id|path|true|integer(int64)||
|vo|vo|body|true|OrderCargoUpdateVO|OrderCargoUpdateVO|
|&emsp;&emsp;cargoBarcode|货品条码||false|string||
|&emsp;&emsp;cargoValue|货品货值||false|number||
|&emsp;&emsp;goodsTypeId|货物类型信息||false|integer(int64)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;name|货物名称||false|string||
|&emsp;&emsp;orderId|订单信息||false|integer(int64)||
|&emsp;&emsp;quantity|货品数量||false|integer(int32)||
|&emsp;&emsp;remark|货品备注||false|string||
|&emsp;&emsp;totalVolume|货品总体积||false|number||
|&emsp;&emsp;totalWeight|货品总重量||false|number||
|&emsp;&emsp;unit|货物单位||false|string||
|&emsp;&emsp;volume|货品体积||false|number||
|&emsp;&emsp;weight|货品重量||false|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«OrderCargoUpdateVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|OrderCargoUpdateVO|OrderCargoUpdateVO|
|&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;goodsTypeId|货物类型信息|integer(int64)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;orderId|订单信息|integer(int64)||
|&emsp;&emsp;quantity|货品数量|integer(int32)||
|&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;weight|货品重量|number||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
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
		"unit": "",
		"volume": 0,
		"weight": 0
	},
	"msg": ""
}
```


## 删除货物


**接口地址**:`/manager/order-manager/cargo/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|货物id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«货物信息»|
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|货物信息|货物信息|
|&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;quantity|货品数量|integer(int32)||
|&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;weight|货品重量|number||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"cargoBarcode": "",
		"cargoValue": 0,
		"goodsType": {
			"defaultVolume": 0,
			"defaultWeight": 0,
			"id": 0,
			"name": "",
			"remark": "",
			"status": 0,
			"truckTypes": [
				{
					"allowableLoad": 0,
					"allowableVolume": 0,
					"goodsTypes": [
						{}
					],
					"id": 0,
					"measureHigh": 0,
					"measureLong": 0,
					"measureWidth": 0,
					"name": "",
					"num": 0
				}
			]
		},
		"id": 0,
		"name": "",
		"quantity": 0,
		"remark": "",
		"totalVolume": 0,
		"totalWeight": 0,
		"unit": "",
		"volume": 0,
		"weight": 0
	},
	"msg": ""
}
```


# 货物类型


## 添加货物类型


**接口地址**:`/manager/goodsType`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "defaultVolume": 0,
  "defaultWeight": 0,
  "id": 0,
  "name": "",
  "remark": "",
  "status": 0,
  "truckTypes": [
    {
      "allowableLoad": 0,
      "allowableVolume": 0,
      "goodsTypes": [
        {}
      ],
      "id": 0,
      "measureHigh": 0,
      "measureLong": 0,
      "measureWidth": 0,
      "name": "",
      "num": 0
    }
  ]
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|货物类型信息|货物类型信息|
|&emsp;&emsp;defaultVolume|默认体积，单位：方||false|number||
|&emsp;&emsp;defaultWeight|默认重量，单位：千克||false|number||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;name|货物类型名称||false|string||
|&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer(int32)||
|&emsp;&emsp;truckTypes|车辆类型||false|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表||false|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;measureHigh|高||false|number||
|&emsp;&emsp;&emsp;&emsp;measureLong|长||false|number||
|&emsp;&emsp;&emsp;&emsp;measureWidth|宽||false|number||
|&emsp;&emsp;&emsp;&emsp;name|车辆类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;num|车型数量||false|integer||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«货物类型信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|货物类型信息|货物类型信息|
|&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"defaultVolume": 0,
		"defaultWeight": 0,
		"id": 0,
		"name": "",
		"remark": "",
		"status": 0,
		"truckTypes": [
			{
				"allowableLoad": 0,
				"allowableVolume": 0,
				"goodsTypes": [
					{}
				],
				"id": 0,
				"measureHigh": 0,
				"measureLong": 0,
				"measureWidth": 0,
				"name": "",
				"num": 0
			}
		]
	},
	"msg": ""
}
```


## 获取货物类型分页数据


**接口地址**:`/manager/goodsType/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页尺寸|query|true|integer(int32)||
|name|货物类型名称|query|false|string||
|truckTypeId|车辆类型Id|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«货物类型信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«货物类型信息»|分页数据消息体«货物类型信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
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
				"defaultVolume": 0,
				"defaultWeight": 0,
				"id": 0,
				"name": "",
				"remark": "",
				"status": 0,
				"truckTypes": [
					{
						"allowableLoad": 0,
						"allowableVolume": 0,
						"goodsTypes": [
							{}
						],
						"id": 0,
						"measureHigh": 0,
						"measureLong": 0,
						"measureWidth": 0,
						"name": "",
						"num": 0
					}
				]
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 获取货物类型信息列表


**接口地址**:`/manager/goodsType/simple`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«货物类型信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|货物类型信息|
|&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"defaultVolume": 0,
			"defaultWeight": 0,
			"id": 0,
			"name": "",
			"remark": "",
			"status": 0,
			"truckTypes": [
				{
					"allowableLoad": 0,
					"allowableVolume": 0,
					"goodsTypes": [
						{}
					],
					"id": 0,
					"measureHigh": 0,
					"measureLong": 0,
					"measureWidth": 0,
					"name": "",
					"num": 0
				}
			]
		}
	],
	"msg": ""
}
```


## 获取货物类型详情


**接口地址**:`/manager/goodsType/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|货物类型id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«货物类型信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|货物类型信息|货物类型信息|
|&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"defaultVolume": 0,
		"defaultWeight": 0,
		"id": 0,
		"name": "",
		"remark": "",
		"status": 0,
		"truckTypes": [
			{
				"allowableLoad": 0,
				"allowableVolume": 0,
				"goodsTypes": [
					{}
				],
				"id": 0,
				"measureHigh": 0,
				"measureLong": 0,
				"measureWidth": 0,
				"name": "",
				"num": 0
			}
		]
	},
	"msg": ""
}
```


## 更新货物类型


**接口地址**:`/manager/goodsType/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "defaultVolume": 0,
  "defaultWeight": 0,
  "id": 0,
  "name": "",
  "remark": "",
  "status": 0,
  "truckTypes": [
    {
      "allowableLoad": 0,
      "allowableVolume": 0,
      "goodsTypes": [
        {}
      ],
      "id": 0,
      "measureHigh": 0,
      "measureLong": 0,
      "measureWidth": 0,
      "name": "",
      "num": 0
    }
  ]
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|货物类型id|path|true|integer(int64)||
|vo|vo|body|true|货物类型信息|货物类型信息|
|&emsp;&emsp;defaultVolume|默认体积，单位：方||false|number||
|&emsp;&emsp;defaultWeight|默认重量，单位：千克||false|number||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;name|货物类型名称||false|string||
|&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer(int32)||
|&emsp;&emsp;truckTypes|车辆类型||false|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表||false|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;measureHigh|高||false|number||
|&emsp;&emsp;&emsp;&emsp;measureLong|长||false|number||
|&emsp;&emsp;&emsp;&emsp;measureWidth|宽||false|number||
|&emsp;&emsp;&emsp;&emsp;name|车辆类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;num|车型数量||false|integer||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«货物类型信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|货物类型信息|货物类型信息|
|&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"defaultVolume": 0,
		"defaultWeight": 0,
		"id": 0,
		"name": "",
		"remark": "",
		"status": 0,
		"truckTypes": [
			{
				"allowableLoad": 0,
				"allowableVolume": 0,
				"goodsTypes": [
					{}
				],
				"id": 0,
				"measureHigh": 0,
				"measureLong": 0,
				"measureWidth": 0,
				"name": "",
				"num": 0
			}
		]
	},
	"msg": ""
}
```


## 删除货物类型


**接口地址**:`/manager/goodsType/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|货物类型id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«货物类型信息»|
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|货物类型信息|货物类型信息|
|&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"defaultVolume": 0,
		"defaultWeight": 0,
		"id": 0,
		"name": "",
		"remark": "",
		"status": 0,
		"truckTypes": [
			{
				"allowableLoad": 0,
				"allowableVolume": 0,
				"goodsTypes": [
					{}
				],
				"id": 0,
				"measureHigh": 0,
				"measureLong": 0,
				"measureWidth": 0,
				"name": "",
				"num": 0
			}
		]
	},
	"msg": ""
}
```


# 车型管理


## 添加车辆类型


**接口地址**:`/manager/truckType`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "allowableLoad": 0,
  "allowableVolume": 0,
  "goodsTypes": [
    {
      "defaultVolume": 0,
      "defaultWeight": 0,
      "id": 0,
      "name": "",
      "remark": "",
      "status": 0,
      "truckTypes": [
        {
          "allowableLoad": 0,
          "allowableVolume": 0,
          "goodsTypes": [
            {}
          ],
          "id": 0,
          "measureHigh": 0,
          "measureLong": 0,
          "measureWidth": 0,
          "name": "",
          "num": 0
        }
      ]
    }
  ],
  "id": 0,
  "measureHigh": 0,
  "measureLong": 0,
  "measureWidth": 0,
  "name": "",
  "num": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|车辆类型|车辆类型|
|&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;goodsTypes|货物类型列表||false|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方||false|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克||false|number||
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型||false|array|车辆类型|
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;measureHigh|高||false|number||
|&emsp;&emsp;measureLong|长||false|number||
|&emsp;&emsp;measureWidth|宽||false|number||
|&emsp;&emsp;name|车辆类型名称||false|string||
|&emsp;&emsp;num|车型数量||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车辆类型»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车辆类型|车辆类型|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;num|车型数量|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableLoad": 0,
		"allowableVolume": 0,
		"goodsTypes": [
			{}
		],
		"id": 0,
		"measureHigh": 0,
		"measureLong": 0,
		"measureWidth": 0,
		"name": "",
		"num": 0
	},
	"msg": ""
}
```


## 获取车辆类型分页数据


**接口地址**:`/manager/truckType/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页尺寸|query|true|integer(int32)||
|allowableLoad|车型载重,单位：吨；左闭右开区间,可用值:RANGE_LEVEL_1,RANGE_LEVEL_2,RANGE_LEVEL_3,RANGE_LEVEL_4,RANGE_LEVEL_5,RANGE_LEVEL_6,RANGE_LEVEL_7|query|false|||
|allowableVolume|车型体积，单位：立方米；左闭右开区间,可用值:RANGE_LEVEL_1,RANGE_LEVEL_2,RANGE_LEVEL_3,RANGE_LEVEL_4,RANGE_LEVEL_5,RANGE_LEVEL_6,RANGE_LEVEL_7,RANGE_LEVEL_8,RANGE_LEVEL_9|query|false|||
|id|车型id|query|false|integer(int64)||
|name|车辆类型名称|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«车辆类型»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«车辆类型»|分页数据消息体«车辆类型»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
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
				"allowableLoad": 0,
				"allowableVolume": 0,
				"goodsTypes": [
					{}
				],
				"id": 0,
				"measureHigh": 0,
				"measureLong": 0,
				"measureWidth": 0,
				"name": "",
				"num": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 获取车辆类型信息列表


**接口地址**:`/manager/truckType/simple`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«车辆类型»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|车辆类型|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;num|车型数量|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"allowableLoad": 0,
			"allowableVolume": 0,
			"goodsTypes": [
				{}
			],
			"id": 0,
			"measureHigh": 0,
			"measureLong": 0,
			"measureWidth": 0,
			"name": "",
			"num": 0
		}
	],
	"msg": ""
}
```


## 获取车辆类型详情


**接口地址**:`/manager/truckType/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆类型id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车辆类型»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车辆类型|车辆类型|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;num|车型数量|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableLoad": 0,
		"allowableVolume": 0,
		"goodsTypes": [
			{}
		],
		"id": 0,
		"measureHigh": 0,
		"measureLong": 0,
		"measureWidth": 0,
		"name": "",
		"num": 0
	},
	"msg": ""
}
```


## 更新车辆类型


**接口地址**:`/manager/truckType/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "allowableLoad": 0,
  "allowableVolume": 0,
  "goodsTypes": [
    {
      "defaultVolume": 0,
      "defaultWeight": 0,
      "id": 0,
      "name": "",
      "remark": "",
      "status": 0,
      "truckTypes": [
        {
          "allowableLoad": 0,
          "allowableVolume": 0,
          "goodsTypes": [
            {}
          ],
          "id": 0,
          "measureHigh": 0,
          "measureLong": 0,
          "measureWidth": 0,
          "name": "",
          "num": 0
        }
      ]
    }
  ],
  "id": 0,
  "measureHigh": 0,
  "measureLong": 0,
  "measureWidth": 0,
  "name": "",
  "num": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆类型id|path|true|integer(int64)||
|vo|vo|body|true|车辆类型|车辆类型|
|&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;goodsTypes|货物类型列表||false|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方||false|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克||false|number||
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型||false|array|车辆类型|
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;measureHigh|高||false|number||
|&emsp;&emsp;measureLong|长||false|number||
|&emsp;&emsp;measureWidth|宽||false|number||
|&emsp;&emsp;name|车辆类型名称||false|string||
|&emsp;&emsp;num|车型数量||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车辆类型»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车辆类型|车辆类型|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;num|车型数量|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableLoad": 0,
		"allowableVolume": 0,
		"goodsTypes": [
			{}
		],
		"id": 0,
		"measureHigh": 0,
		"measureLong": 0,
		"measureWidth": 0,
		"name": "",
		"num": 0
	},
	"msg": ""
}
```


## 删除车辆类型


**接口地址**:`/manager/truckType/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆类型id|path|true|integer(int64)||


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


# 车次管理


## 获取车次列表


**接口地址**:`/manager/transportLine/trips`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportLineId|线路id|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«车次信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|车次信息|
|&emsp;&emsp;arriveTime|到达时间|integer(int32)||
|&emsp;&emsp;departureTime|发车时间|integer(int32)||
|&emsp;&emsp;estimatedTime|持续时间|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;period|周期，1为天，2为周，3为月|integer(int32)||
|&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"arriveTime": 0,
			"departureTime": 0,
			"estimatedTime": 0,
			"id": 0,
			"name": "",
			"period": 0,
			"periodName": "",
			"transportLine": {
				"cost": 0,
				"created": 0,
				"distance": 0,
				"endOrganId": 0,
				"endOrganName": "",
				"extra": "",
				"id": 0,
				"name": "",
				"number": "",
				"startOrganId": 0,
				"startOrganName": "",
				"time": 0,
				"type": 0,
				"updated": 0
			},
			"truckDrivers": [
				{
					"driver": {
						"account": "",
						"age": 0,
						"agency": {
							"id": 0,
							"name": "",
							"subAgencies": [
								{
									"id": 0,
									"name": "",
									"subAgencies": [
										{}
									],
									"type": 0
								}
							],
							"type": 0
						},
						"id": 0,
						"mobile": "",
						"name": "",
						"picture": "",
						"truck": {
							"allowableLoad": 0,
							"allowableVolume": 0,
							"brand": "",
							"deviceGpsId": "",
							"driverName": "",
							"driverNum": 0,
							"id": 0,
							"licensePlate": "",
							"loadingRatio": 0,
							"picture": "",
							"runStatus": 0,
							"status": 0,
							"transportLineName": "",
							"truckLicenseId": 0,
							"truckTypeId": 0,
							"truckTypeName": "",
							"workStatus": 0
						},
						"userId": 0,
						"workDate": "",
						"workStatus": 0
					},
					"truck": {
						"allowableLoad": 0,
						"allowableVolume": 0,
						"brand": "",
						"deviceGpsId": "",
						"driverName": "",
						"driverNum": 0,
						"id": 0,
						"licensePlate": "",
						"loadingRatio": 0,
						"picture": "",
						"runStatus": 0,
						"status": 0,
						"transportLineName": "",
						"truckLicenseId": 0,
						"truckTypeId": 0,
						"truckTypeName": "",
						"workStatus": 0
					}
				}
			]
		}
	],
	"msg": ""
}
```


## 添加车次


**接口地址**:`/manager/transportLine/trips`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "departureTime": 0,
  "estimatedTime": 0,
  "id": 0,
  "name": "",
  "period": 0,
  "periodName": "",
  "transportLineId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|TransportTripsUpdateVO|TransportTripsUpdateVO|
|&emsp;&emsp;departureTime|发车时间||false|integer(int32)||
|&emsp;&emsp;estimatedTime|持续时间||false|integer(int32)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;name|车次名称||false|string||
|&emsp;&emsp;period|周期，1为天，2为周，3为月||false|integer(int32)||
|&emsp;&emsp;periodName|周期名称||false|string||
|&emsp;&emsp;transportLineId|所属线路||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«TransportTripsUpdateVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|TransportTripsUpdateVO|TransportTripsUpdateVO|
|&emsp;&emsp;departureTime|发车时间|integer(int32)||
|&emsp;&emsp;estimatedTime|持续时间|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;period|周期，1为天，2为周，3为月|integer(int32)||
|&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;transportLineId|所属线路|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"departureTime": 0,
		"estimatedTime": 0,
		"id": 0,
		"name": "",
		"period": 0,
		"periodName": "",
		"transportLineId": 0
	},
	"msg": ""
}
```


## 获取车次-车辆绑定关系


**接口地址**:`/manager/transportLine/trips/truckDrivers`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportTripsId|transportTripsId|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«车辆信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|车辆信息|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;loadingRatio|满载系数|number(double)||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer(int32)||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer(int64)||
|&emsp;&emsp;truckTypeId|车辆类型Id|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"allowableLoad": 0,
			"allowableVolume": 0,
			"brand": "",
			"deviceGpsId": "",
			"driverName": "",
			"driverNum": 0,
			"id": 0,
			"licensePlate": "",
			"loadingRatio": 0,
			"picture": "",
			"runStatus": 0,
			"status": 0,
			"transportLineName": "",
			"truckLicenseId": 0,
			"truckTypeId": 0,
			"truckTypeName": "",
			"workStatus": 0
		}
	],
	"msg": ""
}
```


## 获取车次详情


**接口地址**:`/manager/transportLine/trips/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车次id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车次信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车次信息|车次信息|
|&emsp;&emsp;arriveTime|到达时间|integer(int32)||
|&emsp;&emsp;departureTime|发车时间|integer(int32)||
|&emsp;&emsp;estimatedTime|持续时间|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;period|周期，1为天，2为周，3为月|integer(int32)||
|&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"arriveTime": 0,
		"departureTime": 0,
		"estimatedTime": 0,
		"id": 0,
		"name": "",
		"period": 0,
		"periodName": "",
		"transportLine": {
			"cost": 0,
			"created": 0,
			"distance": 0,
			"endOrganId": 0,
			"endOrganName": "",
			"extra": "",
			"id": 0,
			"name": "",
			"number": "",
			"startOrganId": 0,
			"startOrganName": "",
			"time": 0,
			"type": 0,
			"updated": 0
		},
		"truckDrivers": [
			{
				"driver": {
					"account": "",
					"age": 0,
					"agency": {
						"id": 0,
						"name": "",
						"subAgencies": [
							{
								"id": 0,
								"name": "",
								"subAgencies": [
									{}
								],
								"type": 0
							}
						],
						"type": 0
					},
					"id": 0,
					"mobile": "",
					"name": "",
					"picture": "",
					"truck": {
						"allowableLoad": 0,
						"allowableVolume": 0,
						"brand": "",
						"deviceGpsId": "",
						"driverName": "",
						"driverNum": 0,
						"id": 0,
						"licensePlate": "",
						"loadingRatio": 0,
						"picture": "",
						"runStatus": 0,
						"status": 0,
						"transportLineName": "",
						"truckLicenseId": 0,
						"truckTypeId": 0,
						"truckTypeName": "",
						"workStatus": 0
					},
					"userId": 0,
					"workDate": "",
					"workStatus": 0
				},
				"truck": {
					"allowableLoad": 0,
					"allowableVolume": 0,
					"brand": "",
					"deviceGpsId": "",
					"driverName": "",
					"driverNum": 0,
					"id": 0,
					"licensePlate": "",
					"loadingRatio": 0,
					"picture": "",
					"runStatus": 0,
					"status": 0,
					"transportLineName": "",
					"truckLicenseId": 0,
					"truckTypeId": 0,
					"truckTypeName": "",
					"workStatus": 0
				}
			}
		]
	},
	"msg": ""
}
```


## 更新车次


**接口地址**:`/manager/transportLine/trips/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "departureTime": 0,
  "estimatedTime": 0,
  "id": 0,
  "name": "",
  "period": 0,
  "periodName": "",
  "transportLineId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车次id|path|true|integer(int64)||
|vo|vo|body|true|TransportTripsUpdateVO|TransportTripsUpdateVO|
|&emsp;&emsp;departureTime|发车时间||false|integer(int32)||
|&emsp;&emsp;estimatedTime|持续时间||false|integer(int32)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;name|车次名称||false|string||
|&emsp;&emsp;period|周期，1为天，2为周，3为月||false|integer(int32)||
|&emsp;&emsp;periodName|周期名称||false|string||
|&emsp;&emsp;transportLineId|所属线路||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«TransportTripsUpdateVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|TransportTripsUpdateVO|TransportTripsUpdateVO|
|&emsp;&emsp;departureTime|发车时间|integer(int32)||
|&emsp;&emsp;estimatedTime|持续时间|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;period|周期，1为天，2为周，3为月|integer(int32)||
|&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;transportLineId|所属线路|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"departureTime": 0,
		"estimatedTime": 0,
		"id": 0,
		"name": "",
		"period": 0,
		"periodName": "",
		"transportLineId": 0
	},
	"msg": ""
}
```


## 删除车次


**接口地址**:`/manager/transportLine/trips/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车次id|path|true|integer(int64)||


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


## 车次-安排车辆 不涉及司机的安排 司机会根据【司机车辆绑定关系】和排班情况调度决定


**接口地址**:`/manager/transportLine/trips/{id}/truckDrivers`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "transportTripsId": 0,
  "truckIds": []
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bindingTrucksVO|bindingTrucksVO|body|true|BindingTrucksVO|BindingTrucksVO|
|&emsp;&emsp;transportTripsId|车次id||false|integer(int64)||
|&emsp;&emsp;truckIds|车辆id列表||false|array|integer|
|id|车次id|path|true|integer(int64)||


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


# 车辆管理


## 获取绑定司机


**接口地址**:`/manager/bindingDrivers/{truckId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|truckId|车辆id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«司机基本信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|司机基本信息|
|&emsp;&emsp;account|工号|string||
|&emsp;&emsp;age|年龄|integer(int32)||
|&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;id|司机ID|integer(int64)||
|&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;userId|用户ID|integer(int64)||
|&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"account": "",
			"age": 0,
			"agency": {
				"id": 0,
				"name": "",
				"subAgencies": [
					{
						"id": 0,
						"name": "",
						"subAgencies": [
							{}
						],
						"type": 0
					}
				],
				"type": 0
			},
			"id": 0,
			"mobile": "",
			"name": "",
			"picture": "",
			"truck": {
				"allowableLoad": 0,
				"allowableVolume": 0,
				"brand": "",
				"deviceGpsId": "",
				"driverName": "",
				"driverNum": 0,
				"id": 0,
				"licensePlate": "",
				"loadingRatio": 0,
				"picture": "",
				"runStatus": 0,
				"status": 0,
				"transportLineName": "",
				"truckLicenseId": 0,
				"truckTypeId": 0,
				"truckTypeName": "",
				"workStatus": 0
			},
			"userId": 0,
			"workDate": "",
			"workStatus": 0
		}
	],
	"msg": ""
}
```


## 统计车辆


**接口地址**:`/manager/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Map«int,long»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|object||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {},
	"msg": ""
}
```


## 删除车辆


**接口地址**:`/manager/del/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆id|path|true|integer(int64)||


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


## 停用车辆


**接口地址**:`/manager/disable/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆id|path|true|integer(int64)||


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


## 启用车辆


**接口地址**:`/manager/enable/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆id|path|true|integer(int64)||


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


## 添加车辆


**接口地址**:`/manager/truck`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "allowableLoad": 0,
  "allowableVolume": 0,
  "brand": "",
  "deviceGpsId": "",
  "driverName": "",
  "driverNum": 0,
  "id": 0,
  "licensePlate": "",
  "loadingRatio": 0,
  "picture": "",
  "runStatus": 0,
  "status": 0,
  "transportLineName": "",
  "truckLicenseId": 0,
  "truckTypeId": 0,
  "truckTypeName": "",
  "workStatus": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|车辆信息|车辆信息|
|&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;brand|品牌||false|string||
|&emsp;&emsp;deviceGpsId|GPS设备id||false|string||
|&emsp;&emsp;driverName|关联司机||false|string||
|&emsp;&emsp;driverNum|司机数量||false|integer(int32)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码||false|string||
|&emsp;&emsp;loadingRatio|满载系数||false|number(double)||
|&emsp;&emsp;picture|图片信息||false|string||
|&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中||false|integer(int32)||
|&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer(int32)||
|&emsp;&emsp;transportLineName|关联线路||false|string||
|&emsp;&emsp;truckLicenseId|车辆行驶证信息id||false|integer(int64)||
|&emsp;&emsp;truckTypeId|车辆类型Id||false|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称||false|string||
|&emsp;&emsp;workStatus|工作状态 0：停用 1：启用||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车辆信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车辆信息|车辆信息|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;loadingRatio|满载系数|number(double)||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer(int32)||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer(int64)||
|&emsp;&emsp;truckTypeId|车辆类型Id|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableLoad": 0,
		"allowableVolume": 0,
		"brand": "",
		"deviceGpsId": "",
		"driverName": "",
		"driverNum": 0,
		"id": 0,
		"licensePlate": "",
		"loadingRatio": 0,
		"picture": "",
		"runStatus": 0,
		"status": 0,
		"transportLineName": "",
		"truckLicenseId": 0,
		"truckTypeId": 0,
		"truckTypeName": "",
		"workStatus": 0
	},
	"msg": ""
}
```


## 获取车辆分页数据


**接口地址**:`/manager/truck/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|页码|query|true|integer(int32)||
|pageSize|页尺寸|query|true|integer(int32)||
|licensePlate|车牌号码|query|false|string||
|truckTypeId|车辆类型id|query|false|integer(int64)||
|workStatus|状态|query|false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«车辆信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«车辆信息»|分页数据消息体«车辆信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|车辆信息|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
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
				"allowableLoad": 0,
				"allowableVolume": 0,
				"brand": "",
				"deviceGpsId": "",
				"driverName": "",
				"driverNum": 0,
				"id": 0,
				"licensePlate": "",
				"loadingRatio": 0,
				"picture": "",
				"runStatus": 0,
				"status": 0,
				"transportLineName": "",
				"truckLicenseId": 0,
				"truckTypeId": 0,
				"truckTypeName": "",
				"workStatus": 0
			}
		],
		"page": 0,
		"pageSize": 0,
		"pages": 0
	},
	"msg": ""
}
```


## 车辆绑定司机 【司机：车辆 = n:1】


**接口地址**:`/manager/truck/truckDrivers`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "driverIds": [],
  "truckId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bindingDriversVO|bindingDriversVO|body|true|BindingDriversVO|BindingDriversVO|
|&emsp;&emsp;driverIds|司机id列表||false|array|integer|
|&emsp;&emsp;truckId|车辆id||false|integer(int64)||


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


## 获取车辆详情


**接口地址**:`/manager/truck/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆id|path|true|integer(int64)||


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
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;loadingRatio|满载系数|number(double)||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer(int32)||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer(int64)||
|&emsp;&emsp;truckTypeId|车辆类型Id|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableLoad": 0,
		"allowableVolume": 0,
		"brand": "",
		"deviceGpsId": "",
		"driverName": "",
		"driverNum": 0,
		"id": 0,
		"licensePlate": "",
		"loadingRatio": 0,
		"picture": "",
		"runStatus": 0,
		"status": 0,
		"transportLineName": "",
		"truckLicenseId": 0,
		"truckTypeId": 0,
		"truckTypeName": "",
		"workStatus": 0
	},
	"msg": ""
}
```


## 更新车辆信息


**接口地址**:`/manager/truck/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "allowableLoad": 0,
  "allowableVolume": 0,
  "brand": "",
  "deviceGpsId": "",
  "driverName": "",
  "driverNum": 0,
  "id": 0,
  "licensePlate": "",
  "loadingRatio": 0,
  "picture": "",
  "runStatus": 0,
  "status": 0,
  "transportLineName": "",
  "truckLicenseId": 0,
  "truckTypeId": 0,
  "truckTypeName": "",
  "workStatus": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆id|path|true|integer(int64)||
|vo|vo|body|true|车辆信息|车辆信息|
|&emsp;&emsp;allowableLoad|准载重量||false|number||
|&emsp;&emsp;allowableVolume|准载体积||false|number||
|&emsp;&emsp;brand|品牌||false|string||
|&emsp;&emsp;deviceGpsId|GPS设备id||false|string||
|&emsp;&emsp;driverName|关联司机||false|string||
|&emsp;&emsp;driverNum|司机数量||false|integer(int32)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码||false|string||
|&emsp;&emsp;loadingRatio|满载系数||false|number(double)||
|&emsp;&emsp;picture|图片信息||false|string||
|&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中||false|integer(int32)||
|&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer(int32)||
|&emsp;&emsp;transportLineName|关联线路||false|string||
|&emsp;&emsp;truckLicenseId|车辆行驶证信息id||false|integer(int64)||
|&emsp;&emsp;truckTypeId|车辆类型Id||false|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称||false|string||
|&emsp;&emsp;workStatus|工作状态 0：停用 1：启用||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车辆信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车辆信息|车辆信息|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;loadingRatio|满载系数|number(double)||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer(int32)||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer(int64)||
|&emsp;&emsp;truckTypeId|车辆类型Id|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableLoad": 0,
		"allowableVolume": 0,
		"brand": "",
		"deviceGpsId": "",
		"driverName": "",
		"driverNum": 0,
		"id": 0,
		"licensePlate": "",
		"loadingRatio": 0,
		"picture": "",
		"runStatus": 0,
		"status": 0,
		"transportLineName": "",
		"truckLicenseId": 0,
		"truckTypeId": 0,
		"truckTypeName": "",
		"workStatus": 0
	},
	"msg": ""
}
```


## 获取车辆行驶证详情


**接口地址**:`/manager/truck/{id}/license`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车辆行驶证信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车辆行驶证信息|车辆行驶证信息|
|&emsp;&emsp;allowableWeight|核定载质量|number||
|&emsp;&emsp;engineNumber|发动机编号|string||
|&emsp;&emsp;expirationDate|检验有效期,格式:yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;mandatoryScrap|国家强制报废日期,格式:yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;outsideDimensions|外廓尺寸|string||
|&emsp;&emsp;overallQuality|整备质量|number||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;registrationDate|注册时间,格式:yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;transportCertificateNumber|行驶证号|string||
|&emsp;&emsp;validityPeriod|行驶证有效期,格式:yyyy-MM-dd HH:mm:ss|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableWeight": 0,
		"engineNumber": "",
		"expirationDate": "",
		"id": 0,
		"mandatoryScrap": "",
		"outsideDimensions": "",
		"overallQuality": 0,
		"picture": "",
		"registrationDate": "",
		"transportCertificateNumber": "",
		"validityPeriod": ""
	},
	"msg": ""
}
```


## 保存车辆行驶证信息


**接口地址**:`/manager/truck/{id}/license`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "allowableWeight": 0,
  "engineNumber": "",
  "expirationDate": "",
  "id": 0,
  "mandatoryScrap": "",
  "outsideDimensions": "",
  "overallQuality": 0,
  "picture": "",
  "registrationDate": "",
  "transportCertificateNumber": "",
  "validityPeriod": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆id|path|true|integer(int64)||
|vo|vo|body|true|车辆行驶证信息|车辆行驶证信息|
|&emsp;&emsp;allowableWeight|核定载质量||false|number||
|&emsp;&emsp;engineNumber|发动机编号||false|string||
|&emsp;&emsp;expirationDate|检验有效期,格式:yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;mandatoryScrap|国家强制报废日期,格式:yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;outsideDimensions|外廓尺寸||false|string||
|&emsp;&emsp;overallQuality|整备质量||false|number||
|&emsp;&emsp;picture|图片信息||false|string||
|&emsp;&emsp;registrationDate|注册时间,格式:yyyy-MM-dd HH:mm:ss||false|string||
|&emsp;&emsp;transportCertificateNumber|行驶证号||false|string||
|&emsp;&emsp;validityPeriod|行驶证有效期,格式:yyyy-MM-dd HH:mm:ss||false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«车辆行驶证信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|车辆行驶证信息|车辆行驶证信息|
|&emsp;&emsp;allowableWeight|核定载质量|number||
|&emsp;&emsp;engineNumber|发动机编号|string||
|&emsp;&emsp;expirationDate|检验有效期,格式:yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;mandatoryScrap|国家强制报废日期,格式:yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;outsideDimensions|外廓尺寸|string||
|&emsp;&emsp;overallQuality|整备质量|number||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;registrationDate|注册时间,格式:yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;transportCertificateNumber|行驶证号|string||
|&emsp;&emsp;validityPeriod|行驶证有效期,格式:yyyy-MM-dd HH:mm:ss|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"allowableWeight": 0,
		"engineNumber": "",
		"expirationDate": "",
		"id": 0,
		"mandatoryScrap": "",
		"outsideDimensions": "",
		"overallQuality": 0,
		"picture": "",
		"registrationDate": "",
		"transportCertificateNumber": "",
		"validityPeriod": ""
	},
	"msg": ""
}
```


## 获取车辆车次信息


**接口地址**:`/manager/truck/{id}/transportTrips`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|车辆id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«车辆司机车次线路关联信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|车辆司机车次线路关联信息|
|&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;transportLine|线路信息|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;transportTrips|车次信息|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"driver": {
				"account": "",
				"age": 0,
				"agency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"id": 0,
				"mobile": "",
				"name": "",
				"picture": "",
				"truck": {
					"allowableLoad": 0,
					"allowableVolume": 0,
					"brand": "",
					"deviceGpsId": "",
					"driverName": "",
					"driverNum": 0,
					"id": 0,
					"licensePlate": "",
					"loadingRatio": 0,
					"picture": "",
					"runStatus": 0,
					"status": 0,
					"transportLineName": "",
					"truckLicenseId": 0,
					"truckTypeId": 0,
					"truckTypeName": "",
					"workStatus": 0
				},
				"userId": 0,
				"workDate": "",
				"workStatus": 0
			},
			"transportLine": {
				"cost": 0,
				"created": 0,
				"distance": 0,
				"endOrganId": 0,
				"endOrganName": "",
				"extra": "",
				"id": 0,
				"name": "",
				"number": "",
				"startOrganId": 0,
				"startOrganName": "",
				"time": 0,
				"type": 0,
				"updated": 0
			},
			"transportTrips": {
				"arriveTime": 0,
				"departureTime": 0,
				"estimatedTime": 0,
				"id": 0,
				"name": "",
				"period": 0,
				"periodName": "",
				"transportLine": {
					"cost": 0,
					"created": 0,
					"distance": 0,
					"endOrganId": 0,
					"endOrganName": "",
					"extra": "",
					"id": 0,
					"name": "",
					"number": "",
					"startOrganId": 0,
					"startOrganName": "",
					"time": 0,
					"type": 0,
					"updated": 0
				},
				"truckDrivers": [
					{
						"driver": {
							"account": "",
							"age": 0,
							"agency": {
								"id": 0,
								"name": "",
								"subAgencies": [
									{
										"id": 0,
										"name": "",
										"subAgencies": [
											{}
										],
										"type": 0
									}
								],
								"type": 0
							},
							"id": 0,
							"mobile": "",
							"name": "",
							"picture": "",
							"truck": {
								"allowableLoad": 0,
								"allowableVolume": 0,
								"brand": "",
								"deviceGpsId": "",
								"driverName": "",
								"driverNum": 0,
								"id": 0,
								"licensePlate": "",
								"loadingRatio": 0,
								"picture": "",
								"runStatus": 0,
								"status": 0,
								"transportLineName": "",
								"truckLicenseId": 0,
								"truckTypeId": 0,
								"truckTypeName": "",
								"workStatus": 0
							},
							"userId": 0,
							"workDate": "",
							"workStatus": 0
						},
						"truck": {
							"allowableLoad": 0,
							"allowableVolume": 0,
							"brand": "",
							"deviceGpsId": "",
							"driverName": "",
							"driverNum": 0,
							"id": 0,
							"licensePlate": "",
							"loadingRatio": 0,
							"picture": "",
							"runStatus": 0,
							"status": 0,
							"transportLineName": "",
							"truckLicenseId": 0,
							"truckTypeId": 0,
							"truckTypeName": "",
							"workStatus": 0
						}
					}
				]
			},
			"truck": {
				"allowableLoad": 0,
				"allowableVolume": 0,
				"brand": "",
				"deviceGpsId": "",
				"driverName": "",
				"driverNum": 0,
				"id": 0,
				"licensePlate": "",
				"loadingRatio": 0,
				"picture": "",
				"runStatus": 0,
				"status": 0,
				"transportLineName": "",
				"truckLicenseId": 0,
				"truckTypeId": 0,
				"truckTypeName": "",
				"workStatus": 0
			}
		}
	],
	"msg": ""
}
```


## 获取未绑定车辆的司机


**接口地址**:`/manager/unBindingDrivers/`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«司机基本信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|司机基本信息|
|&emsp;&emsp;account|工号|string||
|&emsp;&emsp;age|年龄|integer(int32)||
|&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;id|司机ID|integer(int64)||
|&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;userId|用户ID|integer(int64)||
|&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"account": "",
			"age": 0,
			"agency": {
				"id": 0,
				"name": "",
				"subAgencies": [
					{
						"id": 0,
						"name": "",
						"subAgencies": [
							{}
						],
						"type": 0
					}
				],
				"type": 0
			},
			"id": 0,
			"mobile": "",
			"name": "",
			"picture": "",
			"truck": {
				"allowableLoad": 0,
				"allowableVolume": 0,
				"brand": "",
				"deviceGpsId": "",
				"driverName": "",
				"driverNum": 0,
				"id": 0,
				"licensePlate": "",
				"loadingRatio": 0,
				"picture": "",
				"runStatus": 0,
				"status": 0,
				"transportLineName": "",
				"truckLicenseId": 0,
				"truckTypeId": 0,
				"truckTypeName": "",
				"workStatus": 0
			},
			"userId": 0,
			"workDate": "",
			"workStatus": 0
		}
	],
	"msg": ""
}
```


## 获取已经停用的车辆


**接口地址**:`/manager/unWorkingTrucks`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«车辆信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|车辆信息|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;loadingRatio|满载系数|number(double)||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer(int32)||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer(int64)||
|&emsp;&emsp;truckTypeId|车辆类型Id|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"allowableLoad": 0,
			"allowableVolume": 0,
			"brand": "",
			"deviceGpsId": "",
			"driverName": "",
			"driverNum": 0,
			"id": 0,
			"licensePlate": "",
			"loadingRatio": 0,
			"picture": "",
			"runStatus": 0,
			"status": 0,
			"transportLineName": "",
			"truckLicenseId": 0,
			"truckTypeId": 0,
			"truckTypeName": "",
			"workStatus": 0
		}
	],
	"msg": ""
}
```


## 获取已经启用的车辆


**接口地址**:`/manager/workingTrucks`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«车辆信息»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|车辆信息|
|&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;loadingRatio|满载系数|number(double)||
|&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer(int32)||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer(int64)||
|&emsp;&emsp;truckTypeId|车辆类型Id|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"allowableLoad": 0,
			"allowableVolume": 0,
			"brand": "",
			"deviceGpsId": "",
			"driverName": "",
			"driverNum": 0,
			"id": 0,
			"licensePlate": "",
			"loadingRatio": 0,
			"picture": "",
			"runStatus": 0,
			"status": 0,
			"transportLineName": "",
			"truckLicenseId": 0,
			"truckTypeId": 0,
			"truckTypeName": "",
			"workStatus": 0
		}
	],
	"msg": ""
}
```


# 运单相关


## 统计运单


**接口地址**:`/manager/transport-order-manager/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Map«int,long»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|object||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {},
	"msg": ""
}
```


## 获取运单分页数据


**接口地址**:`/manager/transport-order-manager/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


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
|vo|vo|body|true|TransportOrderQueryVO|TransportOrderQueryVO|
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
|200|OK|R«分页数据消息体«运单信息»»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«运单信息»|分页数据消息体«运单信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;created||string||
|&emsp;&emsp;&emsp;&emsp;currentAgencyId|当前所在机构id|integer||
|&emsp;&emsp;&emsp;&emsp;currentAgencyName|当前机构|string||
|&emsp;&emsp;&emsp;&emsp;endAgencyId|终点网点id|integer||
|&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;nextAgencyId|下一个机构id|integer||
|&emsp;&emsp;&emsp;&emsp;nextAgencyName|下一个机构|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;orderId|订单ID|integer||
|&emsp;&emsp;&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyId|起始网点id|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyName|开始机构|string||
|&emsp;&emsp;&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)|integer||
|&emsp;&emsp;&emsp;&emsp;statusText|运单状态|string||
|&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskTransports|运输信息|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualArrivalTime|实际到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualDepartureTime|实际发车时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|司机姓名，查询条件|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;drivers|司机列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgency|目的机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planArrivalTime|计划到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;planDepartureTime|计划发车时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remainingTime|剩余时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgency|起始机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineId|线路Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|线路名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderCount|运单数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrders|运单列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportTrips|车次|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;transportLine|完整的运输路线|string||
|&emsp;&emsp;&emsp;&emsp;updated||string||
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
				"created": "",
				"currentAgencyId": 0,
				"currentAgencyName": "",
				"endAgencyId": 0,
				"endAgencyName": "",
				"id": "",
				"nextAgencyId": 0,
				"nextAgencyName": "",
				"order": {},
				"orderId": 0,
				"schedulingStatus": 0,
				"startAgencyId": 0,
				"startAgencyName": "",
				"status": 0,
				"statusText": "",
				"taskDispatch": {},
				"taskPickup": {},
				"taskRejectionDispatch": {},
				"taskTransports": [
					{
						"actualArrivalTime": "",
						"actualDepartureTime": "",
						"assignedStatus": 0,
						"cargoPickUpPicture": "",
						"cargoPicture": "",
						"createTime": "",
						"deliverLatitude": "",
						"deliverLongitude": "",
						"deliverPicture": "",
						"deliveryLatitude": "",
						"deliveryLongitude": "",
						"driverName": "",
						"drivers": [
							{
								"account": "",
								"age": 0,
								"agency": {
									"id": 0,
									"name": "",
									"subAgencies": [
										{
											"id": 0,
											"name": "",
											"subAgencies": [
												{}
											],
											"type": 0
										}
									],
									"type": 0
								},
								"avatar": "",
								"createTime": "",
								"creator": {},
								"email": "",
								"mobile": "",
								"name": "",
								"password": "",
								"roleNames": [],
								"station": 0,
								"stationName": "",
								"status": 0,
								"userId": 0,
								"workDate": "",
								"workNumber": "",
								"workStatus": 0
							}
						],
						"endAgency": {
							"id": 0,
							"name": "",
							"subAgencies": [
								{
									"id": 0,
									"name": "",
									"subAgencies": [
										{}
									],
									"type": 0
								}
							],
							"type": 0
						},
						"id": 0,
						"loadingStatus": 0,
						"planArrivalTime": "",
						"planDepartureTime": "",
						"remainingTime": "",
						"startAgency": {
							"id": 0,
							"name": "",
							"subAgencies": [
								{
									"id": 0,
									"name": "",
									"subAgencies": [
										{}
									],
									"type": 0
								}
							],
							"type": 0
						},
						"status": 0,
						"transportCertificate": "",
						"transportLineId": 0,
						"transportLineName": "",
						"transportOrderCount": 0,
						"transportOrders": [
							{}
						],
						"transportTrips": {
							"arriveTime": 0,
							"departureTime": 0,
							"estimatedTime": 0,
							"id": 0,
							"name": "",
							"period": 0,
							"periodName": "",
							"transportLine": {
								"cost": 0,
								"created": 0,
								"distance": 0,
								"endOrganId": 0,
								"endOrganName": "",
								"extra": "",
								"id": 0,
								"name": "",
								"number": "",
								"startOrganId": 0,
								"startOrganName": "",
								"time": 0,
								"type": 0,
								"updated": 0
							},
							"truckDrivers": [
								{
									"driver": {
										"account": "",
										"age": 0,
										"agency": {
											"id": 0,
											"name": "",
											"subAgencies": [
												{
													"id": 0,
													"name": "",
													"subAgencies": [
														{}
													],
													"type": 0
												}
											],
											"type": 0
										},
										"id": 0,
										"mobile": "",
										"name": "",
										"picture": "",
										"truck": {
											"allowableLoad": 0,
											"allowableVolume": 0,
											"brand": "",
											"deviceGpsId": "",
											"driverName": "",
											"driverNum": 0,
											"id": 0,
											"licensePlate": "",
											"loadingRatio": 0,
											"picture": "",
											"runStatus": 0,
											"status": 0,
											"transportLineName": "",
											"truckLicenseId": 0,
											"truckTypeId": 0,
											"truckTypeName": "",
											"workStatus": 0
										},
										"userId": 0,
										"workDate": "",
										"workStatus": 0
									},
									"truck": {
										"allowableLoad": 0,
										"allowableVolume": 0,
										"brand": "",
										"deviceGpsId": "",
										"driverName": "",
										"driverNum": 0,
										"id": 0,
										"licensePlate": "",
										"loadingRatio": 0,
										"picture": "",
										"runStatus": 0,
										"status": 0,
										"transportLineName": "",
										"truckLicenseId": 0,
										"truckTypeId": 0,
										"truckTypeName": "",
										"workStatus": 0
									}
								}
							]
						},
						"truck": {
							"allowableLoad": 0,
							"allowableVolume": 0,
							"brand": "",
							"deviceGpsId": "",
							"driverName": "",
							"driverNum": 0,
							"id": 0,
							"licensePlate": "",
							"loadingRatio": 0,
							"picture": "",
							"runStatus": 0,
							"status": 0,
							"transportLineName": "",
							"truckLicenseId": 0,
							"truckTypeId": 0,
							"truckTypeName": "",
							"workStatus": 0
						},
						"updated": ""
					}
				],
				"totalVolume": 0,
				"totalWeight": 0,
				"transportLine": "",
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


## 获取运单轨迹详情


**接口地址**:`/manager/transport-order-manager/track/{id}`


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
|200|OK|R«TrackVO»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|TrackVO|TrackVO|
|&emsp;&emsp;created||integer(int64)||
|&emsp;&emsp;distance||number(double)||
|&emsp;&emsp;lastPoint||MarkerPointVO|MarkerPointVO|
|&emsp;&emsp;&emsp;&emsp;lat|纬度|number||
|&emsp;&emsp;&emsp;&emsp;lng|精度|number||
|&emsp;&emsp;pointList||array|MarkerPointVO|
|&emsp;&emsp;&emsp;&emsp;lat|纬度|number||
|&emsp;&emsp;&emsp;&emsp;lng|精度|number||
|&emsp;&emsp;status|轨迹状态，4 COMPLETE, 3 COURIER, 2 DRIVER, 1 NEW|integer(int32)||
|&emsp;&emsp;transportOrderId||string||
|&emsp;&emsp;updated||integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"created": 0,
		"distance": 0,
		"lastPoint": {
			"lat": 0,
			"lng": 0
		},
		"pointList": [
			{
				"lat": 0,
				"lng": 0
			}
		],
		"status": 0,
		"transportOrderId": "",
		"updated": 0
	},
	"msg": ""
}
```


## 获取运单详情


**接口地址**:`/manager/transport-order-manager/{id}`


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
|200|OK|R«运单信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|运单信息|运单信息|
|&emsp;&emsp;created||string(date-time)||
|&emsp;&emsp;currentAgencyId|当前所在机构id|integer(int64)||
|&emsp;&emsp;currentAgencyName|当前机构|string||
|&emsp;&emsp;endAgencyId|终点网点id|integer(int64)||
|&emsp;&emsp;endAgencyName|结束机构|string||
|&emsp;&emsp;id|id|string||
|&emsp;&emsp;nextAgencyId|下一个机构id|integer(int64)||
|&emsp;&emsp;nextAgencyName|下一个机构|string||
|&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;orderId|订单ID|integer(int64)||
|&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)|integer(int32)||
|&emsp;&emsp;startAgencyId|起始网点id|integer(int64)||
|&emsp;&emsp;startAgencyName|开始机构|string||
|&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)|integer(int32)||
|&emsp;&emsp;statusText|运单状态|string||
|&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;taskTransports|运输信息|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;actualArrivalTime|实际到达时间|string||
|&emsp;&emsp;&emsp;&emsp;actualDepartureTime|实际发车时间|string||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;&emsp;&emsp;driverName|司机姓名，查询条件|string||
|&emsp;&emsp;&emsp;&emsp;drivers|司机列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;endAgency|目的机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)|integer||
|&emsp;&emsp;&emsp;&emsp;planArrivalTime|计划到达时间|string||
|&emsp;&emsp;&emsp;&emsp;planDepartureTime|计划发车时间|string||
|&emsp;&emsp;&emsp;&emsp;remainingTime|剩余时间|string||
|&emsp;&emsp;&emsp;&emsp;startAgency|起始机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;&emsp;&emsp;transportLineId|线路Id|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|线路名称|string||
|&emsp;&emsp;&emsp;&emsp;transportOrderCount|运单数量|integer||
|&emsp;&emsp;&emsp;&emsp;transportOrders|运单列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;transportTrips|车次|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;transportLine|完整的运输路线|string||
|&emsp;&emsp;updated||string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"created": "",
		"currentAgencyId": 0,
		"currentAgencyName": "",
		"endAgencyId": 0,
		"endAgencyName": "",
		"id": "",
		"nextAgencyId": 0,
		"nextAgencyName": "",
		"order": {},
		"orderId": 0,
		"schedulingStatus": 0,
		"startAgencyId": 0,
		"startAgencyName": "",
		"status": 0,
		"statusText": "",
		"taskDispatch": {},
		"taskPickup": {},
		"taskRejectionDispatch": {},
		"taskTransports": [
			{
				"actualArrivalTime": "",
				"actualDepartureTime": "",
				"assignedStatus": 0,
				"cargoPickUpPicture": "",
				"cargoPicture": "",
				"createTime": "",
				"deliverLatitude": "",
				"deliverLongitude": "",
				"deliverPicture": "",
				"deliveryLatitude": "",
				"deliveryLongitude": "",
				"driverName": "",
				"drivers": [
					{
						"account": "",
						"age": 0,
						"agency": {
							"id": 0,
							"name": "",
							"subAgencies": [
								{
									"id": 0,
									"name": "",
									"subAgencies": [
										{}
									],
									"type": 0
								}
							],
							"type": 0
						},
						"avatar": "",
						"createTime": "",
						"creator": {},
						"email": "",
						"mobile": "",
						"name": "",
						"password": "",
						"roleNames": [],
						"station": 0,
						"stationName": "",
						"status": 0,
						"userId": 0,
						"workDate": "",
						"workNumber": "",
						"workStatus": 0
					}
				],
				"endAgency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"id": 0,
				"loadingStatus": 0,
				"planArrivalTime": "",
				"planDepartureTime": "",
				"remainingTime": "",
				"startAgency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"status": 0,
				"transportCertificate": "",
				"transportLineId": 0,
				"transportLineName": "",
				"transportOrderCount": 0,
				"transportOrders": [
					{}
				],
				"transportTrips": {
					"arriveTime": 0,
					"departureTime": 0,
					"estimatedTime": 0,
					"id": 0,
					"name": "",
					"period": 0,
					"periodName": "",
					"transportLine": {
						"cost": 0,
						"created": 0,
						"distance": 0,
						"endOrganId": 0,
						"endOrganName": "",
						"extra": "",
						"id": 0,
						"name": "",
						"number": "",
						"startOrganId": 0,
						"startOrganName": "",
						"time": 0,
						"type": 0,
						"updated": 0
					},
					"truckDrivers": [
						{
							"driver": {
								"account": "",
								"age": 0,
								"agency": {
									"id": 0,
									"name": "",
									"subAgencies": [
										{
											"id": 0,
											"name": "",
											"subAgencies": [
												{}
											],
											"type": 0
										}
									],
									"type": 0
								},
								"id": 0,
								"mobile": "",
								"name": "",
								"picture": "",
								"truck": {
									"allowableLoad": 0,
									"allowableVolume": 0,
									"brand": "",
									"deviceGpsId": "",
									"driverName": "",
									"driverNum": 0,
									"id": 0,
									"licensePlate": "",
									"loadingRatio": 0,
									"picture": "",
									"runStatus": 0,
									"status": 0,
									"transportLineName": "",
									"truckLicenseId": 0,
									"truckTypeId": 0,
									"truckTypeName": "",
									"workStatus": 0
								},
								"userId": 0,
								"workDate": "",
								"workStatus": 0
							},
							"truck": {
								"allowableLoad": 0,
								"allowableVolume": 0,
								"brand": "",
								"deviceGpsId": "",
								"driverName": "",
								"driverNum": 0,
								"id": 0,
								"licensePlate": "",
								"loadingRatio": 0,
								"picture": "",
								"runStatus": 0,
								"status": 0,
								"transportLineName": "",
								"truckLicenseId": 0,
								"truckTypeId": 0,
								"truckTypeName": "",
								"workStatus": 0
							}
						}
					]
				},
				"truck": {
					"allowableLoad": 0,
					"allowableVolume": 0,
					"brand": "",
					"deviceGpsId": "",
					"driverName": "",
					"driverNum": 0,
					"id": 0,
					"licensePlate": "",
					"loadingRatio": 0,
					"picture": "",
					"runStatus": 0,
					"status": 0,
					"transportLineName": "",
					"truckLicenseId": 0,
					"truckTypeId": 0,
					"truckTypeName": "",
					"workStatus": 0
				},
				"updated": ""
			}
		],
		"totalVolume": 0,
		"totalWeight": 0,
		"transportLine": "",
		"updated": ""
	},
	"msg": ""
}
```


# 运费管理


## 运费模板列表


**接口地址**:`/manager/carriages`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«CarriageVO»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|CarriageVO|
|&emsp;&emsp;associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽|array|string|
|&emsp;&emsp;computeWeight|计算重量|number(double)||
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;expense|运费|number(double)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;id|主键|integer(int64)||
|&emsp;&emsp;lightThrowingCoefficient|轻抛系数|integer(int32)||
|&emsp;&emsp;templateType|模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省|integer(int32)||
|&emsp;&emsp;transportType|运送类型：1-普快，2-特快|integer(int32)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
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
	],
	"msg": ""
}
```


## 新增-修改运费模板


**接口地址**:`/manager/carriages`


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
|200|OK|R«CarriageVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|CarriageVO|CarriageVO|
|&emsp;&emsp;associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽|array|string|
|&emsp;&emsp;computeWeight|计算重量|number(double)||
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;expense|运费|number(double)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;id|主键|integer(int64)||
|&emsp;&emsp;lightThrowingCoefficient|轻抛系数|integer(int32)||
|&emsp;&emsp;templateType|模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省|integer(int32)||
|&emsp;&emsp;transportType|运送类型：1-普快，2-特快|integer(int32)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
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
	},
	"msg": ""
}
```


## 删除运费模板


**接口地址**:`/manager/carriages/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运费模板id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«CarriageVO»|
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|CarriageVO|CarriageVO|
|&emsp;&emsp;associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽|array|string|
|&emsp;&emsp;computeWeight|计算重量|number(double)||
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;expense|运费|number(double)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;id|主键|integer(int64)||
|&emsp;&emsp;lightThrowingCoefficient|轻抛系数|integer(int32)||
|&emsp;&emsp;templateType|模板类型：1-同城寄，2-省内寄，3-经济区互寄，4-跨省|integer(int32)||
|&emsp;&emsp;transportType|运送类型：1-普快，2-特快|integer(int32)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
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
	},
	"msg": ""
}
```


# 运输任务


## 手动调整 发车前调整车次 车辆 司机


**接口地址**:`/manager/transport-task-manager/adjust/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "driverId": [],
  "id": 0,
  "transportTripsId": 0,
  "truckId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运输任务id|path|true|integer(int64)||
|vo|vo|body|true|手动调整运输任务|手动调整运输任务|
|&emsp;&emsp;driverId|司机Id||false|array|integer|
|&emsp;&emsp;id|运输任务Id||false|integer(int64)||
|&emsp;&emsp;transportTripsId|车次Id||false|integer(int64)||
|&emsp;&emsp;truckId|车辆Id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«运输任务信息»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|运输任务信息|运输任务信息|
|&emsp;&emsp;actualArrivalTime|实际到达时间|string(date-time)||
|&emsp;&emsp;actualDepartureTime|实际发车时间|string(date-time)||
|&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer(int32)||
|&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;createTime|任务创建时间|string(date-time)||
|&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;driverName|司机姓名，查询条件|string||
|&emsp;&emsp;drivers|司机列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;endAgency|目的机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)|integer(int32)||
|&emsp;&emsp;planArrivalTime|计划到达时间|string(date-time)||
|&emsp;&emsp;planDepartureTime|计划发车时间|string(date-time)||
|&emsp;&emsp;remainingTime|剩余时间|string||
|&emsp;&emsp;startAgency|起始机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer(int32)||
|&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;transportLineId|线路Id|integer(int64)||
|&emsp;&emsp;transportLineName|线路名称|string||
|&emsp;&emsp;transportOrderCount|运单数量|integer(int32)||
|&emsp;&emsp;transportOrders|运单列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;created||string||
|&emsp;&emsp;&emsp;&emsp;currentAgencyId|当前所在机构id|integer||
|&emsp;&emsp;&emsp;&emsp;currentAgencyName|当前机构|string||
|&emsp;&emsp;&emsp;&emsp;endAgencyId|终点网点id|integer||
|&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;nextAgencyId|下一个机构id|integer||
|&emsp;&emsp;&emsp;&emsp;nextAgencyName|下一个机构|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;orderId|订单ID|integer||
|&emsp;&emsp;&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyId|起始网点id|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyName|开始机构|string||
|&emsp;&emsp;&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)|integer||
|&emsp;&emsp;&emsp;&emsp;statusText|运单状态|string||
|&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskTransports|运输信息|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;transportLine|完整的运输路线|string||
|&emsp;&emsp;&emsp;&emsp;updated||string||
|&emsp;&emsp;transportTrips|车次|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"actualArrivalTime": "",
		"actualDepartureTime": "",
		"assignedStatus": 0,
		"cargoPickUpPicture": "",
		"cargoPicture": "",
		"createTime": "",
		"deliverLatitude": "",
		"deliverLongitude": "",
		"deliverPicture": "",
		"deliveryLatitude": "",
		"deliveryLongitude": "",
		"driverName": "",
		"drivers": [
			{
				"account": "",
				"age": 0,
				"agency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"avatar": "",
				"createTime": "",
				"creator": {},
				"email": "",
				"mobile": "",
				"name": "",
				"password": "",
				"roleNames": [],
				"station": 0,
				"stationName": "",
				"status": 0,
				"userId": 0,
				"workDate": "",
				"workNumber": "",
				"workStatus": 0
			}
		],
		"endAgency": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"id": 0,
		"loadingStatus": 0,
		"planArrivalTime": "",
		"planDepartureTime": "",
		"remainingTime": "",
		"startAgency": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"status": 0,
		"transportCertificate": "",
		"transportLineId": 0,
		"transportLineName": "",
		"transportOrderCount": 0,
		"transportOrders": [
			{}
		],
		"transportTrips": {
			"arriveTime": 0,
			"departureTime": 0,
			"estimatedTime": 0,
			"id": 0,
			"name": "",
			"period": 0,
			"periodName": "",
			"transportLine": {
				"cost": 0,
				"created": 0,
				"distance": 0,
				"endOrganId": 0,
				"endOrganName": "",
				"extra": "",
				"id": 0,
				"name": "",
				"number": "",
				"startOrganId": 0,
				"startOrganName": "",
				"time": 0,
				"type": 0,
				"updated": 0
			},
			"truckDrivers": [
				{
					"driver": {
						"account": "",
						"age": 0,
						"agency": {
							"id": 0,
							"name": "",
							"subAgencies": [
								{
									"id": 0,
									"name": "",
									"subAgencies": [
										{}
									],
									"type": 0
								}
							],
							"type": 0
						},
						"id": 0,
						"mobile": "",
						"name": "",
						"picture": "",
						"truck": {
							"allowableLoad": 0,
							"allowableVolume": 0,
							"brand": "",
							"deviceGpsId": "",
							"driverName": "",
							"driverNum": 0,
							"id": 0,
							"licensePlate": "",
							"loadingRatio": 0,
							"picture": "",
							"runStatus": 0,
							"status": 0,
							"transportLineName": "",
							"truckLicenseId": 0,
							"truckTypeId": 0,
							"truckTypeName": "",
							"workStatus": 0
						},
						"userId": 0,
						"workDate": "",
						"workStatus": 0
					},
					"truck": {
						"allowableLoad": 0,
						"allowableVolume": 0,
						"brand": "",
						"deviceGpsId": "",
						"driverName": "",
						"driverNum": 0,
						"id": 0,
						"licensePlate": "",
						"loadingRatio": 0,
						"picture": "",
						"runStatus": 0,
						"status": 0,
						"transportLineName": "",
						"truckLicenseId": 0,
						"truckTypeId": 0,
						"truckTypeName": "",
						"workStatus": 0
					}
				}
			]
		},
		"truck": {
			"allowableLoad": 0,
			"allowableVolume": 0,
			"brand": "",
			"deviceGpsId": "",
			"driverName": "",
			"driverNum": 0,
			"id": 0,
			"licensePlate": "",
			"loadingRatio": 0,
			"picture": "",
			"runStatus": 0,
			"status": 0,
			"transportLineName": "",
			"truckLicenseId": 0,
			"truckTypeId": 0,
			"truckTypeName": "",
			"workStatus": 0
		},
		"updated": ""
	},
	"msg": ""
}
```


## 空车取消运输任务


**接口地址**:`/manager/transport-task-manager/cancel/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运输任务id|path|true|integer(int64)||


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


## 统计运输任务


**接口地址**:`/manager/transport-task-manager/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Map«int,long»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|object||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {},
	"msg": ""
}
```


## 获取运输任务分页数据


**接口地址**:`/manager/transport-task-manager/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "assignedStatus": 0,
  "endAgencyId": 0,
  "id": 0,
  "licensePlate": "",
  "loadingStatus": 0,
  "page": 0,
  "pageSize": 0,
  "planArrivalTime": "",
  "startAgencyId": 0,
  "status": 0,
  "truckId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|TaskTransportQueryVO|TaskTransportQueryVO|
|&emsp;&emsp;assignedStatus|任务分配状态(1未分配2已分配3待人工分配)||false|integer(int32)||
|&emsp;&emsp;endAgencyId|目的机构id||false|integer(int64)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;licensePlate|车牌号码||false|string||
|&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)||false|integer(int32)||
|&emsp;&emsp;page|页码||false|integer(int32)||
|&emsp;&emsp;pageSize|页尺寸||false|integer(int32)||
|&emsp;&emsp;planArrivalTime|计划到达时间||false|string(date-time)||
|&emsp;&emsp;startAgencyId|起始机构id||false|integer(int64)||
|&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消||false|integer(int32)||
|&emsp;&emsp;truckId|车辆id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«运输任务信息»»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«运输任务信息»|分页数据消息体«运输任务信息»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;actualArrivalTime|实际到达时间|string||
|&emsp;&emsp;&emsp;&emsp;actualDepartureTime|实际发车时间|string||
|&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;&emsp;&emsp;driverName|司机姓名，查询条件|string||
|&emsp;&emsp;&emsp;&emsp;drivers|司机列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;endAgency|目的机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)|integer||
|&emsp;&emsp;&emsp;&emsp;planArrivalTime|计划到达时间|string||
|&emsp;&emsp;&emsp;&emsp;planDepartureTime|计划发车时间|string||
|&emsp;&emsp;&emsp;&emsp;remainingTime|剩余时间|string||
|&emsp;&emsp;&emsp;&emsp;startAgency|起始机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;&emsp;&emsp;transportLineId|线路Id|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|线路名称|string||
|&emsp;&emsp;&emsp;&emsp;transportOrderCount|运单数量|integer||
|&emsp;&emsp;&emsp;&emsp;transportOrders|运单列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created||string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;currentAgencyId|当前所在机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;currentAgencyName|当前机构|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgencyId|终点网点id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;nextAgencyId|下一个机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;nextAgencyName|下一个机构|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderId|订单ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgencyId|起始网点id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startAgencyName|开始机构|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;statusText|运单状态|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskTransports|运输信息|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|完整的运输路线|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated||string||
|&emsp;&emsp;&emsp;&emsp;transportTrips|车次|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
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
				"assignedStatus": 0,
				"cargoPickUpPicture": "",
				"cargoPicture": "",
				"createTime": "",
				"deliverLatitude": "",
				"deliverLongitude": "",
				"deliverPicture": "",
				"deliveryLatitude": "",
				"deliveryLongitude": "",
				"driverName": "",
				"drivers": [
					{
						"account": "",
						"age": 0,
						"agency": {
							"id": 0,
							"name": "",
							"subAgencies": [
								{
									"id": 0,
									"name": "",
									"subAgencies": [
										{}
									],
									"type": 0
								}
							],
							"type": 0
						},
						"avatar": "",
						"createTime": "",
						"creator": {},
						"email": "",
						"mobile": "",
						"name": "",
						"password": "",
						"roleNames": [],
						"station": 0,
						"stationName": "",
						"status": 0,
						"userId": 0,
						"workDate": "",
						"workNumber": "",
						"workStatus": 0
					}
				],
				"endAgency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"id": 0,
				"loadingStatus": 0,
				"planArrivalTime": "",
				"planDepartureTime": "",
				"remainingTime": "",
				"startAgency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"status": 0,
				"transportCertificate": "",
				"transportLineId": 0,
				"transportLineName": "",
				"transportOrderCount": 0,
				"transportOrders": [
					{}
				],
				"transportTrips": {
					"arriveTime": 0,
					"departureTime": 0,
					"estimatedTime": 0,
					"id": 0,
					"name": "",
					"period": 0,
					"periodName": "",
					"transportLine": {
						"cost": 0,
						"created": 0,
						"distance": 0,
						"endOrganId": 0,
						"endOrganName": "",
						"extra": "",
						"id": 0,
						"name": "",
						"number": "",
						"startOrganId": 0,
						"startOrganName": "",
						"time": 0,
						"type": 0,
						"updated": 0
					},
					"truckDrivers": [
						{
							"driver": {
								"account": "",
								"age": 0,
								"agency": {
									"id": 0,
									"name": "",
									"subAgencies": [
										{
											"id": 0,
											"name": "",
											"subAgencies": [
												{}
											],
											"type": 0
										}
									],
									"type": 0
								},
								"id": 0,
								"mobile": "",
								"name": "",
								"picture": "",
								"truck": {
									"allowableLoad": 0,
									"allowableVolume": 0,
									"brand": "",
									"deviceGpsId": "",
									"driverName": "",
									"driverNum": 0,
									"id": 0,
									"licensePlate": "",
									"loadingRatio": 0,
									"picture": "",
									"runStatus": 0,
									"status": 0,
									"transportLineName": "",
									"truckLicenseId": 0,
									"truckTypeId": 0,
									"truckTypeName": "",
									"workStatus": 0
								},
								"userId": 0,
								"workDate": "",
								"workStatus": 0
							},
							"truck": {
								"allowableLoad": 0,
								"allowableVolume": 0,
								"brand": "",
								"deviceGpsId": "",
								"driverName": "",
								"driverNum": 0,
								"id": 0,
								"licensePlate": "",
								"loadingRatio": 0,
								"picture": "",
								"runStatus": 0,
								"status": 0,
								"transportLineName": "",
								"truckLicenseId": 0,
								"truckTypeId": 0,
								"truckTypeName": "",
								"workStatus": 0
							}
						}
					]
				},
				"truck": {
					"allowableLoad": 0,
					"allowableVolume": 0,
					"brand": "",
					"deviceGpsId": "",
					"driverName": "",
					"driverNum": 0,
					"id": 0,
					"licensePlate": "",
					"loadingRatio": 0,
					"picture": "",
					"runStatus": 0,
					"status": 0,
					"transportLineName": "",
					"truckLicenseId": 0,
					"truckTypeId": 0,
					"truckTypeName": "",
					"workStatus": 0
				},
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


## 获取运输任务坐标


**接口地址**:`/manager/transport-task-manager/point/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运输任务id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«Set«位置打点»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|位置打点|
|&emsp;&emsp;markerPoint|坐标|MarkerPoint|MarkerPoint|
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|精度|string||
|&emsp;&emsp;name|名称|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"markerPoint": {
				"lat": "",
				"lng": ""
			},
			"name": ""
		}
	],
	"msg": ""
}
```


## 获取运输任务详情


**接口地址**:`/manager/transport-task-manager/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|运输任务id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«运输任务信息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|运输任务信息|运输任务信息|
|&emsp;&emsp;actualArrivalTime|实际到达时间|string(date-time)||
|&emsp;&emsp;actualDepartureTime|实际发车时间|string(date-time)||
|&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer(int32)||
|&emsp;&emsp;cargoPickUpPicture|提货凭证|string||
|&emsp;&emsp;cargoPicture|货物照片|string||
|&emsp;&emsp;createTime|任务创建时间|string(date-time)||
|&emsp;&emsp;deliverLatitude|交付纬度|string||
|&emsp;&emsp;deliverLongitude|交付经度|string||
|&emsp;&emsp;deliverPicture|交付货物照片|string||
|&emsp;&emsp;deliveryLatitude|提货纬度|string||
|&emsp;&emsp;deliveryLongitude|提货经度|string||
|&emsp;&emsp;driverName|司机姓名，查询条件|string||
|&emsp;&emsp;drivers|司机列表|array|用户信息|
|&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;endAgency|目的机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;loadingStatus|满载状态(1.半载2.满载3.空载)|integer(int32)||
|&emsp;&emsp;planArrivalTime|计划到达时间|string(date-time)||
|&emsp;&emsp;planDepartureTime|计划发车时间|string(date-time)||
|&emsp;&emsp;remainingTime|剩余时间|string||
|&emsp;&emsp;startAgency|起始机构|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;status|任务状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消|integer(int32)||
|&emsp;&emsp;transportCertificate|运回单凭证|string||
|&emsp;&emsp;transportLineId|线路Id|integer(int64)||
|&emsp;&emsp;transportLineName|线路名称|string||
|&emsp;&emsp;transportOrderCount|运单数量|integer(int32)||
|&emsp;&emsp;transportOrders|运单列表|array|运单信息|
|&emsp;&emsp;&emsp;&emsp;created||string||
|&emsp;&emsp;&emsp;&emsp;currentAgencyId|当前所在机构id|integer||
|&emsp;&emsp;&emsp;&emsp;currentAgencyName|当前机构|string||
|&emsp;&emsp;&emsp;&emsp;endAgencyId|终点网点id|integer||
|&emsp;&emsp;&emsp;&emsp;endAgencyName|结束机构|string||
|&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;nextAgencyId|下一个机构id|integer||
|&emsp;&emsp;&emsp;&emsp;nextAgencyName|下一个机构|string||
|&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;orderId|订单ID|integer||
|&emsp;&emsp;&emsp;&emsp;schedulingStatus|调度状态调度状态(1.待调度2.未匹配线路3.已调度)|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyId|起始网点id|integer||
|&emsp;&emsp;&emsp;&emsp;startAgencyName|开始机构|string||
|&emsp;&emsp;&emsp;&emsp;status|运单状态(1.新建 2.已装车，发往x转运中心 3.到达 4.到达终端网点)|integer||
|&emsp;&emsp;&emsp;&emsp;statusText|运单状态|string||
|&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualEndTime|实际完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;actualStartTime|实际开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|任务所属网点信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;assignedStatus|任务分配状态(2已分配3待人工分配)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cancelTime|取消时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;courier|快递员信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|员工账号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;avatar|头像|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|创建时间,格式: yyyy-MM-dd HH:mm:ss|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;creator|创建者信息|用户信息|用户信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;email|邮箱|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|员工姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;password|密码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;roleNames|角色信息|array|string|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;station|岗位 1为员工 2为快递员 3为司机|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;stationName|岗位名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|账号状态 0：禁用   1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workNumber|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|任务创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedEndTime|预计完成时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计开始时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;order|订单信息|订单信息|订单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;amount|金额|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mark|备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderCargoDTOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypes|车辆类型|array|车辆类型|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsTypes|货物类型列表|array|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureHigh|高|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureLong|长|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;measureWidth|宽|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;num|车型数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;quantity|货品数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|货品备注|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;unit|货物单位|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;volume|货品体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;weight|货品重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;orderType|订单类型，1为同城订单，2为城际订单|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentMethod|付款方式,1.预结2到付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;paymentStatus|付款状态,1.未付2已付|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pickupType|取件类型，1为网点自寄，2为上门取件|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverAddress|收件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCity|收件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverCounty|收件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverName|收件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverPhone|收件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;receiverProvince|收件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderAddress|发件人详细地址|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCity|发件人城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderCounty|发件人区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderName|发件人姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderPhone|发件人电话|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;senderProvince|发件人省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|订单状态: 22000已关闭,23000为待取件,23001为已取件，23002为网点自寄，23003为网点入库，23004为待装车，23005为运输中，23006为网点出库，23007为待派送，23008为派送中，23009为已签收，23010为拒收，230011为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskDispatch|派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskPickup|取件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskRejectionDispatch|拒收派件信息|取派件任务信息|取派件任务信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrder|运单信息|运单信息|运单信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportOrderPointVOS|运单信息流|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态，|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;page|页码|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;pageSize|页尺寸|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;signStatus|签收状态(1为已签收，2为拒收)|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|任务状态，1为新任务、2为已完成、3为已取消|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;taskType|任务类型，1为取件任务，2为派件任务|integer||
|&emsp;&emsp;&emsp;&emsp;taskTransports|运输信息|array|运输任务信息|
|&emsp;&emsp;&emsp;&emsp;totalVolume|货品总体积|number||
|&emsp;&emsp;&emsp;&emsp;totalWeight|货品总重量|number||
|&emsp;&emsp;&emsp;&emsp;transportLine|完整的运输路线|string||
|&emsp;&emsp;&emsp;&emsp;updated||string||
|&emsp;&emsp;transportTrips|车次|车次信息|车次信息|
|&emsp;&emsp;&emsp;&emsp;arriveTime|到达时间|integer||
|&emsp;&emsp;&emsp;&emsp;departureTime|发车时间|integer||
|&emsp;&emsp;&emsp;&emsp;estimatedTime|持续时间|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;name|车次名称|string||
|&emsp;&emsp;&emsp;&emsp;period|周期，1为天，2为周，3为月|integer||
|&emsp;&emsp;&emsp;&emsp;periodName|周期名称|string||
|&emsp;&emsp;&emsp;&emsp;transportLine|所属线路|线路信息|线路信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cost|成本|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;created|创建时间|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;distance|距离，单位：千米|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganId|终点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;number|编号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganId|起点机构id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;time|时间，单位：分钟|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;updated|修改时间|integer||
|&emsp;&emsp;&emsp;&emsp;truckDrivers|所选车辆和司机|array|车辆和司机关联信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driver|司机|司机基本信息|司机基本信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;account|工号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;age|年龄|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;agency|所属机构信息|机构简要信息|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|机构名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;subAgencies|子部门简要信息列表|array|机构简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;type|机构类型|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|司机ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mobile|手机号|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|司机姓名|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|使用车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;userId|用户ID|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workDate|工作日期|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0休息 1上班|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;truck|车辆|车辆信息|车辆信息|
|&emsp;&emsp;&emsp;&emsp;allowableLoad|准载重量|number||
|&emsp;&emsp;&emsp;&emsp;allowableVolume|准载体积|number||
|&emsp;&emsp;&emsp;&emsp;brand|品牌|string||
|&emsp;&emsp;&emsp;&emsp;deviceGpsId|GPS设备id|string||
|&emsp;&emsp;&emsp;&emsp;driverName|关联司机|string||
|&emsp;&emsp;&emsp;&emsp;driverNum|司机数量|integer||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;&emsp;&emsp;loadingRatio|满载系数|number||
|&emsp;&emsp;&emsp;&emsp;picture|图片信息|string||
|&emsp;&emsp;&emsp;&emsp;runStatus|运输状态 0：已到达 1：运输中|integer||
|&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
|&emsp;&emsp;&emsp;&emsp;transportLineName|关联线路|string||
|&emsp;&emsp;&emsp;&emsp;truckLicenseId|车辆行驶证信息id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeId|车辆类型Id|integer||
|&emsp;&emsp;&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;&emsp;&emsp;workStatus|工作状态 0：停用 1：启用|integer||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"actualArrivalTime": "",
		"actualDepartureTime": "",
		"assignedStatus": 0,
		"cargoPickUpPicture": "",
		"cargoPicture": "",
		"createTime": "",
		"deliverLatitude": "",
		"deliverLongitude": "",
		"deliverPicture": "",
		"deliveryLatitude": "",
		"deliveryLongitude": "",
		"driverName": "",
		"drivers": [
			{
				"account": "",
				"age": 0,
				"agency": {
					"id": 0,
					"name": "",
					"subAgencies": [
						{
							"id": 0,
							"name": "",
							"subAgencies": [
								{}
							],
							"type": 0
						}
					],
					"type": 0
				},
				"avatar": "",
				"createTime": "",
				"creator": {},
				"email": "",
				"mobile": "",
				"name": "",
				"password": "",
				"roleNames": [],
				"station": 0,
				"stationName": "",
				"status": 0,
				"userId": 0,
				"workDate": "",
				"workNumber": "",
				"workStatus": 0
			}
		],
		"endAgency": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"id": 0,
		"loadingStatus": 0,
		"planArrivalTime": "",
		"planDepartureTime": "",
		"remainingTime": "",
		"startAgency": {
			"id": 0,
			"name": "",
			"subAgencies": [
				{
					"id": 0,
					"name": "",
					"subAgencies": [
						{}
					],
					"type": 0
				}
			],
			"type": 0
		},
		"status": 0,
		"transportCertificate": "",
		"transportLineId": 0,
		"transportLineName": "",
		"transportOrderCount": 0,
		"transportOrders": [
			{}
		],
		"transportTrips": {
			"arriveTime": 0,
			"departureTime": 0,
			"estimatedTime": 0,
			"id": 0,
			"name": "",
			"period": 0,
			"periodName": "",
			"transportLine": {
				"cost": 0,
				"created": 0,
				"distance": 0,
				"endOrganId": 0,
				"endOrganName": "",
				"extra": "",
				"id": 0,
				"name": "",
				"number": "",
				"startOrganId": 0,
				"startOrganName": "",
				"time": 0,
				"type": 0,
				"updated": 0
			},
			"truckDrivers": [
				{
					"driver": {
						"account": "",
						"age": 0,
						"agency": {
							"id": 0,
							"name": "",
							"subAgencies": [
								{
									"id": 0,
									"name": "",
									"subAgencies": [
										{}
									],
									"type": 0
								}
							],
							"type": 0
						},
						"id": 0,
						"mobile": "",
						"name": "",
						"picture": "",
						"truck": {
							"allowableLoad": 0,
							"allowableVolume": 0,
							"brand": "",
							"deviceGpsId": "",
							"driverName": "",
							"driverNum": 0,
							"id": 0,
							"licensePlate": "",
							"loadingRatio": 0,
							"picture": "",
							"runStatus": 0,
							"status": 0,
							"transportLineName": "",
							"truckLicenseId": 0,
							"truckTypeId": 0,
							"truckTypeName": "",
							"workStatus": 0
						},
						"userId": 0,
						"workDate": "",
						"workStatus": 0
					},
					"truck": {
						"allowableLoad": 0,
						"allowableVolume": 0,
						"brand": "",
						"deviceGpsId": "",
						"driverName": "",
						"driverNum": 0,
						"id": 0,
						"licensePlate": "",
						"loadingRatio": 0,
						"picture": "",
						"runStatus": 0,
						"status": 0,
						"transportLineName": "",
						"truckLicenseId": 0,
						"truckTypeId": 0,
						"truckTypeName": "",
						"workStatus": 0
					}
				}
			]
		},
		"truck": {
			"allowableLoad": 0,
			"allowableVolume": 0,
			"brand": "",
			"deviceGpsId": "",
			"driverName": "",
			"driverNum": 0,
			"id": 0,
			"licensePlate": "",
			"loadingRatio": 0,
			"picture": "",
			"runStatus": 0,
			"status": 0,
			"transportLineName": "",
			"truckLicenseId": 0,
			"truckTypeId": 0,
			"truckTypeName": "",
			"workStatus": 0
		},
		"updated": ""
	},
	"msg": ""
}
```


# 鉴权服务


## 验证码


**接口地址**:`/manager/captcha`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`image/png`


**接口描述**:<p>验证码</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|key|key|query|true|string||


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


## 登录


**接口地址**:`/manager/login`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>登录</p>



**请求示例**:


```javascript
{
  "account": "",
  "code": "",
  "key": "",
  "password": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|login|login|body|true|LoginParamDTO|LoginParamDTO|
|&emsp;&emsp;account|||false|string||
|&emsp;&emsp;code|||false|string||
|&emsp;&emsp;key|||false|string||
|&emsp;&emsp;password|||false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«LoginDTO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|LoginDTO|LoginDTO|
|&emsp;&emsp;token||Token|Token|
|&emsp;&emsp;&emsp;&emsp;expire||integer||
|&emsp;&emsp;&emsp;&emsp;token||string||
|&emsp;&emsp;user||UserDTO|UserDTO|
|&emsp;&emsp;&emsp;&emsp;account||string||
|&emsp;&emsp;&emsp;&emsp;avatar||string||
|&emsp;&emsp;&emsp;&emsp;createUser||integer||
|&emsp;&emsp;&emsp;&emsp;email||string||
|&emsp;&emsp;&emsp;&emsp;id||integer||
|&emsp;&emsp;&emsp;&emsp;lastLoginTime||string||
|&emsp;&emsp;&emsp;&emsp;mobile||string||
|&emsp;&emsp;&emsp;&emsp;name||string||
|&emsp;&emsp;&emsp;&emsp;orgId||integer||
|&emsp;&emsp;&emsp;&emsp;orgName||string||
|&emsp;&emsp;&emsp;&emsp;roleNames||array|string|
|&emsp;&emsp;&emsp;&emsp;roles||array|integer|
|&emsp;&emsp;&emsp;&emsp;sex||Sex|Sex|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;code||string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;desc||string||
|&emsp;&emsp;&emsp;&emsp;stationId||integer||
|&emsp;&emsp;&emsp;&emsp;stationName||string||
|&emsp;&emsp;&emsp;&emsp;status||boolean||
|&emsp;&emsp;&emsp;&emsp;superior||integer||
|&emsp;&emsp;&emsp;&emsp;updateUser||integer||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"token": {
			"expire": 0,
			"token": ""
		},
		"user": {
			"account": "",
			"avatar": "",
			"createUser": 0,
			"email": "",
			"id": 0,
			"lastLoginTime": "",
			"mobile": "",
			"name": "",
			"orgId": 0,
			"orgName": "",
			"roleNames": [],
			"roles": [],
			"sex": {
				"code": "",
				"desc": ""
			},
			"stationId": 0,
			"stationName": "",
			"status": true,
			"superior": 0,
			"updateUser": 0
		}
	},
	"msg": ""
}
```


## 查询用户可用的所有菜单


**接口地址**:`/manager/menus`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>查询用户可用的所有菜单</p>



**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«List«MenuDTO»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|array|MenuDTO|
|&emsp;&emsp;alwaysShow||boolean||
|&emsp;&emsp;children||array|MenuDTO|
|&emsp;&emsp;component||string||
|&emsp;&emsp;hidden||boolean||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;meta||RouterMeta|RouterMeta|
|&emsp;&emsp;&emsp;&emsp;breadcrumb||boolean||
|&emsp;&emsp;&emsp;&emsp;icon||string||
|&emsp;&emsp;&emsp;&emsp;title||string||
|&emsp;&emsp;name||string||
|&emsp;&emsp;parentId||integer(int64)||
|&emsp;&emsp;path||string||
|&emsp;&emsp;redirect||string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": [
		{
			"alwaysShow": true,
			"children": [
				{
					"alwaysShow": true,
					"children": [
						{}
					],
					"component": "",
					"hidden": true,
					"id": 0,
					"meta": {
						"breadcrumb": true,
						"icon": "",
						"title": ""
					},
					"name": "",
					"parentId": 0,
					"path": "",
					"redirect": ""
				}
			],
			"component": "",
			"hidden": true,
			"id": 0,
			"meta": {
				"breadcrumb": true,
				"icon": "",
				"title": ""
			},
			"name": "",
			"parentId": 0,
			"path": "",
			"redirect": ""
		}
	],
	"msg": ""
}
```