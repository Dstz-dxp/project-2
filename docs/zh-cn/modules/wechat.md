# 微信登录&获取手机号

## 1. 微信官网文档
https://developers.weixin.qq.com/community/business/doc/000a4a6104c1b019828875ca95180d

### 1.1 官方文档没有明确: 必须进行微信认证和企业实体认证才行，只通过企业实体认证不能获取手机号

## 2. 登录流程时序图

![登录流程时序图](../assets/api-login.2fcc9f35.jpg)

## 3.登录后端代码
``` 
/**
 * 获取openid
 * @param code 登录凭证
 * @return 唯一标识
 */
@Override
public JSONObject getOpenid(String code) {
    Map<String, Object> requestUrlParam = getAppConfig();
    // 小程序端授权后的code 登录临时凭证
    requestUrlParam.put("js_code", code);
    // 发送post请求读取调用微信接口获取openid用户唯一标识
    String result = HttpUtil.get(REQUEST_URL, requestUrlParam);
    log.info("getOpenid result:{}", result);
    // {"session_key":"QbEw1Bp2OpkeCQ36gXvPRg==","openid":"oV4KY1Exd7NebGjfbYK7_KTPeNm4"}
    return JSONUtil.parseObj(result);

}
```
## 4. 获取获取服务端调用凭证
获取手机号需要先根据appid appsecret换取后端token，拿着这个token，和前端授权拿到的手机号凭证 phoneCode一起 请求微信获取手机号接口 返回手机号
```
/**
 * 获取获取服务端调用凭证 token
 * @return token
 */
public String getToken() {
    Map<String, Object> requestUrlParam = getAppConfig();
    String result = HttpUtil.get(TOKEN_URL, requestUrlParam);
    log.info("getToken result:{}", result);
    JSONObject jsonObject = JSONUtil.parseObj(result);
    //若code不正确，则获取不到openid，响应失败
    if (ObjectUtil.isNotEmpty(jsonObject.getInt("errcode"))) {
        throw new SLWebException(jsonObject.getStr("errmsg"));
    }
    return jsonObject.getStr("access_token");
}
```
## 5.获取手机号后端代码

``` 
/**
 * 获取手机号
 *
 * @param code 手机号凭证
 * @return 唯一标识
 */
@Override
public String getPhone(String code) {
    // 获取服务端调用凭证 token
    String token = getToken();
    // 增加请求token
    String url = PHONE_REQUEST_URL + token;
    Map<String, String> map = new HashMap<>();
    // 小程序端授权后的手机号临时凭证
    map.put("code", code);
    // 发送post请求读取调用微信接口获取手机号
    String result = HttpUtil.post(url, JSONUtil.toJsonStr(map));
    log.info("getPhone result:{}", result);
    JSONObject jsonObject = JSONUtil.parseObj(result);
    if (jsonObject.getInt("errcode") != 0) {
        //若code不正确，则获取不到phone，响应失败
        throw new SLWebException(jsonObject.getStr("errmsg"));

    }
    return jsonObject.getJSONObject("phone_info").getStr("purePhoneNumber");
}
```

