# 神领物流 - 基础微服务接口文档


**简介**:神领物流 - 基础微服务接口文档


**HOST**:sl-express-ms-base-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# goods-type-controller


## findAll


**接口地址**:`/base/goodsType`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|ids|query|false|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|GoodsTypeDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|defaultVolume|默认体积|number||
|defaultWeight|默认重量|number||
|id|主键|integer(int64)|integer(int64)|
|name|物品类型名称|string||
|remark|备注|string||
|status|状态 0：禁用 1：正常|integer(int32)|integer(int32)|
|truckTypeIds||array||


**响应示例**:
```javascript
[
	{
		"defaultVolume": 0,
		"defaultWeight": 0,
		"id": 0,
		"name": "",
		"remark": "",
		"status": 0,
		"truckTypeIds": []
	}
]
```


## saveGoodsType


**接口地址**:`/base/goodsType`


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
  "truckTypeIds": []
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|GoodsTypeDto|GoodsTypeDto|
|&emsp;&emsp;defaultVolume|默认体积||false|number||
|&emsp;&emsp;defaultWeight|默认重量||false|number||
|&emsp;&emsp;id|主键||false|integer(int64)||
|&emsp;&emsp;name|物品类型名称||false|string||
|&emsp;&emsp;remark|备注||false|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer(int32)||
|&emsp;&emsp;truckTypeIds|||false|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|GoodsTypeDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|defaultVolume|默认体积|number||
|defaultWeight|默认重量|number||
|id|主键|integer(int64)|integer(int64)|
|name|物品类型名称|string||
|remark|备注|string||
|status|状态 0：禁用 1：正常|integer(int32)|integer(int32)|
|truckTypeIds||array||


**响应示例**:
```javascript
{
	"defaultVolume": 0,
	"defaultWeight": 0,
	"id": 0,
	"name": "",
	"remark": "",
	"status": 0,
	"truckTypeIds": []
}
```


## findAll


**接口地址**:`/base/goodsType/all`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|GoodsTypeDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|defaultVolume|默认体积|number||
|defaultWeight|默认重量|number||
|id|主键|integer(int64)|integer(int64)|
|name|物品类型名称|string||
|remark|备注|string||
|status|状态 0：禁用 1：正常|integer(int32)|integer(int32)|
|truckTypeIds||array||


**响应示例**:
```javascript
[
	{
		"defaultVolume": 0,
		"defaultWeight": 0,
		"id": 0,
		"name": "",
		"remark": "",
		"status": 0,
		"truckTypeIds": []
	}
]
```


## findByPage


**接口地址**:`/base/goodsType/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|page|query|true|integer(int32)||
|pageSize|pageSize|query|true|integer(int32)||
|name|name|query|false|string||
|truckTypeId|truckTypeId|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«GoodsTypeDto»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|GoodsTypeDto|
|&emsp;&emsp;defaultVolume|默认体积|number||
|&emsp;&emsp;defaultWeight|默认重量|number||
|&emsp;&emsp;id|主键|integer(int64)||
|&emsp;&emsp;name|物品类型名称|string||
|&emsp;&emsp;remark|备注|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常|integer(int32)||
|&emsp;&emsp;truckTypeIds||array|integer|
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"defaultVolume": 0,
			"defaultWeight": 0,
			"id": 0,
			"name": "",
			"remark": "",
			"status": 0,
			"truckTypeIds": []
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## fineById


**接口地址**:`/base/goodsType/{id}`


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
|200|OK|GoodsTypeDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|defaultVolume|默认体积|number||
|defaultWeight|默认重量|number||
|id|主键|integer(int64)|integer(int64)|
|name|物品类型名称|string||
|remark|备注|string||
|status|状态 0：禁用 1：正常|integer(int32)|integer(int32)|
|truckTypeIds||array||


**响应示例**:
```javascript
{
	"defaultVolume": 0,
	"defaultWeight": 0,
	"id": 0,
	"name": "",
	"remark": "",
	"status": 0,
	"truckTypeIds": []
}
```


## update


**接口地址**:`/base/goodsType/{id}`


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
  "truckTypeIds": []
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|GoodsTypeDto|GoodsTypeDto|
|&emsp;&emsp;defaultVolume|默认体积||false|number||
|&emsp;&emsp;defaultWeight|默认重量||false|number||
|&emsp;&emsp;id|主键||false|integer(int64)||
|&emsp;&emsp;name|物品类型名称||false|string||
|&emsp;&emsp;remark|备注||false|string||
|&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer(int32)||
|&emsp;&emsp;truckTypeIds|||false|array|integer|
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|GoodsTypeDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|defaultVolume|默认体积|number||
|defaultWeight|默认重量|number||
|id|主键|integer(int64)|integer(int64)|
|name|物品类型名称|string||
|remark|备注|string||
|status|状态 0：禁用 1：正常|integer(int32)|integer(int32)|
|truckTypeIds||array||


**响应示例**:
```javascript
{
	"defaultVolume": 0,
	"defaultWeight": 0,
	"id": 0,
	"name": "",
	"remark": "",
	"status": 0,
	"truckTypeIds": []
}
```


## disable


**接口地址**:`/base/goodsType/{id}/disable`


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


# truck-controller


## findAll


**接口地址**:`/base/truck`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|ids|query|false|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableLoad||number||
|allowableVolume||number||
|brand||string||
|currentOrganId||integer(int64)|integer(int64)|
|deviceGpsId||string||
|driverNum|司机数量|integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|licensePlate||string||
|loadingRatio||number(double)|number(double)|
|picture||string||
|runStatus||integer(int32)|integer(int32)|
|status||integer(int32)|integer(int32)|
|truckLicenseId||integer(int64)|integer(int64)|
|truckTypeId||integer(int64)|integer(int64)|
|truckTypeName|车辆类型名称|string||
|workStatus||integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
	{
		"allowableLoad": 0,
		"allowableVolume": 0,
		"brand": "",
		"currentOrganId": 0,
		"deviceGpsId": "",
		"driverNum": 0,
		"id": 0,
		"licensePlate": "",
		"loadingRatio": 0,
		"picture": "",
		"runStatus": 0,
		"status": 0,
		"truckLicenseId": 0,
		"truckTypeId": 0,
		"truckTypeName": "",
		"workStatus": 0
	}
]
```


## saveTruck


**接口地址**:`/base/truck`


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
  "currentOrganId": 0,
  "deviceGpsId": "",
  "driverNum": 0,
  "id": 0,
  "licensePlate": "",
  "loadingRatio": 0,
  "picture": "",
  "runStatus": 0,
  "status": 0,
  "truckLicenseId": 0,
  "truckTypeId": 0,
  "truckTypeName": "",
  "workStatus": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|TruckDto|TruckDto|
