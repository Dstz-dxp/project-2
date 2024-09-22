# 神领物流 - 运输信息微服务接口文档


**简介**:神领物流 - 运输信息微服务接口文档


**HOST**:sl-express-ms-transport-info-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 物流信息


## 查询


**接口地址**:`/infos/{transportOrderId}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:<p>根据运单id查询物流信息</p>



**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|transportOrderId|运单id|path|true|string||


**响应状态**:


| 状态码 | 说明 | schema |
| -------- | -------- | ----- | 
|200|OK|TransportInfoDTO|
|401|Unauthorized||
|403|Forbidden||
|404|Not Found||


**响应参数**:


| 参数名称 | 参数说明 | 类型 | schema |
| -------- | -------- | ----- |----- | 
|infoList|info信息列表|array|TransportInfoDetailDTO|
|&emsp;&emsp;created|创建时间，时间戳|integer(int64)||
|&emsp;&emsp;info|详细信息|string||
|&emsp;&emsp;status|状态，|string||
|transportOrderId|运单id|string||


**响应示例**:
```javascript
{
	"infoList": [
		{
			"created": 0,
			"info": "例如：您的快件已到达【北京通州分拣中心】",
			"status": "例如：运输中"
		}
	],
	"transportOrderId": ""
}
```