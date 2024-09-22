# 神领物流 - 用户服务微服务接口文档


**简介**:神领物流 - 用户服务微服务接口文档


**HOST**:sl-express-ms-user-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 地址簿


## 新增


**接口地址**:`/addressBook`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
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
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|AddressBookDTO|AddressBookDTO|
|&emsp;&emsp;address|详细地址||false|string||
|&emsp;&emsp;cityId|市ID||false|integer(int64)||
|&emsp;&emsp;companyName|公司名称||false|string||
|&emsp;&emsp;countyId|区ID||false|integer(int64)||
|&emsp;&emsp;created|创建时间||false|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号||false|string||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认||false|integer(int32)||
|&emsp;&emsp;isShow|||false|integer(int32)||
|&emsp;&emsp;name|名字||false|string||
|&emsp;&emsp;phoneNumber|手机号||false|string||
|&emsp;&emsp;provinceId|省ID||false|integer(int64)||
|&emsp;&emsp;type|||false|integer(int32)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||
|&emsp;&emsp;userId|用户id||false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|AddressBookDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|address|详细地址|string||
|cityId|市ID|integer(int64)|integer(int64)|
|companyName|公司名称|string||
|countyId|区ID|integer(int64)|integer(int64)|
|created|创建时间|string(date-time)|string(date-time)|
|extensionNumber|分机号|string||
|id||integer(int64)|integer(int64)|
|isDefault|是否默认  1默认|integer(int32)|integer(int32)|
|isShow||integer(int32)|integer(int32)|
|name|名字|string||
|phoneNumber|手机号|string||
|provinceId|省ID|integer(int64)|integer(int64)|
|type||integer(int32)|integer(int32)|
|updated|更新时间|string(date-time)|string(date-time)|
|userId|用户id|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
}
```


## 明细


**接口地址**:`/addressBook/detail/{id}`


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
|200|OK|AddressBookDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|address|详细地址|string||
|cityId|市ID|integer(int64)|integer(int64)|
|companyName|公司名称|string||
|countyId|区ID|integer(int64)|integer(int64)|
|created|创建时间|string(date-time)|string(date-time)|
|extensionNumber|分机号|string||
|id||integer(int64)|integer(int64)|
|isDefault|是否默认  1默认|integer(int32)|integer(int32)|
|isShow||integer(int32)|integer(int32)|
|name|名字|string||
|phoneNumber|手机号|string||
|provinceId|省ID|integer(int64)|integer(int64)|
|type||integer(int32)|integer(int32)|
|updated|更新时间|string(date-time)|string(date-time)|
|userId|用户id|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
}
```


## 地址簿分页查询


**接口地址**:`/addressBook/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|keyword|keyword|query|false|string||
|page|page|query|false|integer(int32)||
|pageSize|pageSize|query|false|integer(int32)||
|type|type|query|false|integer(int32)||
|userId|userId|query|false|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«AddressBookEntity»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|AddressBookEntity|
|&emsp;&emsp;address||string||
|&emsp;&emsp;cityId||integer(int64)||
|&emsp;&emsp;companyName||string||
|&emsp;&emsp;countyId||integer(int64)||
|&emsp;&emsp;created||string(date-time)||
|&emsp;&emsp;extensionNumber||string||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;isDefault||integer(int32)||
|&emsp;&emsp;isShow||integer(int32)||
|&emsp;&emsp;name||string||
|&emsp;&emsp;phoneNumber||string||
|&emsp;&emsp;provinceId||integer(int64)||
|&emsp;&emsp;type||integer(int32)||
|&emsp;&emsp;updated||string(date-time)||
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
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 修改


**接口地址**:`/addressBook/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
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
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|AddressBookDTO|AddressBookDTO|
|&emsp;&emsp;address|详细地址||false|string||
|&emsp;&emsp;cityId|市ID||false|integer(int64)||
|&emsp;&emsp;companyName|公司名称||false|string||
|&emsp;&emsp;countyId|区ID||false|integer(int64)||
|&emsp;&emsp;created|创建时间||false|string(date-time)||
|&emsp;&emsp;extensionNumber|分机号||false|string||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;isDefault|是否默认  1默认||false|integer(int32)||
|&emsp;&emsp;isShow|||false|integer(int32)||
|&emsp;&emsp;name|名字||false|string||
|&emsp;&emsp;phoneNumber|手机号||false|string||
|&emsp;&emsp;provinceId|省ID||false|integer(int64)||
|&emsp;&emsp;type|||false|integer(int32)||
|&emsp;&emsp;updated|更新时间||false|string(date-time)||
|&emsp;&emsp;userId|用户id||false|integer(int64)||
|id|id|path|true|integer(int64)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|AddressBookDTO|
|201|Created||
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|address|详细地址|string||
|cityId|市ID|integer(int64)|integer(int64)|
|companyName|公司名称|string||
|countyId|区ID|integer(int64)|integer(int64)|
|created|创建时间|string(date-time)|string(date-time)|
|extensionNumber|分机号|string||
|id||integer(int64)|integer(int64)|
|isDefault|是否默认  1默认|integer(int32)|integer(int32)|
|isShow||integer(int32)|integer(int32)|
|name|名字|string||
|phoneNumber|手机号|string||
|provinceId|省ID|integer(int64)|integer(int64)|
|type||integer(int32)|integer(int32)|
|updated|更新时间|string(date-time)|string(date-time)|
|userId|用户id|integer(int64)|integer(int64)|


