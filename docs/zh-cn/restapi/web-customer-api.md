# 神领物流 - 用户端微服务接口文档


**简介**:神领物流 - 用户端微服务接口文档


**HOST**:sl-express-gateway.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 地址簿


## 新增


**接口地址**:`/customer/address`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "address": "",
  "city": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "cityId": 0,
  "companyName": "",
  "county": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "countyId": 0,
  "created": "",
  "extensionNumber": "",
  "id": 0,
  "isDefault": 0,
  "isShow": 0,
  "name": "",
  "phoneNumber": "",
  "province": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "provinceId": 0,
  "type": 0,
  "updated": "",
  "userId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|AddressBookVO|AddressBookVO|
|&emsp;&emsp;address|详细地址||false|string||
|&emsp;&emsp;city|所属城市||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;cityId|市ID||false|integer(int64)||
|&emsp;&emsp;companyName|公司名称||false|string||
|&emsp;&emsp;county|所属区县||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;countyId|区ID||false|integer(int64)||
|&emsp;&emsp;created|创建时间||false|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号||false|string||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认||false|integer(int32)||
|&emsp;&emsp;isShow|||false|integer(int32)||
|&emsp;&emsp;name|名字||false|string||
|&emsp;&emsp;phoneNumber|手机号||false|string||
|&emsp;&emsp;province|所属省份||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;provinceId|省ID||false|integer(int64)||
|&emsp;&emsp;type| 地址簿类型  1寄件 2收件||false|integer(int32)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||
|&emsp;&emsp;userId|用户id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«AddressBookVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|AddressBookVO|AddressBookVO|
|&emsp;&emsp;address|详细地址|string||
|&emsp;&emsp;city|所属城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;cityId|市ID|integer(int64)||
|&emsp;&emsp;companyName|公司名称|string||
|&emsp;&emsp;county|所属区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;countyId|区ID|integer(int64)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号|string||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认|integer(int32)||
|&emsp;&emsp;isShow||integer(int32)||
|&emsp;&emsp;name|名字|string||
|&emsp;&emsp;phoneNumber|手机号|string||
|&emsp;&emsp;province|所属省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;provinceId|省ID|integer(int64)||
|&emsp;&emsp;type| 地址簿类型  1寄件 2收件|integer(int32)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|&emsp;&emsp;userId|用户id|integer(int64)||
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
		"cityId": 0,
		"companyName": "",
		"county": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"countyId": 0,
		"created": "",
		"extensionNumber": "",
		"id": 0,
		"isDefault": 0,
		"isShow": 0,
		"name": "",
		"phoneNumber": "",
		"province": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"provinceId": 0,
		"type": 0,
		"updated": "",
		"userId": 0
	},
	"msg": ""
}
```


## 修改


**接口地址**:`/customer/address`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "address": "",
  "city": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "cityId": 0,
  "companyName": "",
  "county": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "countyId": 0,
  "created": "",
  "extensionNumber": "",
  "id": 0,
  "isDefault": 0,
  "isShow": 0,
  "name": "",
  "phoneNumber": "",
  "province": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "provinceId": 0,
  "type": 0,
  "updated": "",
  "userId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|AddressBookVO|AddressBookVO|
|&emsp;&emsp;address|详细地址||false|string||
|&emsp;&emsp;city|所属城市||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;cityId|市ID||false|integer(int64)||
|&emsp;&emsp;companyName|公司名称||false|string||
|&emsp;&emsp;county|所属区县||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;countyId|区ID||false|integer(int64)||
|&emsp;&emsp;created|创建时间||false|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号||false|string||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认||false|integer(int32)||
|&emsp;&emsp;isShow|||false|integer(int32)||
|&emsp;&emsp;name|名字||false|string||
|&emsp;&emsp;phoneNumber|手机号||false|string||
|&emsp;&emsp;province|所属省份||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;provinceId|省ID||false|integer(int64)||
|&emsp;&emsp;type| 地址簿类型  1寄件 2收件||false|integer(int32)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||
|&emsp;&emsp;userId|用户id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«AddressBookVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|AddressBookVO|AddressBookVO|
|&emsp;&emsp;address|详细地址|string||
|&emsp;&emsp;city|所属城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;cityId|市ID|integer(int64)||
|&emsp;&emsp;companyName|公司名称|string||
|&emsp;&emsp;county|所属区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;countyId|区ID|integer(int64)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号|string||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认|integer(int32)||
|&emsp;&emsp;isShow||integer(int32)||
|&emsp;&emsp;name|名字|string||
|&emsp;&emsp;phoneNumber|手机号|string||
|&emsp;&emsp;province|所属省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;provinceId|省ID|integer(int64)||
|&emsp;&emsp;type| 地址簿类型  1寄件 2收件|integer(int32)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|&emsp;&emsp;userId|用户id|integer(int64)||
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
		"cityId": 0,
		"companyName": "",
		"county": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"countyId": 0,
		"created": "",
		"extensionNumber": "",
		"id": 0,
		"isDefault": 0,
		"isShow": 0,
		"name": "",
		"phoneNumber": "",
		"province": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"provinceId": 0,
		"type": 0,
		"updated": "",
		"userId": 0
	},
	"msg": ""
}
```


