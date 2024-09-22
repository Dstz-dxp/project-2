# 神领物流 - 车辆轨迹微服务接口文档


**简介**:神领物流 - 车辆轨迹微服务接口文档


**HOST**:sl-express-ms-track-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 轨迹管理


## 创建轨迹


**接口地址**:`/track`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>创建轨迹，会完成路线规划</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportOrderId|运单号|query|true|string||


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


## 完成轨迹


**接口地址**:`/track/complete`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p> 完成轨迹，修改为完成状态</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportOrderIds|运单号列表|query|true|array|string|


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


## 快递员上报位置


**接口地址**:`/track/upload/courier`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>快递员上报位置</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|lat|纬度|query|true|number(double)||
|lng|经度|query|true|number(double)||
|transportOrderIds|运单号列表|query|true|array|string|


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


## 车辆上报位置


**接口地址**:`/track/upload/truck`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>车辆上报位置</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|lat|纬度|query|true|number(double)||
|lng|经度|query|true|number(double)||
|transportTaskId|运输任务id|query|true|integer(int64)||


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


## 查询轨迹


**接口地址**:`/track/{transportOrderId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>通过运单号查询轨迹</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportOrderId|运单号|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TrackDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||integer(int64)|integer(int64)|
|distance||number(double)|number(double)|
|lastPoint||MarkerPointDTO|MarkerPointDTO|
|&emsp;&emsp;lat|纬度|number(double)||
|&emsp;&emsp;lng|精度|number(double)||
|pointList||array|MarkerPointDTO|
|&emsp;&emsp;lat|纬度|number(double)||
|&emsp;&emsp;lng|精度|number(double)||
|status|可用值:COMPLETE,NEW|string||
|transportOrderId||string||
|type|可用值:COURIER,DRIVER|string||
|updated||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
	"status": "",
	"transportOrderId": "",
	"type": "",
	"updated": 0
}
```