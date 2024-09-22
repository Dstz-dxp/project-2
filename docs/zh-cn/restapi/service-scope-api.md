# 神领物流 - 服务范围微服务接口文档


**简介**:神领物流 - 服务范围微服务接口文档


**HOST**:sl-express-ms-service-scope-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 服务范围


## 新增-更新


**接口地址**:`/scopes`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>新增或更新服务服务范围</p>



**请求示例**:


```javascript
{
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
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|serviceScopeDTO|serviceScopeDTO|body|true|ServiceScopeDTO|ServiceScopeDTO|
|&emsp;&emsp;bid|业务id，可以是机构或快递员||true|integer(int64)||
|&emsp;&emsp;created|创建时间||false|integer(int64)||
|&emsp;&emsp;polygon|多边形坐标点，至少3个坐标点，首尾坐标必须相同||true|array|Coordinate|
|&emsp;&emsp;&emsp;&emsp;latitude|||false|number||
|&emsp;&emsp;&emsp;&emsp;longitude|||false|number||
|&emsp;&emsp;type|类型，1-机构，2-快递员||true|integer(int32)||
|&emsp;&emsp;updated|更新时间||false|integer(int64)||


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


## 地址查询服务范围


**接口地址**:`/scopes/address`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>地址查询服务范围</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|address|详细地址，如：北京市昌平区金燕龙办公楼传智教育总部|query|true|string||
|type|类型，1-机构，2-快递员|query|true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|ServiceScopeDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|bid|业务id，可以是机构或快递员|integer(int64)|integer(int64)|
|created|创建时间|integer(int64)|integer(int64)|
|polygon|多边形坐标点，至少3个坐标点，首尾坐标必须相同|array|Coordinate|
|&emsp;&emsp;latitude||number(double)||
|&emsp;&emsp;longitude||number(double)||
|type|类型，1-机构，2-快递员|integer(int32)|integer(int32)|
|updated|更新时间|integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
	{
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
	}
]
```


## 位置查询服务范围


**接口地址**:`/scopes/location`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>位置查询服务范围</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|latitude|纬度|query|true|number(double)||
|longitude|经度|query|true|number(double)||
|type|类型，1-机构，2-快递员|query|true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|ServiceScopeDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|bid|业务id，可以是机构或快递员|integer(int64)|integer(int64)|
|created|创建时间|integer(int64)|integer(int64)|
|polygon|多边形坐标点，至少3个坐标点，首尾坐标必须相同|array|Coordinate|
|&emsp;&emsp;latitude||number(double)||
|&emsp;&emsp;longitude||number(double)||
|type|类型，1-机构，2-快递员|integer(int32)|integer(int32)|
|updated|更新时间|integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
	{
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
	}
]
```


## 查询


**接口地址**:`/scopes/{bid}/{type}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>查询服务范围</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bid|业务id，可以是机构或快递员|path|true|integer(int64)||
|type|类型，1-机构，2-快递员|path|true|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|ServiceScopeDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|bid|业务id，可以是机构或快递员|integer(int64)|integer(int64)|
|created|创建时间|integer(int64)|integer(int64)|
|polygon|多边形坐标点，至少3个坐标点，首尾坐标必须相同|array|Coordinate|
|&emsp;&emsp;latitude||number(double)||
|&emsp;&emsp;longitude||number(double)||
|type|类型，1-机构，2-快递员|integer(int32)|integer(int32)|
|updated|更新时间|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
}
```


## 删除


**接口地址**:`/scopes/{bid}/{type}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>删除服务范围</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|bid|业务id，可以是机构或快递员|path|true|integer(int64)||
|type|类型，1-机构，2-快递员|path|true|integer(int32)||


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