|&emsp;&emsp;allowableLoad|||false|number||
|&emsp;&emsp;allowableVolume|||false|number||
|&emsp;&emsp;brand|||false|string||
|&emsp;&emsp;currentOrganId|||false|integer(int64)||
|&emsp;&emsp;deviceGpsId|||false|string||
|&emsp;&emsp;driverNum|司机数量||false|integer(int32)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;licensePlate|||false|string||
|&emsp;&emsp;loadingRatio|||false|number(double)||
|&emsp;&emsp;picture|||false|string||
|&emsp;&emsp;runStatus|||false|integer(int32)||
|&emsp;&emsp;status|||false|integer(int32)||
|&emsp;&emsp;truckLicenseId|||false|integer(int64)||
|&emsp;&emsp;truckTypeId|||false|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称||false|string||
|&emsp;&emsp;workStatus|||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableLoad||number||
|allowableVolume||number||
|brand||string||
|currentOrganId||integer(int64)|integer(int64)|
|deviceGpsId||string||
|driverNum|司机数量|integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|licensePlate||string||
|loadingRatio||number(double)|number(double)|
|picture||string||
|runStatus||integer(int32)|integer(int32)|
|status||integer(int32)|integer(int32)|
|truckLicenseId||integer(int64)|integer(int64)|
|truckTypeId||integer(int64)|integer(int64)|
|truckTypeName|车辆类型名称|string||
|workStatus||integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"allowableLoad": 0,
	"allowableVolume": 0,
	"brand": "",
	"currentOrganId": 0,
	"deviceGpsId": "",
	"driverNum": 0,
	"id": 0,
	"licensePlate": "",
	"loadingRatio": 0,
	"picture": "",
	"runStatus": 0,
	"status": 0,
	"truckLicenseId": 0,
	"truckTypeId": 0,
	"truckTypeName": "",
	"workStatus": 0
}
```


## count


**接口地址**:`/base/truck/count`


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


## findByPage


**接口地址**:`/base/truck/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|page|query|true|integer(int32)||
|pageSize|pageSize|query|true|integer(int32)||
|licensePlate|licensePlate|query|false|string||
|status|status|query|false|integer(int32)||
|truckTypeId|truckTypeId|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«TruckDto»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|TruckDto|
|&emsp;&emsp;allowableLoad||number||
|&emsp;&emsp;allowableVolume||number||
|&emsp;&emsp;brand||string||
|&emsp;&emsp;currentOrganId||integer(int64)||
|&emsp;&emsp;deviceGpsId||string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;licensePlate||string||
|&emsp;&emsp;loadingRatio||number(double)||
|&emsp;&emsp;picture||string||
|&emsp;&emsp;runStatus||integer(int32)||
|&emsp;&emsp;status||integer(int32)||
|&emsp;&emsp;truckLicenseId||integer(int64)||
|&emsp;&emsp;truckTypeId||integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus||integer(int32)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"allowableLoad": 0,
			"allowableVolume": 0,
			"brand": "",
			"currentOrganId": 0,
			"deviceGpsId": "",
			"driverNum": 0,
			"id": 0,
			"licensePlate": "",
			"loadingRatio": 0,
			"picture": "",
			"runStatus": 0,
			"status": 0,
			"truckLicenseId": 0,
			"truckTypeId": 0,
			"truckTypeName": "",
			"workStatus": 0
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## updateRunStatus


**接口地址**:`/base/truck/updateRunStatus`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|query|true|integer(int64)||
|status|status,可用值:ARRIVED,RUNNING|query|true|string||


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


## fineById


**接口地址**:`/base/truck/{id}`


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
|200|OK|TruckDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableLoad||number||
|allowableVolume||number||
|brand||string||
|currentOrganId||integer(int64)|integer(int64)|
|deviceGpsId||string||
|driverNum|司机数量|integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|licensePlate||string||
|loadingRatio||number(double)|number(double)|
|picture||string||
|runStatus||integer(int32)|integer(int32)|
|status||integer(int32)|integer(int32)|
|truckLicenseId||integer(int64)|integer(int64)|
|truckTypeId||integer(int64)|integer(int64)|
|truckTypeName|车辆类型名称|string||
|workStatus||integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"allowableLoad": 0,
	"allowableVolume": 0,
	"brand": "",
	"currentOrganId": 0,
	"deviceGpsId": "",
	"driverNum": 0,
	"id": 0,
	"licensePlate": "",
	"loadingRatio": 0,
	"picture": "",
	"runStatus": 0,
	"status": 0,
	"truckLicenseId": 0,
	"truckTypeId": 0,
	"truckTypeName": "",
	"workStatus": 0
}
```


## update


**接口地址**:`/base/truck/{id}`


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
  "currentOrganId": 0,
  "deviceGpsId": "",
  "driverNum": 0,
  "id": 0,
  "licensePlate": "",
  "loadingRatio": 0,
  "picture": "",
  "runStatus": 0,
  "status": 0,
  "truckLicenseId": 0,
  "truckTypeId": 0,
  "truckTypeName": "",
  "workStatus": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|TruckDto|TruckDto|
|&emsp;&emsp;allowableLoad|||false|number||
|&emsp;&emsp;allowableVolume|||false|number||
|&emsp;&emsp;brand|||false|string||
|&emsp;&emsp;currentOrganId|||false|integer(int64)||
|&emsp;&emsp;deviceGpsId|||false|string||
|&emsp;&emsp;driverNum|司机数量||false|integer(int32)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;licensePlate|||false|string||
|&emsp;&emsp;loadingRatio|||false|number(double)||
|&emsp;&emsp;picture|||false|string||
|&emsp;&emsp;runStatus|||false|integer(int32)||
|&emsp;&emsp;status|||false|integer(int32)||
|&emsp;&emsp;truckLicenseId|||false|integer(int64)||
|&emsp;&emsp;truckTypeId|||false|integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称||false|string||
|&emsp;&emsp;workStatus|||false|integer(int32)||
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableLoad||number||
|allowableVolume||number||
|brand||string||
|currentOrganId||integer(int64)|integer(int64)|
|deviceGpsId||string||
|driverNum|司机数量|integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|licensePlate||string||
|loadingRatio||number(double)|number(double)|
|picture||string||
|runStatus||integer(int32)|integer(int32)|
|status||integer(int32)|integer(int32)|
|truckLicenseId||integer(int64)|integer(int64)|
|truckTypeId||integer(int64)|integer(int64)|
|truckTypeName|车辆类型名称|string||
|workStatus||integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"allowableLoad": 0,
	"allowableVolume": 0,
	"brand": "",
	"currentOrganId": 0,
	"deviceGpsId": "",
	"driverNum": 0,
	"id": 0,
	"licensePlate": "",
	"loadingRatio": 0,
	"picture": "",
	"runStatus": 0,
	"status": 0,
	"truckLicenseId": 0,
	"truckTypeId": 0,
	"truckTypeName": "",
	"workStatus": 0
}
```


## del


**接口地址**:`/base/truck/{id}/del`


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


## disable


**接口地址**:`/base/truck/{id}/disable`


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


## enable


**接口地址**:`/base/truck/{id}/enable`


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


# truck-driver-controller


## findAllDriver


**接口地址**:`/sys/driver`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|userIds|userIds|query|false|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckDriverDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|age||integer(int32)|integer(int32)|
|drivingAge||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|picture||string||
|truckId||integer(int64)|integer(int64)|
|userId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
	{
		"age": 0,
		"drivingAge": 0,
		"id": 0,
		"picture": "",
		"truckId": 0,
		"userId": 0
	}
]
```


## saveDriver


**接口地址**:`/sys/driver`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "age": 0,
  "drivingAge": 0,
  "id": 0,
  "picture": "",
  "truckId": 0,
  "userId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|TruckDriverDto|TruckDriverDto|
|&emsp;&emsp;age|||false|integer(int32)||
|&emsp;&emsp;drivingAge|||false|integer(int32)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;picture|||false|string||
|&emsp;&emsp;truckId|||false|integer(int64)||
|&emsp;&emsp;userId|||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckDriverDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|age||integer(int32)|integer(int32)|
|drivingAge||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|picture||string||
|truckId||integer(int64)|integer(int64)|
|userId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"age": 0,
	"drivingAge": 0,
	"id": 0,
	"picture": "",
	"truckId": 0,
	"userId": 0
}
```