## 删除


**接口地址**:`/customer/address`


**请求方式**:`DELETE`


**请求数据类型**:`application/x-www-form-urlencoded`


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


## 默认


**接口地址**:`/customer/address/defaultAddress`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«AddressBookVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|AddressBookVO|AddressBookVO|
|&emsp;&emsp;address|详细地址|string||
|&emsp;&emsp;city|所属城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;cityId|市ID|integer(int64)||
|&emsp;&emsp;companyName|公司名称|string||
|&emsp;&emsp;county|所属区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;countyId|区ID|integer(int64)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号|string||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认|integer(int32)||
|&emsp;&emsp;isShow||integer(int32)||
|&emsp;&emsp;name|名字|string||
|&emsp;&emsp;phoneNumber|手机号|string||
|&emsp;&emsp;province|所属省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;provinceId|省ID|integer(int64)||
|&emsp;&emsp;type| 地址簿类型  1寄件 2收件|integer(int32)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|&emsp;&emsp;userId|用户id|integer(int64)||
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
		"cityId": 0,
		"companyName": "",
		"county": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"countyId": 0,
		"created": "",
		"extensionNumber": "",
		"id": 0,
		"isDefault": 0,
		"isShow": 0,
		"name": "",
		"phoneNumber": "",
		"province": {
			"id": 0,
			"lat": "",
			"lng": "",
			"mutiPoints": [],
			"name": ""
		},
		"provinceId": 0,
		"type": 0,
		"updated": "",
		"userId": 0
	},
	"msg": ""
}
```


## 明细


**接口地址**:`/customer/address/detail/{id}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|id|主键|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«AddressBookDTO»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|AddressBookDTO|AddressBookDTO|
|&emsp;&emsp;address|详细地址|string||
|&emsp;&emsp;cityId|市ID|integer(int64)||
|&emsp;&emsp;companyName|公司名称|string||
|&emsp;&emsp;countyId|区ID|integer(int64)||
|&emsp;&emsp;created|创建时间|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号|string||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认|integer(int32)||
|&emsp;&emsp;isShow||integer(int32)||
|&emsp;&emsp;name|名字|string||
|&emsp;&emsp;phoneNumber|手机号|string||
|&emsp;&emsp;provinceId|省ID|integer(int64)||
|&emsp;&emsp;type||integer(int32)||
|&emsp;&emsp;updated|更新时间|string(date-time)||
|&emsp;&emsp;userId|用户id|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"address": "",
		"cityId": 0,
		"companyName": "",
		"countyId": 0,
		"created": "",
		"extensionNumber": "",
		"id": 0,
		"isDefault": 0,
		"isShow": 0,
		"name": "",
		"phoneNumber": "",
		"provinceId": 0,
		"type": 0,
		"updated": "",
		"userId": 0
	},
	"msg": ""
}
```


## 下单地址保存


**接口地址**:`/customer/address/orderAddress`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "address": "",
  "city": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "cityId": 0,
  "companyName": "",
  "county": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "countyId": 0,
  "created": "",
  "extensionNumber": "",
  "id": 0,
  "isDefault": 0,
  "isShow": 0,
  "name": "",
  "phoneNumber": "",
  "province": {
    "id": 0,
    "lat": "",
    "lng": "",
    "mutiPoints": [],
    "name": ""
  },
  "provinceId": 0,
  "type": 0,
  "updated": "",
  "userId": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|addressBook|addressBook|body|true|AddressBookVO|AddressBookVO|
|&emsp;&emsp;address|详细地址||false|string||
|&emsp;&emsp;city|所属城市||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;cityId|市ID||false|integer(int64)||
|&emsp;&emsp;companyName|公司名称||false|string||
|&emsp;&emsp;county|所属区县||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;countyId|区ID||false|integer(int64)||
|&emsp;&emsp;created|创建时间||false|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号||false|string||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认||false|integer(int32)||
|&emsp;&emsp;isShow|||false|integer(int32)||
|&emsp;&emsp;name|名字||false|string||
|&emsp;&emsp;phoneNumber|手机号||false|string||
|&emsp;&emsp;province|所属省份||false|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;lat|纬度||false|string||
|&emsp;&emsp;&emsp;&emsp;lng|经度||false|string||
|&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合||false|array|array|
|&emsp;&emsp;&emsp;&emsp;name|行政名称||false|string||
|&emsp;&emsp;provinceId|省ID||false|integer(int64)||
|&emsp;&emsp;type| 地址簿类型  1寄件 2收件||false|integer(int32)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||
|&emsp;&emsp;userId|用户id||false|integer(int64)||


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


## 地址簿分页查询


**接口地址**:`/customer/address/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|当前页数|query|true|integer(int32)||
|pageSize|每页条数|query|true|integer(int32)||
|keyword|搜索条件|query|false|string||
|type|地址薄类型 1寄件 2收件|query|false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«分页数据消息体«AddressBookVO»»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|分页数据消息体«AddressBookVO»|分页数据消息体«AddressBookVO»|
|&emsp;&emsp;counts|总条目数|integer(int64)||
|&emsp;&emsp;items|数据列表|array|AddressBookVO|
|&emsp;&emsp;&emsp;&emsp;address|详细地址|string||
|&emsp;&emsp;&emsp;&emsp;city|所属城市|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;cityId|市ID|integer||
|&emsp;&emsp;&emsp;&emsp;companyName|公司名称|string||
|&emsp;&emsp;&emsp;&emsp;county|所属区县|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;countyId|区ID|integer||
|&emsp;&emsp;&emsp;&emsp;created|创建时间|string||
|&emsp;&emsp;&emsp;&emsp;extensionNumber|分机号|string||
|&emsp;&emsp;&emsp;&emsp;id||integer||
|&emsp;&emsp;&emsp;&emsp;isDefault|是否默认  1默认|integer||
|&emsp;&emsp;&emsp;&emsp;isShow||integer||
|&emsp;&emsp;&emsp;&emsp;name|名字|string||
|&emsp;&emsp;&emsp;&emsp;phoneNumber|手机号|string||
|&emsp;&emsp;&emsp;&emsp;province|所属省份|行政区域简要信息|行政区域简要信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lat|纬度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;lng|经度|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;mutiPoints|多边形经纬度坐标集合|array|array|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|行政名称|string||
|&emsp;&emsp;&emsp;&emsp;provinceId|省ID|integer||
|&emsp;&emsp;&emsp;&emsp;type| 地址簿类型  1寄件 2收件|integer||
|&emsp;&emsp;&emsp;&emsp;updated|更新时间|string||
|&emsp;&emsp;&emsp;&emsp;userId|用户id|integer||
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
				"address": "",
				"city": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"cityId": 0,
				"companyName": "",
				"county": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"countyId": 0,
				"created": "",
				"extensionNumber": "",
				"id": 0,
				"isDefault": 0,
				"isShow": 0,
				"name": "",
				"phoneNumber": "",
				"province": {
					"id": 0,
					"lat": "",
					"lng": "",
					"mutiPoints": [],
					"name": ""
				},
				"provinceId": 0,
				"type": 0,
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


