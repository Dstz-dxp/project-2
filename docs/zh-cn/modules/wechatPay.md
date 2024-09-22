# 微信支付

## 1.微信支付官网文档
https://pay.weixin.qq.com/wiki/doc/apiv3/open/pay/chapter2_7_1.shtml
https://pay.weixin.qq.com/wiki/doc/apiv3/open/pay/chapter2_8_1.shtml

## 2.准备资料
证书序列号,商户ID 回声服务器Ip 回声序列号ID appkey v3 秘钥 

## 3.支付整体流程 
获取预支付码->前端掉起支付->微信平台支付成功回调->后端服务器->记录数据库->前端查看订单支付状态
![支付整体流程](../assets/wechat_pay.bmp)
## 4.支付服务端代码
```
@Override
public TradingEntity createJsapiTrading(TradingEntity tradingEntity) {
    //交易前置处理：检测交易单参数
    Boolean flag = beforePayHandler.checkCreateTrading(tradingEntity);
    if (!flag) {
        throw new SLException(TradingEnum.NATIVE_PAY_FAIL);
    }
    tradingEntity.setEnableFlag(Constants.YES);
    tradingEntity.setTradingType(TradingConstant.TRADING_TYPE_FK);

    //对交易订单加锁
    Long productOrderNo = tradingEntity.getProductOrderNo();
    String key = TradingCacheConstant.CREATE_PAY + productOrderNo;
    RLock lock = redissonClient.getLock(key);
    try {
        //锁定
        lock.lock();

        //交易前置处理：幂等性处理
        this.beforePayHandler.idempotentCreateTrading(tradingEntity);

        //调用不同的支付渠道进行处理
        JsapiPayHandler jsapiPayHandler = HandlerFactory.get(tradingEntity.getTradingChannel(), JsapiPayHandler.class);
        jsapiPayHandler.createJsapiTrading(tradingEntity);

        //新增或更新交易数据
        flag = this.tradingService.saveOrUpdate(tradingEntity);
        if (!flag) {
            throw new SLException(TradingEnum.SAVE_OR_UPDATE_FAIL);
        }

        return tradingEntity;
    } catch (SLException e) {
        throw e;
    } catch (Exception e) {
        log.error("Jsapi预创建异常: tradingDTO = {}", tradingEntity, e);
        throw new SLException(TradingEnum.NATIVE_PAY_FAIL);
    } finally {
        lock.unlock();
    }
}
```
## 5，支付参数
{
    "openId":"otdlR4yqCSxTWQkKfUCa-9n5FCGg",
    "productOrderNo":1551888004743520257,
    "tradingOrderNo":1552184551686103041,
    "tradingChannel":"WECHAT_PAY",
    "tradingType":"FK",
    "tradingAmount":0.1,
    "enterpriseId":1561414331,
    "memo":"xxxx",
    "enableFlag":"YES"
}

## 6.成功返回结果
![支付整体流程](../assets/pay_success.png)
## 7.调用微信支付代码
```
@Override
public void createJsapiTrading(TradingEntity tradingEntity) {
    // 查询配置
    WechatPayHttpClient client = WechatPayHttpClient.get(tradingEntity.getEnterpriseId());
    //请求地址
    String apiPath = "/v3/pay/transactions/jsapi";
    //请求参数
    Map<String, Object> params = MapUtil.<String, Object>builder()
            .put("mchid", client.getMchId())
            .put("appid", client.getAppId())
            .put("description", tradingEntity.getMemo())
            .put("notify_url", client.getNotifyUrl())
            .put("out_trade_no", Convert.toStr(tradingEntity.getTradingOrderNo()))
            .put("amount", MapUtil.<String, Object>builder()
                    .put("total", Convert.toInt(NumberUtil.mul(tradingEntity.getTradingAmount(), 100))) //金额，单位：分
                    .put("currency", "CNY") //人民币
                    .build())
            .put("payer", MapUtil.<String, Object>builder()
                    .put("openid", tradingEntity.getOpenId()) //用户识别标识
                    .build())
            .build();
    try {
        WeChatResponse response = client.doPost(apiPath, params);
        if (!response.isOk()) {
            //下单失败
            throw new SLException(TradingEnum.NATIVE_PAY_FAIL);
        }
        //指定统一下单code
        tradingEntity.setPlaceOrderCode(Convert.toStr(response.getStatus()));
        //jsapi发起支付需要的预支付id
        tradingEntity.setPlaceOrderMsg(JSONUtil.parseObj(response.getBody()).getStr("prepay_id"));
        //设置jsapi调起支付的参数
        tradingEntity.setPlaceOrderJson(JSONUtil.toJsonStr(response));
        //指定交易状态
        tradingEntity.setTradingState(TradingStateEnum.FKZ);
    } catch (Exception e) {
        throw new SLException(TradingEnum.NATIVE_PAY_FAIL);
    }
}
```