## findByTruckId


**接口地址**:`/sys/driver/count`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|truckId|truckId|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckDriverDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|age||integer(int32)|integer(int32)|
|drivingAge||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|picture||string||
|truckId||integer(int64)|integer(int64)|
|userId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
	{
		"age": 0,
		"drivingAge": 0,
		"id": 0,
		"picture": "",
		"truckId": 0,
		"userId": 0
	}
]
```


## saveDriverLicense


**接口地址**:`/sys/driver/driverLicense`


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
|dto|dto|body|true|TruckDriverLicenseDto|TruckDriverLicenseDto|
|&emsp;&emsp;allowableType|||false|string||
|&emsp;&emsp;driverAge|||false|integer(int32)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;initialCertificateDate|||false|string(date)||
|&emsp;&emsp;licenseNumber|||false|string||
|&emsp;&emsp;licenseType|||false|string||
|&emsp;&emsp;passCertificate|||false|string||
|&emsp;&emsp;picture|||false|string||
|&emsp;&emsp;qualificationCertificate|||false|string||
|&emsp;&emsp;userId|||false|integer(int64)||
|&emsp;&emsp;validPeriod|||false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckDriverLicenseDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableType||string||
|driverAge||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|initialCertificateDate||string(date)|string(date)|
|licenseNumber||string||
|licenseType||string||
|passCertificate||string||
|picture||string||
|qualificationCertificate||string||
|userId||integer(int64)|integer(int64)|
|validPeriod||string||


**响应示例**:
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


## findAll


**接口地址**:`/sys/driver/findAll`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|ids|query|false|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckDriverDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|age||integer(int32)|integer(int32)|
|drivingAge||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|picture||string||
|truckId||integer(int64)|integer(int64)|
|userId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
	{
		"age": 0,
		"drivingAge": 0,
		"id": 0,
		"picture": "",
		"truckId": 0,
		"userId": 0
	}
]
```


## findByPage


**接口地址**:`/sys/driver/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|page|query|true|integer(int32)||
|pageSize|pageSize|query|true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«TruckDriverDto»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|TruckDriverDto|
|&emsp;&emsp;age||integer(int32)||
|&emsp;&emsp;drivingAge||integer(int32)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;picture||string||
|&emsp;&emsp;truckId||integer(int64)||
|&emsp;&emsp;userId||integer(int64)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"age": 0,
			"drivingAge": 0,
			"id": 0,
			"picture": "",
			"truckId": 0,
			"userId": 0
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## findOneDriver


**接口地址**:`/sys/driver/{id}`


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
|200|OK|TruckDriverDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|age||integer(int32)|integer(int32)|
|drivingAge||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|picture||string||
|truckId||integer(int64)|integer(int64)|
|userId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"age": 0,
	"drivingAge": 0,
	"id": 0,
	"picture": "",
	"truckId": 0,
	"userId": 0
}
```


## findOneDriverLicense


**接口地址**:`/sys/driver/{id}/driverLicense`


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
|200|OK|TruckDriverLicenseDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableType||string||
|driverAge||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|initialCertificateDate||string(date)|string(date)|
|licenseNumber||string||
|licenseType||string||
|passCertificate||string||
|picture||string||
|qualificationCertificate||string||
|userId||integer(int64)|integer(int64)|
|validPeriod||string||


**响应示例**:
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


# truck-license-controller


## saveTruckLicense


**接口地址**:`/base/truck/license`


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
  "truckId": 0,
  "validityPeriod": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|TruckLicenseDto|TruckLicenseDto|
|&emsp;&emsp;allowableWeight|||false|number||
|&emsp;&emsp;engineNumber|||false|string||
|&emsp;&emsp;expirationDate|||false|string(date)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;mandatoryScrap|||false|string(date)||
|&emsp;&emsp;outsideDimensions|||false|string||
|&emsp;&emsp;overallQuality|||false|number||
|&emsp;&emsp;picture|||false|string||
|&emsp;&emsp;registrationDate|||false|string(date)||
|&emsp;&emsp;transportCertificateNumber|||false|string||
|&emsp;&emsp;truckId|||false|integer(int64)||
|&emsp;&emsp;validityPeriod|||false|string(date)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckLicenseDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableWeight||number||
|engineNumber||string||
|expirationDate||string(date)|string(date)|
|id||integer(int64)|integer(int64)|
|mandatoryScrap||string(date)|string(date)|
|outsideDimensions||string||
|overallQuality||number||
|picture||string||
|registrationDate||string(date)|string(date)|
|transportCertificateNumber||string||
|truckId||integer(int64)|integer(int64)|
|validityPeriod||string(date)|string(date)|


**响应示例**:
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
	"truckId": 0,
	"validityPeriod": ""
}
```


## fineById


**接口地址**:`/base/truck/license/{id}`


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
|200|OK|TruckLicenseDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableWeight||number||
|engineNumber||string||
|expirationDate||string(date)|string(date)|
|id||integer(int64)|integer(int64)|
|mandatoryScrap||string(date)|string(date)|
|outsideDimensions||string||
|overallQuality||number||
|picture||string||
|registrationDate||string(date)|string(date)|
|transportCertificateNumber||string||
|truckId||integer(int64)|integer(int64)|
|validityPeriod||string(date)|string(date)|


**响应示例**:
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
	"truckId": 0,
	"validityPeriod": ""
}
```


# truck-plan-controller


## finished


**接口地址**:`/base/plan/finished`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|currentOrganId|currentOrganId|query|true|integer(int64)||
|planId|planId|query|true|integer(int64)||
|statusEnum|statusEnum,可用值:DISABLED,NORMAL|query|true|string||
|truckId|truckId|query|true|integer(int64)||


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


## pullUnassignedPlan


**接口地址**:`/base/plan/unassignedPlan/{shardTotal}/{shardIndex}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|shardIndex|shardIndex|path|true|integer(int32)||
|shardTotal|shardTotal|path|true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckPlanDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||string(date-time)|string(date-time)|
|driverIds||array||
|endOrganId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|nextDepartureTime||string(date-time)|string(date-time)|
|planArrivalTime||string(date-time)|string(date-time)|
|planDepartureTime||string(date-time)|string(date-time)|
|startOrganId||integer(int64)|integer(int64)|
|status||integer(int32)|integer(int32)|
|transportLineId||integer(int64)|integer(int64)|
|transportTripsId||integer(int64)|integer(int64)|
|truckDto||TruckDto|TruckDto|
|&emsp;&emsp;allowableLoad||number||
|&emsp;&emsp;allowableVolume||number||
|&emsp;&emsp;brand||string||
|&emsp;&emsp;currentOrganId||integer(int64)||
|&emsp;&emsp;deviceGpsId||string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;licensePlate||string||
|&emsp;&emsp;loadingRatio||number(double)||
|&emsp;&emsp;picture||string||
|&emsp;&emsp;runStatus||integer(int32)||
|&emsp;&emsp;status||integer(int32)||
|&emsp;&emsp;truckLicenseId||integer(int64)||
|&emsp;&emsp;truckTypeId||integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus||integer(int32)||
|truckId||integer(int64)|integer(int64)|
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
[
	{
		"created": "",
		"driverIds": [],
		"endOrganId": 0,
		"id": 0,
		"nextDepartureTime": "",
		"planArrivalTime": "",
		"planDepartureTime": "",
		"startOrganId": 0,
		"status": 0,
		"transportLineId": 0,
		"transportTripsId": 0,
		"truckDto": {
			"allowableLoad": 0,
			"allowableVolume": 0,
			"brand": "",
			"currentOrganId": 0,
			"deviceGpsId": "",
			"driverNum": 0,
			"id": 0,
			"licensePlate": "",
			"loadingRatio": 0,
			"picture": "",
			"runStatus": 0,
			"status": 0,
			"truckLicenseId": 0,
			"truckTypeId": 0,
			"truckTypeName": "",
			"workStatus": 0
		},
		"truckId": 0,
		"updated": ""
	}
]
```