**响应示例**:
```javascript
{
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
}
```


## 删除


**接口地址**:`/addressBook/{id}`


**请求方式**:`DELETE`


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
|200|OK||
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


暂无


**响应示例**:
```javascript

```


# 用户


## 新增


**接口地址**:`/member`


**请求方式**:`POST`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "authId": "",
  "avatar": "",
  "birthday": "",
  "created": "",
  "id": 0,
  "idCardNo": "",
  "idCardNoVerify": 0,
  "name": "",
  "openId": "",
  "phone": "",
  "sex": 0,
  "updated": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|MemberDTO|MemberDTO|
|&emsp;&emsp;authId|||false|string||
|&emsp;&emsp;avatar|||false|string||
|&emsp;&emsp;birthday|||false|string||
|&emsp;&emsp;created|||false|string(date-time)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;idCardNo|||false|string||
|&emsp;&emsp;idCardNoVerify|||false|integer(int32)||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;openId|||false|string||
|&emsp;&emsp;phone|||false|string||
|&emsp;&emsp;sex|||false|integer(int32)||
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


## 详情


**接口地址**:`/member/detail/{id}`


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
|200|OK|MemberDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|authId||string||
|avatar||string||
|birthday||string||
|created||string(date-time)|string(date-time)|
|id||integer(int64)|integer(int64)|
|idCardNo||string||
|idCardNoVerify||integer(int32)|integer(int32)|
|name||string||
|openId||string||
|phone||string||
|sex||integer(int32)|integer(int32)|
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"authId": "",
	"avatar": "",
	"birthday": "",
	"created": "",
	"id": 0,
	"idCardNo": "",
	"idCardNoVerify": 0,
	"name": "",
	"openId": "",
	"phone": "",
	"sex": 0,
	"updated": ""
}
```


## 详情 -openId


**接口地址**:`/member/openId/{openId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|openId|openId|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|MemberDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|authId||string||
|avatar||string||
|birthday||string||
|created||string(date-time)|string(date-time)|
|id||integer(int64)|integer(int64)|
|idCardNo||string||
|idCardNoVerify||integer(int32)|integer(int32)|
|name||string||
|openId||string||
|phone||string||
|sex||integer(int32)|integer(int32)|
|updated||string(date-time)|string(date-time)|


**响应示例**:
```javascript
{
	"authId": "",
	"avatar": "",
	"birthday": "",
	"created": "",
	"id": 0,
	"idCardNo": "",
	"idCardNoVerify": 0,
	"name": "",
	"openId": "",
	"phone": "",
	"sex": 0,
	"updated": ""
}
```


## 分页查询


**接口地址**:`/member/page`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|page|page|query|false|integer(int32)||
|pageSize|pageSize|query|false|integer(int32)||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|分页数据消息体«MemberEntity»|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|counts|总条目数|integer(int64)|integer(int64)|
|items|数据列表|array|MemberEntity|
|&emsp;&emsp;authId||string||
|&emsp;&emsp;avatar||string||
|&emsp;&emsp;birthday||string||
|&emsp;&emsp;created||string(date-time)||
|&emsp;&emsp;id||integer(int64)||
|&emsp;&emsp;idCardNo||string||
|&emsp;&emsp;idCardNoVerify||integer(int32)||
|&emsp;&emsp;name||string||
|&emsp;&emsp;openId||string||
|&emsp;&emsp;phone||string||
|&emsp;&emsp;sex||integer(int32)||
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
			"authId": "",
			"avatar": "",
			"birthday": "",
			"created": "",
			"id": 0,
			"idCardNo": "",
			"idCardNoVerify": 0,
			"name": "",
			"openId": "",
			"phone": "",
			"sex": 0,
			"updated": ""
		}
	],
	"page": 0,
	"pageSize": 0,
	"pages": 0
}
```


## 更新个人信息


**接口地址**:`/member/{id}`


**请求方式**:`PUT`


**请求数据类型**:`application/json`


**响应数据类型**:`*/*`


**接口描述**:


**请求示例**:


```javascript
{
  "authId": "",
  "avatar": "",
  "birthday": "",
  "created": "",
  "id": 0,
  "idCardNo": "",
  "idCardNoVerify": 0,
  "name": "",
  "openId": "",
  "phone": "",
  "sex": 0,
  "updated": ""
}
```


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|dto|dto|body|true|MemberDTO|MemberDTO|
|&emsp;&emsp;authId|||false|string||
|&emsp;&emsp;avatar|||false|string||
|&emsp;&emsp;birthday|||false|string||
|&emsp;&emsp;created|||false|string(date-time)||
|&emsp;&emsp;id|||false|integer(int64)||
|&emsp;&emsp;idCardNo|||false|string||
|&emsp;&emsp;idCardNoVerify|||false|integer(int32)||
|&emsp;&emsp;name|||false|string||
|&emsp;&emsp;openId|||false|string||
|&emsp;&emsp;phone|||false|string||
|&emsp;&emsp;sex|||false|integer(int32)||
|&emsp;&emsp;updated|||false|string(date-time)||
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


## 解除我的信息


**接口地址**:`/member/{id}`


**请求方式**:`DELETE`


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
|200|OK||
|204|No Content||
|401|Unauthorized||
|403|Forbidden||


**响应参数**:


暂无


**响应示例**:
```javascript

```