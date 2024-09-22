package com.sl.transport.service;

import com.itheima.auth.sdk.AuthTemplate;
import com.itheima.auth.sdk.common.Result;
import com.itheima.auth.sdk.dto.LoginDTO;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class AuthTest {

    @Autowired
    private AuthTemplate authTemplate;

    @Test
    public void test(){
        Result<LoginDTO> result = authTemplate.opsForLogin().token("admin","123456");
        System.out.println(result.getData().getToken().getToken());
    }
}