## findOne


**接口地址**:`/base/plan/{id}`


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
|200|OK|TruckPlanDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|created||string(date-time)|string(date-time)|
|driverIds||array||
|endOrganId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|nextDepartureTime||string(date-time)|string(date-time)|
|planArrivalTime||string(date-time)|string(date-time)|
|planDepartureTime||string(date-time)|string(date-time)|
|startOrganId||integer(int64)|integer(int64)|
|status||integer(int32)|integer(int32)|
|transportLineId||integer(int64)|integer(int64)|
|transportTripsId||integer(int64)|integer(int64)|
|truckDto||TruckDto|TruckDto|
|&emsp;&emsp;allowableLoad||number||
|&emsp;&emsp;allowableVolume||number||
|&emsp;&emsp;brand||string||
|&emsp;&emsp;currentOrganId||integer(int64)||
|&emsp;&emsp;deviceGpsId||string||
|&emsp;&emsp;driverNum|司机数量|integer(int32)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;licensePlate||string||
|&emsp;&emsp;loadingRatio||number(double)||
|&emsp;&emsp;picture||string||
|&emsp;&emsp;runStatus||integer(int32)||
|&emsp;&emsp;status||integer(int32)||
|&emsp;&emsp;truckLicenseId||integer(int64)||
|&emsp;&emsp;truckTypeId||integer(int64)||
|&emsp;&emsp;truckTypeName|车辆类型名称|string||
|&emsp;&emsp;workStatus||integer(int32)||
|truckId||integer(int64)|integer(int64)|
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"created": "",
	"driverIds": [],
	"endOrganId": 0,
	"id": 0,
	"nextDepartureTime": "",
	"planArrivalTime": "",
	"planDepartureTime": "",
	"startOrganId": 0,
	"status": 0,
	"transportLineId": 0,
	"transportTripsId": 0,
	"truckDto": {
		"allowableLoad": 0,
		"allowableVolume": 0,
		"brand": "",
		"currentOrganId": 0,
		"deviceGpsId": "",
		"driverNum": 0,
		"id": 0,
		"licensePlate": "",
		"loadingRatio": 0,
		"picture": "",
		"runStatus": 0,
		"status": 0,
		"truckLicenseId": 0,
		"truckTypeId": 0,
		"truckTypeName": "",
		"workStatus": 0
	},
	"truckId": 0,
	"updated": ""
}
```


# truck-trips-controller


## findAll


**接口地址**:`/base/trips`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|ids|query|false|array|integer|
|transportLineId|transportLineId|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckTripsDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|departureTime||integer(int32)|integer(int32)|
|estimatedTime||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|name||string||
|period||integer(int32)|integer(int32)|
|status||integer(int32)|integer(int32)|
|transportLineId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
	{
		"departureTime": 0,
		"estimatedTime": 0,
		"id": 0,
		"name": "",
		"period": 0,
		"status": 0,
		"transportLineId": 0
	}
]
```


## save


**接口地址**:`/base/trips`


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
  "status": 0,
  "transportLineId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|TruckTripsDto|TruckTripsDto|
|&emsp;&emsp;departureTime|||false|integer(int32)||
|&emsp;&emsp;estimatedTime|||false|integer(int32)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;period|||false|integer(int32)||
|&emsp;&emsp;status|||false|integer(int32)||
|&emsp;&emsp;transportLineId|||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckTripsDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|departureTime||integer(int32)|integer(int32)|
|estimatedTime||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|name||string||
|period||integer(int32)|integer(int32)|
|status||integer(int32)|integer(int32)|
|transportLineId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"departureTime": 0,
	"estimatedTime": 0,
	"id": 0,
	"name": "",
	"period": 0,
	"status": 0,
	"transportLineId": 0
}
```


## findAllTruckDriverTransportTrips


**接口地址**:`/base/trips/truckDriver`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|driverId|driverId|query|false|integer(int64)||
|transportTripsId|transportTripsId|query|false|integer(int64)||
|truckId|truckId|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportTripsTruckDriverDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|driverId||integer(int64)|integer(int64)|
|id||integer(int64)|integer(int64)|
|transportTripsId||integer(int64)|integer(int64)|
|truckId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
	{
		"driverId": 0,
		"id": 0,
		"transportTripsId": 0,
		"truckId": 0
	}
]
```


## fineById


**接口地址**:`/base/trips/{id}`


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
|200|OK|TruckTripsDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|departureTime||integer(int32)|integer(int32)|
|estimatedTime||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|name||string||
|period||integer(int32)|integer(int32)|
|status||integer(int32)|integer(int32)|
|transportLineId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"departureTime": 0,
	"estimatedTime": 0,
	"id": 0,
	"name": "",
	"period": 0,
	"status": 0,
	"transportLineId": 0
}
```


## update


**接口地址**:`/base/trips/{id}`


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
  "status": 0,
  "transportLineId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|TruckTripsDto|TruckTripsDto|
|&emsp;&emsp;departureTime|||false|integer(int32)||
|&emsp;&emsp;estimatedTime|||false|integer(int32)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;period|||false|integer(int32)||
|&emsp;&emsp;status|||false|integer(int32)||
|&emsp;&emsp;transportLineId|||false|integer(int64)||
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckTripsDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|departureTime||integer(int32)|integer(int32)|
|estimatedTime||integer(int32)|integer(int32)|
|id||integer(int64)|integer(int64)|
|name||string||
|period||integer(int32)|integer(int32)|
|status||integer(int32)|integer(int32)|
|transportLineId||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"departureTime": 0,
	"estimatedTime": 0,
	"id": 0,
	"name": "",
	"period": 0,
	"status": 0,
	"transportLineId": 0
}
```


## disable


**接口地址**:`/base/trips/{id}/disable`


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


## batchSaveTruckDriver


**接口地址**:`/base/trips/{id}/truckDriver`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
[
  {
    "driverId": 0,
    "id": 0,
    "transportTripsId": 0,
    "truckId": 0
  }
]
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dtoList|dtoList|body|true|array|TransportTripsTruckDriverDto|
|&emsp;&emsp;driverId|||false|integer(int64)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;transportTripsId|||false|integer(int64)||
|&emsp;&emsp;truckId|||false|integer(int64)||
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


# truck-type-controller


## findAll