# 用户管理


## 登录


**接口地址**:`/customer/user/login`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "code": "",
  "phoneCode": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|userLoginRequestVO|userLoginRequestVO|body|true|UserLoginRequestVO|UserLoginRequestVO|
|&emsp;&emsp;code|登录临时凭证||false|string||
|&emsp;&emsp;phoneCode|手机号临时凭证||false|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«UserLoginVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|UserLoginVO|UserLoginVO|
|&emsp;&emsp;accessToken|短令牌，有效期较短|string||
|&emsp;&emsp;binding|是否绑定手机号 0否 1是|integer(int32)||
|&emsp;&emsp;openid|微信唯一标识符|string||
|&emsp;&emsp;refreshToken|长令牌，有效期较长|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"accessToken": "",
		"binding": 0,
		"openid": "",
		"refreshToken": ""
	},
	"msg": ""
}
```


## 我的信息


**接口地址**:`/customer/user/profile`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


暂无


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«MemberVO»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|MemberVO|MemberVO|
|&emsp;&emsp;birthday|生日,1995-09-01|string||
|&emsp;&emsp;idCardNo||string||
|&emsp;&emsp;idCardNoVerify||integer(int32)||
|&emsp;&emsp;name||string||
|&emsp;&emsp;phone||string||
|&emsp;&emsp;sex|性别,1-男，0-女|integer(int32)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"birthday": "",
		"idCardNo": "",
		"idCardNoVerify": 0,
		"name": "",
		"phone": "",
		"sex": 0
	},
	"msg": ""
}
```


