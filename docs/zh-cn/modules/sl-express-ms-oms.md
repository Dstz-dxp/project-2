# sl-express-ms-oms使用手册

## 1、说明

oms服务作为订单服务，主要包括订单信息，订单状态，热门货物，最近寄递，订单货物，订单位置等。
主要功能：

- 提供下单、取消订单，订单相关数据查询，订单状态修改功能。
- 提供热门货物，最近货物功能。
- 提供订单位置存储功能。

## 2、技术方案
### 2.1 订单业务流程
![订单业务业务流程](../assets/订单业务流程.png)

## 3、使用

### 3.1 下单接口
#### 地址： 
```json
/order
```
#### 参数：
```json
{
  "goodsName": "食品",
  "goodsType": "1",
  "totalWeight": "1",
   "totalVolume": "1",
  "memberId": 12323432453466712,
  "payMethod": 1,
  "pickUpTime": "2022-07-25 13:59:25",
  "pickupType": 2,
  "receiptAddress": 1,
  "sendAddress": 2
}
```
#### 参数说明：
![下单参数](../assets/下单参数.png)