**接口地址**:`/base/truck/type`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|ids|query|false|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckTypeDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableLoad||number||
|allowableVolume||number||
|goodsTypeIds||array||
|id||integer(int64)|integer(int64)|
|measureHigh||number||
|measureLong||number||
|measureWidth||number||
|name||string||
|num||integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
	{
		"allowableLoad": 0,
		"allowableVolume": 0,
		"goodsTypeIds": [],
		"id": 0,
		"measureHigh": 0,
		"measureLong": 0,
		"measureWidth": 0,
		"name": "",
		"num": 0
	}
]
```


## saveTruckType


**接口地址**:`/base/truck/type`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "allowableLoad": 0,
  "allowableVolume": 0,
  "goodsTypeIds": [],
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
|dto|dto|body|true|TruckTypeDto|TruckTypeDto|
|&emsp;&emsp;allowableLoad|||false|number||
|&emsp;&emsp;allowableVolume|||false|number||
|&emsp;&emsp;goodsTypeIds|||false|array|integer|
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;measureHigh|||false|number||
|&emsp;&emsp;measureLong|||false|number||
|&emsp;&emsp;measureWidth|||false|number||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;num|||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckTypeDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableLoad||number||
|allowableVolume||number||
|goodsTypeIds||array||
|id||integer(int64)|integer(int64)|
|measureHigh||number||
|measureLong||number||
|measureWidth||number||
|name||string||
|num||integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"allowableLoad": 0,
	"allowableVolume": 0,
	"goodsTypeIds": [],
	"id": 0,
	"measureHigh": 0,
	"measureLong": 0,
	"measureWidth": 0,
	"name": "",
	"num": 0
}
```


## findByPage


**接口地址**:`/base/truck/type/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|page|query|true|integer(int32)||
|pageSize|pageSize|query|true|integer(int32)||
|id|id|query|false|integer(int64)||
|maxAllowableLoad|maxAllowableLoad|query|false|number||
|maxAllowableVolume|maxAllowableVolume|query|false|number||
|minAllowableLoad|minAllowableLoad|query|false|number||
|minAllowableVolume|minAllowableVolume|query|false|number||
|name|name|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«TruckTypeDto»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|TruckTypeDto|
|&emsp;&emsp;allowableLoad||number||
|&emsp;&emsp;allowableVolume||number||
|&emsp;&emsp;goodsTypeIds||array|integer|
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;measureHigh||number||
|&emsp;&emsp;measureLong||number||
|&emsp;&emsp;measureWidth||number||
|&emsp;&emsp;name||string||
|&emsp;&emsp;num||integer(int32)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"allowableLoad": 0,
			"allowableVolume": 0,
			"goodsTypeIds": [],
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
}
```


## fineById


**接口地址**:`/base/truck/type/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|id|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckTypeDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableLoad||number||
|allowableVolume||number||
|goodsTypeIds||array||
|id||integer(int64)|integer(int64)|
|measureHigh||number||
|measureLong||number||
|measureWidth||number||
|name||string||
|num||integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"allowableLoad": 0,
	"allowableVolume": 0,
	"goodsTypeIds": [],
	"id": 0,
	"measureHigh": 0,
	"measureLong": 0,
	"measureWidth": 0,
	"name": "",
	"num": 0
}
```


## update


**接口地址**:`/base/truck/type/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "allowableLoad": 0,
  "allowableVolume": 0,
  "goodsTypeIds": [],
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
|dto|dto|body|true|TruckTypeDto|TruckTypeDto|
|&emsp;&emsp;allowableLoad|||false|number||
|&emsp;&emsp;allowableVolume|||false|number||
|&emsp;&emsp;goodsTypeIds|||false|array|integer|
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;measureHigh|||false|number||
|&emsp;&emsp;measureLong|||false|number||
|&emsp;&emsp;measureWidth|||false|number||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;num|||false|integer(int32)||
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TruckTypeDto|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|allowableLoad||number||
|allowableVolume||number||
|goodsTypeIds||array||
|id||integer(int64)|integer(int64)|
|measureHigh||number||
|measureLong||number||
|measureWidth||number||
|name||string||
|num||integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"allowableLoad": 0,
	"allowableVolume": 0,
	"goodsTypeIds": [],
	"id": 0,
	"measureHigh": 0,
	"measureLong": 0,
	"measureWidth": 0,
	"name": "",
	"num": 0
}
```


## disable


**接口地址**:`/base/truck/type/{id}/disable`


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


# 回车登记


## 新增回车登记


**接口地址**:`/base/returnRegister`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>新增回车登记记录</p>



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
  "intoStorageTime": "",
  "isAccident": true,
  "isAvailable": true,
  "isBreakRules": true,
  "isFault": true,
  "outStorageTime": "",
  "penaltyAmount": 0,
  "transportTaskId": 0,
  "truckId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|truckReturnRegisterDTO|truckReturnRegisterDTO|body|true|新增回车登记|新增回车登记|
|&emsp;&emsp;accidentDescription|事故说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;accidentImages|事故图片||false|string||
|&emsp;&emsp;accidentType|事故类型，1-直行事故，2-追尾事故，3-超车事故，4-左转弯事故，5-右转弯事故，6-弯道事故，7-坡道事故，8-会车事故，9-其他,可用值:CURVE_ACCIDENT,LEFT_TURN_ACCIDENT,OTHER_ACCIDENT,OVERTAKING_ACCIDENT,RAMP_ACCIDENT,REAR_END_COLLISION,RIGHT_TURN_ACCIDENT,STRAIGHT_ACCIDENT,TRAFFIC_ACCIDENT||false|string||
|&emsp;&emsp;breakRulesDescription|违章说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;breakRulesType|违章类型，1-闯红灯，2-无证驾驶，3-超载，4-酒后驾驶，5-超速行驶,可用值:DRIVING_WITHOUT_LICENSE,DRUNK_DRIVING,OTHER_BREAK,OVERLOAD,OVER_SPEED,RUN_THE_RED_LIGHT||false|string||
|&emsp;&emsp;deductPoints|扣分||false|integer(int32)||
|&emsp;&emsp;faultDescription|故障说明，类型为“其他”时填写||false|string||
|&emsp;&emsp;faultImages|故障图片||false|string||
|&emsp;&emsp;faultType|故障类型，1-发动机启动困难，2-不着车，3-漏油，4-漏水，5-照明失灵，6-有异响，7-排烟异常，8-温度异常，9-其他,可用值:ABNORMAL_NOISE,ABNORMAL_SMOKE,ABNORMAL_TEMPERATURE,DIFFICULTY_IN_STARTING_THE_ENGINE,LIGHTING_FAILURE,NO_TRUCK,OIL_LEAKAGE,OTHER_FAULT,WATER_LEAKAGE||false|string||
|&emsp;&emsp;intoStorageTime|入库时间||true|string(date-time)||
|&emsp;&emsp;isAccident|车辆是否发生事故||true|boolean||
|&emsp;&emsp;isAvailable|车辆是否可用||false|boolean||
|&emsp;&emsp;isBreakRules|车辆是否违章||true|boolean||
|&emsp;&emsp;isFault|车辆是否故障||true|boolean||
|&emsp;&emsp;outStorageTime|出库时间||true|string(date-time)||
|&emsp;&emsp;penaltyAmount|罚款金额||false|number||
|&emsp;&emsp;transportTaskId|运输任务id||true|integer(int64)||
|&emsp;&emsp;truckId|车辆id||true|integer(int64)||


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


## 分页查询回车登记列表


