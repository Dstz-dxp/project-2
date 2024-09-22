package com.sl.ms.dispatch.mq;

import cn.hutool.core.date.LocalDateTimeUtil;
import cn.hutool.json.JSONUtil;
import com.sl.ms.base.api.common.MQFeign;
import com.sl.transport.common.vo.OrderMsg;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class MQServiceTest {

    @Resource
    private MQFeign mqFeign;
    @Resource
    private OrderMQListener orderMQListener;

    @Test
    public void testSend() throws InterruptedException {
        Boolean result = this.mqFeign.sendMsg("test.delayed", null, "abc123", 20000);
        System.out.println(result);

        Thread.sleep(9999999L);
    }

    @Test
    public void testOrderMQListener() {
//        OrderMsg orderMsg = OrderMsg.builder()
//                .agencyId(1L)
//                .orderId(1L)
//                .estimatedEndTime(LocalDateTimeUtil.offset(LocalDateTime.now(), 4, ChronoUnit.HOURS))
//                .mark("1")
//                .build();

        String s = "{\"orderId\":1555033966349856769,\"taskType\":1,\"agencyId\":996725895563695297,\"estimatedEndTime\":1658728765000,\"longitude\":116.343513,\"latitude\":40.060244,\"created\":1659583963368}\n";

        this.orderMQListener.listenOrderMsg(JSONUtil.toJsonStr(s));

    }
}