## 更新个人信息


**接口地址**:`/customer/user/profile`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "birthday": "",
  "idCardNo": "",
  "idCardNoVerify": 0,
  "name": "",
  "phone": "",
  "sex": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|MemberVO|MemberVO|
|&emsp;&emsp;birthday|生日,1995-09-01||false|string||
|&emsp;&emsp;idCardNo|||false|string||
|&emsp;&emsp;idCardNoVerify|||false|integer(int32)||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;phone|||false|string||
|&emsp;&emsp;sex|性别,1-男，0-女||false|integer(int32)||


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


## 解除我的信息


**接口地址**:`/customer/user/profile`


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


## 实名认证


**接口地址**:`/customer/user/realNameVerify`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "flag": true,
  "idCard": "",
  "name": "",
  "sex": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|verifyVo|verifyVo|body|true|实名认证|实名认证|
|&emsp;&emsp;flag|是否通过实名认证||false|boolean||
|&emsp;&emsp;idCard|身份证号||false|string||
|&emsp;&emsp;name|姓名||false|string||
|&emsp;&emsp;sex|性别,1-男，0-女||false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«实名认证»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|实名认证|实名认证|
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


## 刷新token


**接口地址**:`/customer/user/refresh`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|refresh_token|refresh_token|header|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«UserLoginVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|UserLoginVO|UserLoginVO|
|&emsp;&emsp;accessToken|短令牌，有效期较短|string||
|&emsp;&emsp;binding|是否绑定手机号 0否 1是|integer(int32)||
|&emsp;&emsp;openid|微信唯一标识符|string||
|&emsp;&emsp;refreshToken|长令牌，有效期较长|string||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"accessToken": "",
		"binding": 0,
		"openid": "",
		"refreshToken": ""
	},
	"msg": ""
}
```


# 行政机构


## 根据父id获取地址信息


**接口地址**:`/customer/areas/children`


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


## 下单


**接口地址**:`/customer/order-manager/order`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "goodNum": 0,
  "goodsName": "",
  "goodsType": "",
  "mark": "",
  "measureHigh": 0,
  "measureLong": 0,
  "measureWidth": 0,
  "payMethod": 0,
  "pickUpTime": "",
  "pickupType": 0,
  "receiptAddress": 0,
  "sendAddress": 0,
  "totalVolume": 0,
  "totalWeight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|MailingSaveVO|MailingSaveVO|
|&emsp;&emsp;goodNum|物品数量||false|integer(int32)||
|&emsp;&emsp;goodsName|物品名称||false|string||
|&emsp;&emsp;goodsType|物品类型||false|string||
|&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;measureHigh|高，单位cm||false|integer(int32)||
|&emsp;&emsp;measureLong|长，单位cm||false|integer(int32)||
|&emsp;&emsp;measureWidth|宽，单位cm||false|integer(int32)||
|&emsp;&emsp;payMethod|付款方式,1.预结2到付||false|integer(int32)||
|&emsp;&emsp;pickUpTime|取件时间||false|string||
|&emsp;&emsp;pickupType|取件方式||false|integer(int32)||
|&emsp;&emsp;receiptAddress|收件方地址簿id||false|integer(int64)||
|&emsp;&emsp;sendAddress|发件方地址簿id||false|integer(int64)||
|&emsp;&emsp;totalVolume|货品总体积||false|number||
|&emsp;&emsp;totalWeight|货品总重量||false|number||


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
|&emsp;&emsp;barCode|条形码内容 base64编码 png格式|string||
|&emsp;&emsp;baseFreight|基础运费|number(double)||
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;createTime|下单时间|string(date-time)||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计取件时间|string(date-time)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;memberId|客户id|integer(int64)||
|&emsp;&emsp;orderCargoVOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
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
|&emsp;&emsp;transportOrderId|运单ID|string||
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
		"barCode": "",
		"baseFreight": 0,
		"continuousWeight": 0,
		"createTime": "",
		"distance": 0,
		"estimatedArrivalTime": "",
		"estimatedStartTime": "",
		"firstWeight": 0,
		"id": 0,
		"memberId": 0,
		"orderCargoVOS": [
			{
				"cargoBarcode": "",
				"cargoValue": 0,
				"goodsType": {
					"defaultVolume": 0,
					"defaultWeight": 0,
					"id": 0,
					"name": "",
					"remark": "",
					"status": 0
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
		"transportOrderId": "",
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


## 取消


**接口地址**:`/customer/order-manager/order/cancel/{id}`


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


## 数量统计


**接口地址**:`/customer/order-manager/order/count`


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


## 删除


**接口地址**:`/customer/order-manager/order/del/{id}`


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


## 获取订单分页数据


**接口地址**:`/customer/order-manager/order/page`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "createTime": "",
  "keyword": "",
  "mailType": 0,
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
|&emsp;&emsp;keyword|搜索关键词||false|string||
|&emsp;&emsp;mailType|下单类型 1 寄件用户 2收件用户||false|integer(int32)||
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
|&emsp;&emsp;&emsp;&emsp;barCode|条形码内容 base64编码 png格式|string||
|&emsp;&emsp;&emsp;&emsp;baseFreight|基础运费|number||
|&emsp;&emsp;&emsp;&emsp;continuousWeight|续重价格|number||
|&emsp;&emsp;&emsp;&emsp;createTime|下单时间|string||
|&emsp;&emsp;&emsp;&emsp;distance|距离，单位：米|number||
|&emsp;&emsp;&emsp;&emsp;estimatedArrivalTime|预计到达时间|string||
|&emsp;&emsp;&emsp;&emsp;estimatedStartTime|预计取件时间|string||
|&emsp;&emsp;&emsp;&emsp;firstWeight|首重价格|number||
|&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;memberId|客户id|integer||
|&emsp;&emsp;&emsp;&emsp;orderCargoVOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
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
|&emsp;&emsp;&emsp;&emsp;transportOrderId|运单ID|string||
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
				"barCode": "",
				"baseFreight": 0,
				"continuousWeight": 0,
				"createTime": "",
				"distance": 0,
				"estimatedArrivalTime": "",
				"estimatedStartTime": "",
				"firstWeight": 0,
				"id": 0,
				"memberId": 0,
				"orderCargoVOS": [
					{
						"cargoBarcode": "",
						"cargoValue": 0,
						"goodsType": {
							"defaultVolume": 0,
							"defaultWeight": 0,
							"id": 0,
							"name": "",
							"remark": "",
							"status": 0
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
				"transportOrderId": "",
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


## 支付


**接口地址**:`/customer/order-manager/order/pay`


**请求方式**:`PUT`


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
|200|OK|R«支付相关数据»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|支付相关数据|支付相关数据|
|&emsp;&emsp;placeOrderJson|统一下单返回信息json【用于生产二维码、Android ios唤醒支付等】|string||
|&emsp;&emsp;placeOrderMsg|统一下单返回信息，预支付编号|string||
|&emsp;&emsp;tradingChannel|支付渠道【支付宝、微信、现金、免单挂账】|string||
|&emsp;&emsp;tradingOrderNo|交易系统订单号【对于三方来说：商户订单】|integer(int64)||
|msg|提示消息|string||


**响应示例**:
```javascript
{
	"code": 0,
	"data": {
		"placeOrderJson": "",
		"placeOrderMsg": "",
		"tradingChannel": "",
		"tradingOrderNo": 0
	},
	"msg": ""
}
```


## 预估总价


**接口地址**:`/customer/order-manager/order/totalPrice`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "goodNum": 0,
  "goodsName": "",
  "goodsType": "",
  "mark": "",
  "measureHigh": 0,
  "measureLong": 0,
  "measureWidth": 0,
  "payMethod": 0,
  "pickUpTime": "",
  "pickupType": 0,
  "receiptAddress": 0,
  "sendAddress": 0,
  "totalVolume": 0,
  "totalWeight": 0
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|vo|vo|body|true|MailingSaveVO|MailingSaveVO|
|&emsp;&emsp;goodNum|物品数量||false|integer(int32)||
|&emsp;&emsp;goodsName|物品名称||false|string||
|&emsp;&emsp;goodsType|物品类型||false|string||
|&emsp;&emsp;mark|备注||false|string||
|&emsp;&emsp;measureHigh|高，单位cm||false|integer(int32)||
|&emsp;&emsp;measureLong|长，单位cm||false|integer(int32)||
|&emsp;&emsp;measureWidth|宽，单位cm||false|integer(int32)||
|&emsp;&emsp;payMethod|付款方式,1.预结2到付||false|integer(int32)||
|&emsp;&emsp;pickUpTime|取件时间||false|string||
|&emsp;&emsp;pickupType|取件方式||false|integer(int32)||
|&emsp;&emsp;receiptAddress|收件方地址簿id||false|integer(int64)||
|&emsp;&emsp;sendAddress|发件方地址簿id||false|integer(int64)||
|&emsp;&emsp;totalVolume|货品总体积||false|number||
|&emsp;&emsp;totalWeight|货品总重量||false|number||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|R«OrderCarriageVO»|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|code|状态编码：200-成功，非200 -> 失败|integer(int32)|integer(int32)|
|data|响应数据|OrderCarriageVO|OrderCarriageVO|
|&emsp;&emsp;associatedCityList|关联城市：1-全国，2-京津冀，3-江浙沪，4-川渝，5-黑吉辽|array|string|
|&emsp;&emsp;baseFreight|基础运费|number(double)||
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
		"baseFreight": 0,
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


## 获取运单轨迹详情


**接口地址**:`/customer/order-manager/order/track/{id}`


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


## 获取订单详情


**接口地址**:`/customer/order-manager/order/{id}`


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
|&emsp;&emsp;barCode|条形码内容 base64编码 png格式|string||
|&emsp;&emsp;baseFreight|基础运费|number(double)||
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;createTime|下单时间|string(date-time)||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计取件时间|string(date-time)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;memberId|客户id|integer(int64)||
|&emsp;&emsp;orderCargoVOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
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
|&emsp;&emsp;transportOrderId|运单ID|string||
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
		"barCode": "",
		"baseFreight": 0,
		"continuousWeight": 0,
		"createTime": "",
		"distance": 0,
		"estimatedArrivalTime": "",
		"estimatedStartTime": "",
		"firstWeight": 0,
		"id": 0,
		"memberId": 0,
		"orderCargoVOS": [
			{
				"cargoBarcode": "",
				"cargoValue": 0,
				"goodsType": {
					"defaultVolume": 0,
					"defaultWeight": 0,
					"id": 0,
					"name": "",
					"remark": "",
					"status": 0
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
		"transportOrderId": "",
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


**接口地址**:`/customer/order-manager/order/{id}`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "barCode": "",
  "baseFreight": 0,
  "continuousWeight": 0,
  "createTime": "",
  "distance": 0,
  "estimatedArrivalTime": "",
  "estimatedStartTime": "",
  "firstWeight": 0,
  "id": 0,
  "memberId": 0,
  "orderCargoVOS": [
    {
      "cargoBarcode": "",
      "cargoValue": 0,
      "goodsType": {
        "defaultVolume": 0,
        "defaultWeight": 0,
        "id": 0,
        "name": "",
        "remark": "",
        "status": 0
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
  "transportOrderId": "",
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
|&emsp;&emsp;barCode|条形码内容 base64编码 png格式||false|string||
|&emsp;&emsp;baseFreight|基础运费||false|number(double)||
|&emsp;&emsp;continuousWeight|续重价格||false|number(double)||
|&emsp;&emsp;createTime|下单时间||false|string(date-time)||
|&emsp;&emsp;distance|距离，单位：米||false|number(double)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间||false|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计取件时间||false|string(date-time)||
|&emsp;&emsp;firstWeight|首重价格||false|number(double)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;memberId|客户id||false|integer(int64)||
|&emsp;&emsp;orderCargoVOS|货品集合||false|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码||false|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值||false|number||
|&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息||false|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer||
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
|&emsp;&emsp;transportOrderId|运单ID||false|string||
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
|&emsp;&emsp;barCode|条形码内容 base64编码 png格式|string||
|&emsp;&emsp;baseFreight|基础运费|number(double)||
|&emsp;&emsp;continuousWeight|续重价格|number(double)||
|&emsp;&emsp;createTime|下单时间|string(date-time)||
|&emsp;&emsp;distance|距离，单位：米|number(double)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计取件时间|string(date-time)||
|&emsp;&emsp;firstWeight|首重价格|number(double)||
|&emsp;&emsp;id|id|integer(int64)||
|&emsp;&emsp;memberId|客户id|integer(int64)||
|&emsp;&emsp;orderCargoVOS|货品集合|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值|number||
|&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常|integer||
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
|&emsp;&emsp;transportOrderId|运单ID|string||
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
		"barCode": "",
		"baseFreight": 0,
		"continuousWeight": 0,
		"createTime": "",
		"distance": 0,
		"estimatedArrivalTime": "",
		"estimatedStartTime": "",
		"firstWeight": 0,
		"id": 0,
		"memberId": 0,
		"orderCargoVOS": [
			{
				"cargoBarcode": "",
				"cargoValue": 0,
				"goodsType": {
					"defaultVolume": 0,
					"defaultWeight": 0,
					"id": 0,
					"name": "",
					"remark": "",
					"status": 0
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
		"transportOrderId": "",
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


## 修改订单


**接口地址**:`/customer/order-manager/order/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "amount": 0,
  "barCode": "",
  "baseFreight": 0,
  "continuousWeight": 0,
  "createTime": "",
  "distance": 0,
  "estimatedArrivalTime": "",
  "estimatedStartTime": "",
  "firstWeight": 0,
  "id": 0,
  "memberId": 0,
  "orderCargoVOS": [
    {
      "cargoBarcode": "",
      "cargoValue": 0,
      "goodsType": {
        "defaultVolume": 0,
        "defaultWeight": 0,
        "id": 0,
        "name": "",
        "remark": "",
        "status": 0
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
  "transportOrderId": "",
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
|id|id|path|true|integer(int64)||
|vo|vo|body|true|订单信息|订单信息|
|&emsp;&emsp;amount|金额||false|number||
|&emsp;&emsp;barCode|条形码内容 base64编码 png格式||false|string||
|&emsp;&emsp;baseFreight|基础运费||false|number(double)||
|&emsp;&emsp;continuousWeight|续重价格||false|number(double)||
|&emsp;&emsp;createTime|下单时间||false|string(date-time)||
|&emsp;&emsp;distance|距离，单位：米||false|number(double)||
|&emsp;&emsp;estimatedArrivalTime|预计到达时间||false|string(date-time)||
|&emsp;&emsp;estimatedStartTime|预计取件时间||false|string(date-time)||
|&emsp;&emsp;firstWeight|首重价格||false|number(double)||
|&emsp;&emsp;id|id||false|integer(int64)||
|&emsp;&emsp;memberId|客户id||false|integer(int64)||
|&emsp;&emsp;orderCargoVOS|货品集合||false|array|货物信息|
|&emsp;&emsp;&emsp;&emsp;cargoBarcode|货品条码||false|string||
|&emsp;&emsp;&emsp;&emsp;cargoValue|货品货值||false|number||
|&emsp;&emsp;&emsp;&emsp;goodsType|货物类型信息||false|货物类型信息|货物类型信息|
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultVolume|默认体积，单位：方||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;defaultWeight|默认重量，单位：千克||false|number||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;id|id||false|integer||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;name|货物类型名称||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;remark|说明||false|string||
|&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;status|状态 0：禁用 1：正常||false|integer||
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
|&emsp;&emsp;transportOrderId|运单ID||false|string||
|&emsp;&emsp;transportOrderPointVOS|运单信息流||false|array|订单跟踪|
|&emsp;&emsp;&emsp;&emsp;created|创建时间||false|string||
|&emsp;&emsp;&emsp;&emsp;info|详细信息||true|string||
|&emsp;&emsp;&emsp;&emsp;status|状态，||true|string||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||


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


**接口地址**:`/customer/order-manager/cargo`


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
				"status": 0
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


**接口地址**:`/customer/order-manager/cargo`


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
  "tranOrderId": "",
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
|&emsp;&emsp;tranOrderId|运单id||false|string||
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
|&emsp;&emsp;tranOrderId|运单id|string||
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
		"tranOrderId": "",
		"unit": "",
		"volume": 0,
		"weight": 0
	},
	"msg": ""
}
```


## 获取常用货物列表


**接口地址**:`/customer/order-manager/cargo/hot`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|name|货物名称|query|false|string||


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
				"status": 0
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


## 获取最近货物列表


**接口地址**:`/customer/order-manager/cargo/last`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|name|货物名称|query|false|string||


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
				"status": 0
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


## 更新货物信息


**接口地址**:`/customer/order-manager/cargo/{id}`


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
  "tranOrderId": "",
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
|&emsp;&emsp;tranOrderId|运单id||false|string||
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
|&emsp;&emsp;tranOrderId|运单id|string||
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
		"tranOrderId": "",
		"unit": "",
		"volume": 0,
		"weight": 0
	},
	"msg": ""
}
```


## 删除货物


**接口地址**:`/customer/order-manager/cargo/{id}`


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
			"status": 0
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