**接口地址**:`/base/returnRegister/pageQuery`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "intoStorageEndTime": "2022-08-16 15:00:00",
  "intoStorageStartTime": "2022-08-15 15:00:00",
  "isAvailable": true,
  "page": 1,
  "pageSize": 10,
  "transportTaskId": 0,
  "transportTaskIds": []
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|truckReturnRegisterPageQueryDTO|truckReturnRegisterPageQueryDTO|body|true|回车登记分页查询|回车登记分页查询|
|&emsp;&emsp;intoStorageEndTime|结束回车时间||false|string(date-time)||
|&emsp;&emsp;intoStorageStartTime|开始回车时间||false|string(date-time)||
|&emsp;&emsp;isAvailable|车辆是否可用，1-是，0-否||false|boolean||
|&emsp;&emsp;page|页码||true|integer(int32)||
|&emsp;&emsp;pageSize|页面大小||true|integer(int32)||
|&emsp;&emsp;transportTaskId|运输任务id,用于模糊查询||false|integer(int64)||
|&emsp;&emsp;transportTaskIds|运输任务id列表，用于精确查询||false|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«回车登记列表元素»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|回车登记列表元素|
|&emsp;&emsp;id|回车登记id|integer(int64)||
|&emsp;&emsp;intoStorageTime|回车时间|string(date-time)||
|&emsp;&emsp;isAvailable|车辆是否可用|boolean||
|&emsp;&emsp;licensePlate|车牌号码|string||
|&emsp;&emsp;outStorageTime|出车时间|string(date-time)||
|&emsp;&emsp;transportTaskId|运输任务id|integer(int64)||
|&emsp;&emsp;truckId|车辆id|integer(int64)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"counts": 0,
	"items": [
		{
			"id": 0,
			"intoStorageTime": "2022-09-12 15:37:00",
			"isAvailable": true,
			"licensePlate": "",
			"outStorageTime": "2022-09-12 15:16:00",
			"transportTaskId": 0,
			"truckId": 0
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 根据id查询回车登记详情


**接口地址**:`/base/returnRegister/{id}`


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
|200|OK|新增回车登记|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|accidentDescription|事故说明，类型为“其他”时填写|string||
|accidentImages|事故图片|string||
|accidentType|事故类型，1-直行事故，2-追尾事故，3-超车事故，4-左转弯事故，5-右转弯事故，6-弯道事故，7-坡道事故，8-会车事故，9-其他,可用值:CURVE_ACCIDENT,LEFT_TURN_ACCIDENT,OTHER_ACCIDENT,OVERTAKING_ACCIDENT,RAMP_ACCIDENT,REAR_END_COLLISION,RIGHT_TURN_ACCIDENT,STRAIGHT_ACCIDENT,TRAFFIC_ACCIDENT|string||
|breakRulesDescription|违章说明，类型为“其他”时填写|string||
|breakRulesType|违章类型，1-闯红灯，2-无证驾驶，3-超载，4-酒后驾驶，5-超速行驶,可用值:DRIVING_WITHOUT_LICENSE,DRUNK_DRIVING,OTHER_BREAK,OVERLOAD,OVER_SPEED,RUN_THE_RED_LIGHT|string||
|deductPoints|扣分|integer(int32)|integer(int32)|
|faultDescription|故障说明，类型为“其他”时填写|string||
|faultImages|故障图片|string||
|faultType|故障类型，1-发动机启动困难，2-不着车，3-漏油，4-漏水，5-照明失灵，6-有异响，7-排烟异常，8-温度异常，9-其他,可用值:ABNORMAL_NOISE,ABNORMAL_SMOKE,ABNORMAL_TEMPERATURE,DIFFICULTY_IN_STARTING_THE_ENGINE,LIGHTING_FAILURE,NO_TRUCK,OIL_LEAKAGE,OTHER_FAULT,WATER_LEAKAGE|string||
|intoStorageTime|入库时间|string(date-time)|string(date-time)|
|isAccident|车辆是否发生事故|boolean||
|isAvailable|车辆是否可用|boolean||
|isBreakRules|车辆是否违章|boolean||
|isFault|车辆是否故障|boolean||
|outStorageTime|出库时间|string(date-time)|string(date-time)|
|penaltyAmount|罚款金额|number||
|transportTaskId|运输任务id|integer(int64)|integer(int64)|
|truckId|车辆id|integer(int64)|integer(int64)|


**响应示例**:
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
	"intoStorageTime": "",
	"isAccident": true,
	"isAvailable": true,
	"isBreakRules": true,
	"isFault": true,
	"outStorageTime": "",
	"penaltyAmount": 0,
	"transportTaskId": 0,
	"truckId": 0
}
```


# 工作排班相关接口


## 分页查询排班


**接口地址**:`/work-schedulings`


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
|200|OK|分页数据消息体«排班分页查询»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|排班分页查询|
|&emsp;&emsp;agencyId|网点|integer(int64)||
|&emsp;&emsp;agencyName|网点名称|string||
|&emsp;&emsp;employeeNumber|员工账号|string||
|&emsp;&emsp;id|工作排班信息id|integer(int64)||
|&emsp;&emsp;name|姓名|string||
|&emsp;&emsp;phone|手机号|string||
|&emsp;&emsp;userId|用户id|integer(int64)||
|&emsp;&emsp;userType|用户类型：1：员工，2：快递员，3:司机|string(byte)||
|&emsp;&emsp;workEndMinute1|结束下班时间1|integer(int32)||
|&emsp;&emsp;workPatternId||integer(int64)||
|&emsp;&emsp;workPatternName|工作模式名称|string||
|&emsp;&emsp;workSchedules|工作计划|array|boolean|
|&emsp;&emsp;workStartMinute1|开始上班时间1|integer(int32)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
}
```


## 更新排班


**接口地址**:`/work-schedulings`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "id": 0,
  "operator": 0,
  "workPatternId": 0,
  "workPatternType": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|workSchedulingUpdateDTO|workSchedulingUpdateDTO|body|true|排班修改模型|排班修改模型|
|&emsp;&emsp;id|排班id||false|integer(int64)||
|&emsp;&emsp;operator|操作人||false|integer(int64)||
|&emsp;&emsp;workPatternId|工作模式id||false|integer(int64)||
|&emsp;&emsp;workPatternType|工作模式类型，1:礼拜制，2：连续制||false|string(byte)||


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


## 批量新增排班


**接口地址**:`/work-schedulings/batch`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
[
  {
    "agencyId": 0,
    "employeeNumber": "",
    "name": "",
    "operator": 0,
    "phone": "",
    "userId": 0,
    "userType": "",
    "workPatternId": 0,
    "workPatternType": ""
  }
]
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|workSchedulingAddDTOList|workSchedulingAddDTOList|body|true|array|排班新增模型|
|&emsp;&emsp;agencyId|网点||false|integer(int64)||
|&emsp;&emsp;employeeNumber|员工编号||false|string||
|&emsp;&emsp;name|员工名称||false|string||
|&emsp;&emsp;operator|操作人||false|integer(int64)||
|&emsp;&emsp;phone|电话||false|string||
|&emsp;&emsp;userId|用户id||false|integer(int64)||
|&emsp;&emsp;userType|用户类型：1：员工，2：快递员，3:司机||false|string(byte)||
|&emsp;&emsp;workPatternId|工作模式id||false|integer(int64)||
|&emsp;&emsp;workPatternType|工作模式类型，1:礼拜制，2：连续制||false|string(byte)||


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


## 根据用户id查询这个月排班计划


**接口地址**:`/work-schedulings/currentSchedule/{userId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|userId|用户id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|排班分页查询|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|agencyId|网点|integer(int64)|integer(int64)|
|agencyName|网点名称|string||
|employeeNumber|员工账号|string||
|id|工作排班信息id|integer(int64)|integer(int64)|
|name|姓名|string||
|phone|手机号|string||
|userId|用户id|integer(int64)|integer(int64)|
|userType|用户类型：1：员工，2：快递员，3:司机|string(byte)|string(byte)|
|workEndMinute1|结束下班时间1|integer(int32)|integer(int32)|
|workPatternId||integer(int64)|integer(int64)|
|workPatternName|工作模式名称|string||
|workSchedules|工作计划|array||
|workStartMinute1|开始上班时间1|integer(int32)|integer(int32)|


**响应示例**:
```javascript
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
```


## 根据快递员-司机id列表或网点id查询当前工作排班


**接口地址**:`/work-schedulings/todaySchedule/{userType}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|time|日期|query|true|integer(int64)||
|userType|用户类型：1:员工，2：快递员，3：司机|path|true|string(byte)||
|agencyId|网点id|query|false|integer(int64)||
|userIdList|userId列表，可以是快递员id列表也可以是司机id列表|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|排班分页查询|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|agencyId|网点|integer(int64)|integer(int64)|
|agencyName|网点名称|string||
|employeeNumber|员工账号|string||
|id|工作排班信息id|integer(int64)|integer(int64)|
|name|姓名|string||
|phone|手机号|string||
|userId|用户id|integer(int64)|integer(int64)|
|userType|用户类型：1：员工，2：快递员，3:司机|string(byte)|string(byte)|
|workEndMinute1|结束下班时间1|integer(int32)|integer(int32)|
|workPatternId||integer(int64)|integer(int64)|
|workPatternName|工作模式名称|string||
|workSchedules|工作计划|array||
|workStartMinute1|开始上班时间1|integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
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
]
```


## 根据网点id查询该网点所有员工的排班信息


**接口地址**:`/work-schedulings/todayScheduleByAgencyId/{agencyId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|agencyId|网点id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|排班分页查询|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|agencyId|网点|integer(int64)|integer(int64)|
|agencyName|网点名称|string||
|employeeNumber|员工账号|string||
|id|工作排班信息id|integer(int64)|integer(int64)|
|name|姓名|string||
|phone|手机号|string||
|userId|用户id|integer(int64)|integer(int64)|
|userType|用户类型：1：员工，2：快递员，3:司机|string(byte)|string(byte)|
|workEndMinute1|结束下班时间1|integer(int32)|integer(int32)|
|workPatternId||integer(int64)|integer(int64)|
|workPatternName|工作模式名称|string||
|workSchedules|工作计划|array||
|workStartMinute1|开始上班时间1|integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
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
]
```


## 删除


**接口地址**:`/work-schedulings/{id}/{operator}`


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
|200|OK||
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


暂无


**响应示例**:
```javascript

