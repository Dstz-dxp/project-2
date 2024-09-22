# 神领物流 - 运输路线微服务接口文档


**简介**:神领物流 - 运输路线微服务接口文档


**HOST**:sl-express-ms-transport-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 成本配置


## 查询成本配置


**接口地址**:`/cost-configuration`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|成本配置|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cost|成本，只支持输入数字，小数点后2位，不能为空\n默认值：干线0.8元、支线1.2元、接驳1.5|number(double)|number(double)|
|transportLineType|线路类型，    TRUNK_LINE(1, "干线", "一级转运中心到一级转运中心"),\n    BRANCH_LINE(2, "支线", "一级转运中心与二级转运中心之间线路"),\n    CONNECT_LINE(3, "接驳路线", "二级转运中心到网点"),|integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
	{
		"cost": 0,
		"transportLineType": 0
	}
]
```


## 保存成本配置


**接口地址**:`/cost-configuration`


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
|dto|dto|body|true|array|成本配置|
|&emsp;&emsp;cost|成本，只支持输入数字，小数点后2位，不能为空\n默认值：干线0.8元、支线1.2元、接驳1.5||true|number(double)||
|&emsp;&emsp;transportLineType|线路类型，    TRUNK_LINE(1, "干线", "一级转运中心到一级转运中心"),\n    BRANCH_LINE(2, "支线", "一级转运中心与二级转运中心之间线路"),\n    CONNECT_LINE(3, "接驳路线", "二级转运中心到网点"),||true|integer(int32)||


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


# 机构服务


## 更新


**接口地址**:`/organs`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>更新机构</p>



**请求示例**:


```javascript
{
  "address": "",
  "extra": "",
  "id": 0,
  "latitude": 0,
  "longitude": 0,
  "managerName": "",
  "name": "",
  "parentId": 0,
  "phone": "",
  "status": true,
  "type": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|organDTO|organDTO|body|true|OrganDTO|OrganDTO|
|&emsp;&emsp;address|地址||true|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储||false|string||
|&emsp;&emsp;id|机构id||true|integer(int64)||
|&emsp;&emsp;latitude|纬度||true|number(double)||
|&emsp;&emsp;longitude|经度||true|number(double)||
|&emsp;&emsp;managerName|负责人||true|string||
|&emsp;&emsp;name|名称||true|string||
|&emsp;&emsp;parentId|父节点id||true|integer(int64)||
|&emsp;&emsp;phone|电话||true|string||
|&emsp;&emsp;status|是否可用||true|boolean||
|&emsp;&emsp;type|类型，1:一级转运，2：二级转运，3:网点||true|integer(int32)||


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


## 查询所有的机构


**接口地址**:`/organs/all`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>查询所有的机构，如果name不为空的按照name模糊查询</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|name|name|query|false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrganDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|address|地址|string||
|extra|扩展字段，以json格式存储|string||
|id|机构id|integer(int64)|integer(int64)|
|latitude|纬度|number(double)|number(double)|
|longitude|经度|number(double)|number(double)|
|managerName|负责人|string||
|name|名称|string||
|parentId|父节点id|integer(int64)|integer(int64)|
|phone|电话|string||
|status|是否可用|boolean||
|type|类型，1:一级转运，2：二级转运，3:网点|integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
	{
		"address": "",
		"extra": "",
		"id": 0,
		"latitude": 0,
		"longitude": 0,
		"managerName": "",
		"name": "",
		"parentId": 0,
		"phone": "",
		"status": true,
		"type": 0
	}
]
```


## 批量查询


**接口地址**:`/organs/ids`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据业务ids查询机构数据</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|机构ids|query|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrganDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|address|地址|string||
|extra|扩展字段，以json格式存储|string||
|id|机构id|integer(int64)|integer(int64)|
|latitude|纬度|number(double)|number(double)|
|longitude|经度|number(double)|number(double)|
|managerName|负责人|string||
|name|名称|string||
|parentId|父节点id|integer(int64)|integer(int64)|
|phone|电话|string||
|status|是否可用|boolean||
|type|类型，1:一级转运，2：二级转运，3:网点|integer(int32)|integer(int32)|


**响应示例**:
```javascript
[
	{
		"address": "",
		"extra": "",
		"id": 0,
		"latitude": 0,
		"longitude": 0,
		"managerName": "",
		"name": "",
		"parentId": 0,
		"phone": "",
		"status": true,
		"type": 0
	}
]
```


## 查询机构树


**接口地址**:`/organs/tree`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>查询机构树</p>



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


## 查询


**接口地址**:`/organs/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据业务id查询机构数据</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|机构id|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|OrganDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|address|地址|string||
|extra|扩展字段，以json格式存储|string||
|id|机构id|integer(int64)|integer(int64)|
|latitude|纬度|number(double)|number(double)|
|longitude|经度|number(double)|number(double)|
|managerName|负责人|string||
|name|名称|string||
|parentId|父节点id|integer(int64)|integer(int64)|
|phone|电话|string||
|status|是否可用|boolean||
|type|类型，1:一级转运，2：二级转运，3:网点|integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"address": "",
	"extra": "",
	"id": 0,
	"latitude": 0,
	"longitude": 0,
	"managerName": "",
	"name": "",
	"parentId": 0,
	"phone": "",
	"status": true,
	"type": 0
}
```


# 物流路线


## 新增路线


**接口地址**:`/transports`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>新增路线，干线：起点终点无顺序，支线：起点必须是二级转运中心，接驳路线：起点必须是网点</p>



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
|transportLineDTO|transportLineDTO|body|true|TransportLineDTO|TransportLineDTO|
|&emsp;&emsp;cost|成本||false|number(double)||
|&emsp;&emsp;created|创建时间||false|integer(int64)||
|&emsp;&emsp;distance|距离，单位：米||false|number(double)||
|&emsp;&emsp;endOrganId|终点机构id||false|integer(int64)||
|&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储||false|string||
|&emsp;&emsp;id|名称||true|integer(int64)||
|&emsp;&emsp;name|路线名称||false|string||
|&emsp;&emsp;number|编号||false|string||
|&emsp;&emsp;startOrganId|起点机构id||false|integer(int64)||
|&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;time|时间，单位：秒||false|number(double)||
|&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线||true|integer(int32)||
|&emsp;&emsp;updated|修改时间||false|integer(int64)||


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


## 更新路线


**接口地址**:`/transports`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>更新路线，可更新字段：cost、name、distance、time、extra，更新数据时id不能为空</p>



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
|transportLineDTO|transportLineDTO|body|true|TransportLineDTO|TransportLineDTO|
|&emsp;&emsp;cost|成本||false|number(double)||
|&emsp;&emsp;created|创建时间||false|integer(int64)||
|&emsp;&emsp;distance|距离，单位：米||false|number(double)||
|&emsp;&emsp;endOrganId|终点机构id||false|integer(int64)||
|&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储||false|string||
|&emsp;&emsp;id|名称||true|integer(int64)||
|&emsp;&emsp;name|路线名称||false|string||
|&emsp;&emsp;number|编号||false|string||
|&emsp;&emsp;startOrganId|起点机构id||false|integer(int64)||
|&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回||false|string||
|&emsp;&emsp;time|时间，单位：秒||false|number(double)||
|&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线||true|integer(int32)||
|&emsp;&emsp;updated|修改时间||false|integer(int64)||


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


## 根据调度策略查询路线


**接口地址**:`/transports/dispatchMethod/{startId}/{endId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据调度策略选择最短路线或者成本最低路线</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|endId|结束网点业务id|path|true|integer(int64)||
|startId|开始网点业务id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportLineNodeDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cost|路线成本|number(double)|number(double)|
|nodeList|节点列表|array|OrganDTO|
|&emsp;&emsp;address|地址|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|机构id|integer(int64)||
|&emsp;&emsp;latitude|纬度|number(double)||
|&emsp;&emsp;longitude|经度|number(double)||
|&emsp;&emsp;managerName|负责人|string||
|&emsp;&emsp;name|名称|string||
|&emsp;&emsp;parentId|父节点id|integer(int64)||
|&emsp;&emsp;phone|电话|string||
|&emsp;&emsp;status|是否可用|boolean||
|&emsp;&emsp;type|类型，1:一级转运，2：二级转运，3:网点|integer(int32)||


**响应示例**:
```javascript
{
	"cost": 0,
	"nodeList": [
		{
			"address": "",
			"extra": "",
			"id": 0,
			"latitude": 0,
			"longitude": 0,
			"managerName": "",
			"name": "",
			"parentId": 0,
			"phone": "",
			"status": true,
			"type": 0
		}
	]
}
```


## 根据ids批量查询路线


**接口地址**:`/transports/list`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据ids批量查询路线</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|ids|路线id列表|query|true|array|integer|


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportLineDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cost|成本|number(double)|number(double)|
|created|创建时间|integer(int64)|integer(int64)|
|distance|距离，单位：米|number(double)|number(double)|
|endOrganId|终点机构id|integer(int64)|integer(int64)|
|endOrganName|终点机构名称，只有在查询时返回|string||
|extra|扩展字段，以json格式存储|string||
|id|名称|integer(int64)|integer(int64)|
|name|路线名称|string||
|number|编号|string||
|startOrganId|起点机构id|integer(int64)|integer(int64)|
|startOrganName|起点机构名称，只有在查询时返回|string||
|time|时间，单位：秒|number(double)|number(double)|
|type|类型，1:干线，2：支线，3:接驳路线|integer(int32)|integer(int32)|
|updated|修改时间|integer(int64)|integer(int64)|


**响应示例**:
```javascript
[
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
]
```


## 成本最低的路线


**接口地址**:`/transports/lowest/{startId}/{endId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>查询两个网点之间成本最低的路线，最大查询深度为：10</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|endId|结束网点业务id|path|true|integer(int64)||
|startId|开始网点业务id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportLineNodeDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cost|路线成本|number(double)|number(double)|
|nodeList|节点列表|array|OrganDTO|
|&emsp;&emsp;address|地址|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|机构id|integer(int64)||
|&emsp;&emsp;latitude|纬度|number(double)||
|&emsp;&emsp;longitude|经度|number(double)||
|&emsp;&emsp;managerName|负责人|string||
|&emsp;&emsp;name|名称|string||
|&emsp;&emsp;parentId|父节点id|integer(int64)||
|&emsp;&emsp;phone|电话|string||
|&emsp;&emsp;status|是否可用|boolean||
|&emsp;&emsp;type|类型，1:一级转运，2：二级转运，3:网点|integer(int32)||


**响应示例**:
```javascript
{
	"cost": 0,
	"nodeList": [
		{
			"address": "",
			"extra": "",
			"id": 0,
			"latitude": 0,
			"longitude": 0,
			"managerName": "",
			"name": "",
			"parentId": 0,
			"phone": "",
			"status": true,
			"type": 0
		}
	]
}
```


## 分页查询路线


**接口地址**:`/transports/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:<p>分页查询路线，如果有条件就进行筛选查询</p>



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
|transportLineSearchDTO|transportLineSearchDTO|body|true|TransportLineSearchDTO|TransportLineSearchDTO|
|&emsp;&emsp;endOrganId|终点机构id||false|integer(int64)||
|&emsp;&emsp;name|路线名称||false|string||
|&emsp;&emsp;number|编号||false|string||
|&emsp;&emsp;page|页数||false|integer(int32)||
|&emsp;&emsp;pageSize|页数大小||false|integer(int32)||
|&emsp;&emsp;startOrganId|起点机构id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«TransportLineDTO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|TransportLineDTO|
|&emsp;&emsp;cost|成本|number(double)||
|&emsp;&emsp;created|创建时间|integer(int64)||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;endOrganId|终点机构id|integer(int64)||
|&emsp;&emsp;endOrganName|终点机构名称，只有在查询时返回|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|名称|integer(int64)||
|&emsp;&emsp;name|路线名称|string||
|&emsp;&emsp;number|编号|string||
|&emsp;&emsp;startOrganId|起点机构id|integer(int64)||
|&emsp;&emsp;startOrganName|起点机构名称，只有在查询时返回|string||
|&emsp;&emsp;time|时间，单位：秒|number(double)||
|&emsp;&emsp;type|类型，1:干线，2：支线，3:接驳路线|integer(int32)||
|&emsp;&emsp;updated|修改时间|integer(int64)||
|page|页码|integer(int32)|integer(int32)|
|pageSize|页尺寸|integer(int32)|integer(int32)|
|pages|总页数|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
}
```


## 根据id查询路线


**接口地址**:`/transports/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据id查询路线</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|路线id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportLineDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cost|成本|number(double)|number(double)|
|created|创建时间|integer(int64)|integer(int64)|
|distance|距离，单位：米|number(double)|number(double)|
|endOrganId|终点机构id|integer(int64)|integer(int64)|
|endOrganName|终点机构名称，只有在查询时返回|string||
|extra|扩展字段，以json格式存储|string||
|id|名称|integer(int64)|integer(int64)|
|name|路线名称|string||
|number|编号|string||
|startOrganId|起点机构id|integer(int64)|integer(int64)|
|startOrganName|起点机构名称，只有在查询时返回|string||
|time|时间，单位：秒|number(double)|number(double)|
|type|类型，1:干线，2：支线，3:接驳路线|integer(int32)|integer(int32)|
|updated|修改时间|integer(int64)|integer(int64)|


