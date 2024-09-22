# 神领物流 - 快递员微服务接口文档


**简介**:神领物流 - 快递员微服务接口文档


**HOST**:sl-express-ms-courier-service.yjy-public-slwl-java.svc.cluster.local:8080


**联系人**:传智教育·研究院


**Version**:v1.0


**接口路径**:/v2/api-docs


[TOC]






# 快递员相关接口


## 根据用户地址的坐标查询为其服务的快递员列表


**接口地址**:`/couriers/{agencyId}/{longitude}/{latitude}`


**请求方式**:`GET`


**请求数据类型**:`application/x-www-form-urlencoded`


**响应数据类型**:`*/*`


**接口描述**:


**请求参数**:


| 参数名称 | 参数说明 | 请求类型    | 是否必须 | 数据类型 | schema |
| -------- | -------- | ----- | -------- | -------- | ------ |
|agencyId|网点id|path|true|integer(int64)||
|estimatedEndTime|结束取件时间|query|true|integer(int64)||
|latitude|纬度|path|true|number(double)||
|longitude|经度|path|true|number(double)||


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