```


# 工作模式相关接口


## 新增工作模式


**接口地址**:`/work-patterns`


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


## 修改工作模式


**接口地址**:`/work-patterns`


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


## 工作模式列表查询


**接口地址**:`/work-patterns/all`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|工作模式|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|creater||integer(int64)|integer(int64)|
|friday||string(byte)|string(byte)|
|id|工作模式id|integer(int64)|integer(int64)|
|isDelete||boolean||
|monday||string(byte)|string(byte)|
|name|工作模式名称|string||
|restDayNum||integer(int32)|integer(int32)|
|saturday||string(byte)|string(byte)|
|status||string(byte)|string(byte)|
|sunday||string(byte)|string(byte)|
|thursday||string(byte)|string(byte)|
|tuesday||string(byte)|string(byte)|
|updater||integer(int64)|integer(int64)|
|userType||string(byte)|string(byte)|
|wednesday||string(byte)|string(byte)|
|workDate|工作日期|string||
|workDayNum||integer(int32)|integer(int32)|
|workEndMinute1||integer(int32)|integer(int32)|
|workPatternType|工作模式类型描述|string(byte)|string(byte)|
|workPatternTypeDesc|工作模式类型描述|string||
|workStartMinute1||integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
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
]
```


## 工作模式列表查询


**接口地址**:`/work-patterns/page`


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
|200|OK|分页数据消息体«工作模式»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|工作模式|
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
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
}
```


## 根据工作模式id获取工作模式详情


**接口地址**:`/work-patterns/{id}`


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
|200|OK|工作模式|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|creater||integer(int64)|integer(int64)|
|friday||string(byte)|string(byte)|
|id|工作模式id|integer(int64)|integer(int64)|
|isDelete||boolean||
|monday||string(byte)|string(byte)|
|name|工作模式名称|string||
|restDayNum||integer(int32)|integer(int32)|
|saturday||string(byte)|string(byte)|
|status||string(byte)|string(byte)|
|sunday||string(byte)|string(byte)|
|thursday||string(byte)|string(byte)|
|tuesday||string(byte)|string(byte)|
|updater||integer(int64)|integer(int64)|
|userType||string(byte)|string(byte)|
|wednesday||string(byte)|string(byte)|
|workDate|工作日期|string||
|workDayNum||integer(int32)|integer(int32)|
|workEndMinute1||integer(int32)|integer(int32)|
|workPatternType|工作模式类型描述|string(byte)|string(byte)|
|workPatternTypeDesc|工作模式类型描述|string||
|workStartMinute1||integer(int32)|integer(int32)|


**响应示例**:
```javascript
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
```


## 工作模式删除


**接口地址**:`/work-patterns/{id}`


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
|200|OK||
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


暂无


**响应示例**:
```javascript

```


# 权限系统对接接口


## 根据用户id获得详细信息


**接口地址**:`/auth/{id}`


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
|200|OK|UserDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|account||string||
|avatar||string||
|createUser||integer(int64)|integer(int64)|
|email||string||
|id||integer(int64)|integer(int64)|
|lastLoginTime||string||
|mobile||string||
|name||string||
|orgId||integer(int64)|integer(int64)|
|orgName||string||
|roleNames||array||
|roles||array||
|sex||Sex|Sex|
|&emsp;&emsp;code||string||
|&emsp;&emsp;desc||string||
|stationId||integer(int64)|integer(int64)|
|stationName||string||
|status||boolean||
|superior||integer(int64)|integer(int64)|
|updateUser||integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
```


# 消息相关接口


## 查询消息列表