**响应示例**:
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


## 删除路线


**接口地址**:`/transports/{id}`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>删除路线，单向删除</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|路线id|path|true|integer(int64)||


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


## 最短的路线


**接口地址**:`/transports/{startId}/{endId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>查询两个网点之间最短的路线，最大查询深度为：10</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|endId|结束网点业务id|path|true|integer(int64)||
|startId|开始网点业务id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportLineNodeDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|cost|路线成本|number(double)|number(double)|
|nodeList|节点列表|array|OrganDTO|
|&emsp;&emsp;address|地址|string||
|&emsp;&emsp;extra|扩展字段，以json格式存储|string||
|&emsp;&emsp;id|机构id|integer(int64)||
|&emsp;&emsp;latitude|纬度|number(double)||
|&emsp;&emsp;longitude|经度|number(double)||
|&emsp;&emsp;managerName|负责人|string||
|&emsp;&emsp;name|名称|string||
|&emsp;&emsp;parentId|父节点id|integer(int64)||
|&emsp;&emsp;phone|电话|string||
|&emsp;&emsp;status|是否可用|boolean||
|&emsp;&emsp;type|类型，1:一级转运，2：二级转运，3:网点|integer(int32)||


**响应示例**:
```javascript
{
	"cost": 0,
	"nodeList": [
		{
			"address": "",
			"extra": "",
			"id": 0,
			"latitude": 0,
			"longitude": 0,
			"managerName": "",
			"name": "",
			"parentId": 0,
			"phone": "",
			"status": true,
			"type": 0
		}
	]
}
```


# 调度配置


## 查询调度配置


**接口地址**:`/dispatch-configuration`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|调度配置|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|dispatchMethod|调度方式，1转运次数最少，2成本最低；默认成本最低|integer(int32)|integer(int32)|
|dispatchTime|调度时间，单位：小时。分配运输任务的提前量，限定1-48小时|integer(int32)|integer(int32)|


**响应示例**:
```javascript
{
	"dispatchMethod": 0,
	"dispatchTime": 0
}
```


## 保存调度配置


**接口地址**:`/dispatch-configuration`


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
|dto|dto|body|true|调度配置|调度配置|
|&emsp;&emsp;dispatchMethod|调度方式，1转运次数最少，2成本最低；默认成本最低||true|integer(int32)||
|&emsp;&emsp;dispatchTime|调度时间，单位：小时。分配运输任务的提前量，限定1-48小时||true|integer(int32)||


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