**接口地址**:`/messages`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统|query|true|integer(int32)||
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息,304:派件相关消息,200：司机端公告，201：司机端系统通知|query|false|integer(int32)||
|isRead|消息是否已读，0：未读，1：已读|query|false|integer(int32)||
|userId|消息接受者|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|消息|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统|integer(int32)|integer(int32)|
|content|消息内容|string||
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，200：司机端公告，201：司机端系统通知|integer(int32)|integer(int32)|
|createUser|创建者|integer(int64)|integer(int64)|
|created|创建时间|string(date-time)|string(date-time)|
|id|主键|integer(int64)|integer(int64)|
|isRead|消息是否已读，0：未读，1：已读|integer(int32)|integer(int32)|
|readTime|读时间|string(date-time)|string(date-time)|
|relevantId|相关id|integer(int64)|integer(int64)|
|title|消息标题|string||
|updateUser|更新者|integer(int64)|integer(int64)|
|updated|更新时间|string(date-time)|string(date-time)|
|userId|消息接受者|integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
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
]
```


## 新增消息


**接口地址**:`/messages`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "bussinessType": 0,
  "content": "",
  "contentType": 0,
  "createUser": 0,
  "relevantId": 0,
  "title": "",
  "updateUser": 0,
  "userId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|messageAddDTO|messageAddDTO|body|true|消息新增|消息新增|
|&emsp;&emsp;bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统||true|integer(int32)||
|&emsp;&emsp;content|消息内容||false|string||
|&emsp;&emsp;contentType|消息类型，300：司机端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，200：司机端公告，201：司机端系统通知||false|integer(int32)||
|&emsp;&emsp;createUser|创建者||false|integer(int64)||
|&emsp;&emsp;relevantId|相关id||false|integer(int64)||
|&emsp;&emsp;title|消息标题||false|string||
|&emsp;&emsp;updateUser|更新者||false|integer(int64)||
|&emsp;&emsp;userId|消息接受者||false|integer(int64)||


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


## 批量已读


**接口地址**:`/messages/batchRead`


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
|ids|ids|body|true|array|integer|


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


## 根据类型查询消息数量


**接口地址**:`/messages/countType`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统|query|true|integer(int32)||
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息,304:派件相关消息,200：司机端公告，201：司机端系统通知|query|false|integer(int32)||
|isRead|消息是否已读，0：未读，1：已读|query|false|integer(int32)||
|userId|消息接受者|query|false|integer(int64)||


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


## 最新消息查询


**接口地址**:`/messages/latestMessage`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统|query|true|integer(int32)||
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息,304:派件相关消息,200：司机端公告，201：司机端系统通知|query|false|integer(int32)||
|isRead|消息是否已读，0：未读，1：已读|query|false|integer(int32)||
|userId|消息接受者|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|最新消息|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，200：司机端公告，201：司机端系统通知|integer(int32)|integer(int32)|
|created|创建时间|string(date-time)|string(date-time)|
|id|主键|integer(int64)|integer(int64)|
|relevantId|相关id|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
	"contentType": 0,
	"created": "",
	"id": 0,
	"relevantId": 0
}
```


## 分页查询消息列表


**接口地址**:`/messages/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统|query|true|integer(int32)||
|page|页码|query|true|integer(int32)||
|pageSize|页面大小|query|true|integer(int32)||
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息,304:派件相关消息,200：司机端公告，201：司机端系统通知|query|false|integer(int32)||
|isRead|消息是否已读，0：未读，1：已读|query|false|integer(int32)||
|userId|消息接受者|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«消息»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|消息|
|&emsp;&emsp;bussinessType|1：用户端，2：司机端，3：快递员端，4：后台管理系统|integer(int32)||
|&emsp;&emsp;content|消息内容|string||
|&emsp;&emsp;contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，200：司机端公告，201：司机端系统通知|integer(int32)||
|&emsp;&emsp;createUser|创建者|integer(int64)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;id|主键|integer(int64)||
|&emsp;&emsp;isRead|消息是否已读，0：未读，1：已读|integer(int32)||
|&emsp;&emsp;readTime|读时间|string(date-time)||
|&emsp;&emsp;relevantId|相关id|integer(int64)||
|&emsp;&emsp;title|消息标题|string||
|&emsp;&emsp;updateUser|更新者|integer(int64)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|&emsp;&emsp;userId|消息接受者|integer(int64)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
}
```


## 全部已读


**接口地址**:`/messages/readAll/{userId}/{contentType}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|contentType|消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，304派件消息|path|true|integer(int32)||
|userId|用户id|path|true|integer(int64)||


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


## 标记已读


**接口地址**:`/messages/{id}`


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


# 行政区域


## 根据id批量查询


**接口地址**:`/area/batch`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|id列表|query|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|AreaDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|areaCode||string||
|cityCode||string||
|first||string||
|id||integer(int64)|integer(int64)|
|lat||string||
|level||integer(int32)|integer(int32)|
|lng||string||
|mergerName||string||
|name||string||
|parentId||integer(int64)|integer(int64)|
|pinyin||string||
|shortName||string||
|zipCode||string||


**响应示例**:
```javascript
[
	{
		"areaCode": "",
		"cityCode": "",
		"first": "",
		"id": 0,
		"lat": "",
		"level": 0,
		"lng": "",
		"mergerName": "",
		"name": "",
		"parentId": 0,
		"pinyin": "",
		"shortName": "",
		"zipCode": ""
	}
]
```


## 根据父级id查询子级行政区域


**接口地址**:`/area/children`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|parentId|父级id|query|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|AreaDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|areaCode||string||
|cityCode||string||
|first||string||
|id||integer(int64)|integer(int64)|
|lat||string||
|level||integer(int32)|integer(int32)|
|lng||string||
|mergerName||string||
|name||string||
|parentId||integer(int64)|integer(int64)|
|pinyin||string||
|shortName||string||
|zipCode||string||


**响应示例**:
```javascript
[
	{
		"areaCode": "",
		"cityCode": "",
		"first": "",
		"id": 0,
		"lat": "",
		"level": 0,
		"lng": "",
		"mergerName": "",
		"name": "",
		"parentId": 0,
		"pinyin": "",
		"shortName": "",
		"zipCode": ""
	}
]
```


## getByCode


**接口地址**:`/area/code/{code}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|code|code|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|AreaDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|areaCode||string||
|cityCode||string||
|first||string||
|id||integer(int64)|integer(int64)|
|lat||string||
|level||integer(int32)|integer(int32)|
|lng||string||
|mergerName||string||
|name||string||
|parentId||integer(int64)|integer(int64)|
|pinyin||string||
|shortName||string||
|zipCode||string||


**响应示例**:
```javascript
{
	"areaCode": "",
	"cityCode": "",
	"first": "",
	"id": 0,
	"lat": "",
	"level": 0,
	"lng": "",
	"mergerName": "",
	"name": "",
	"parentId": 0,
	"pinyin": "",
	"shortName": "",
	"zipCode": ""
}
```


## get


**接口地址**:`/area/{id}`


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
|200|OK|AreaDto|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|areaCode||string||
|cityCode||string||
|first||string||
|id||integer(int64)|integer(int64)|
|lat||string||
|level||integer(int32)|integer(int32)|
|lng||string||
|mergerName||string||
|name||string||
|parentId||integer(int64)|integer(int64)|
|pinyin||string||
|shortName||string||
|zipCode||string||


**响应示例**:
```javascript
{
	"areaCode": "",
	"cityCode": "",
	"first": "",
	"id": 0,
	"lat": "",
	"level": 0,
	"lng": "",
	"mergerName": "",
	"name": "",
	"parentId": 0,
	"pinyin": "",
	"shortName": "",
	"zipCode": ""
}
```


# 通用的消息中间件


## 发送实时消息


**接口地址**:`/mq`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>发送实时消息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|exchange|交换机|query|true|string||
|msg|消息对象（json字符串）|query|true|string||
|routingKey|路由key，非必须|query|false|string||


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


## 发送延迟消息


**接口地址**:`/mq/delay`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>发送延迟消息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|delay|延时时间，单位：毫秒|query|true|integer(int32)||
|exchange|交换机|query|true|string||
|msg|消息对象（json字符串）|query|true|string||
|routingKey|路由key，非必须|query|false|string||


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