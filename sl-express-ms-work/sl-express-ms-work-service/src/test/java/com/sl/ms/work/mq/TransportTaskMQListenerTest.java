package com.sl.ms.work.mq;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

@SpringBootTest
class TransportTaskMQListenerTest {

    @Resource
    TransportTaskMQListener listener;

    @Test
    void listenTransportTaskMsg() {
        String msg = "{\"truckId\":1546691273402945538,\"totalVolume\":1,\"endOrganId\":996725807940490305,\"totalWeight\":4,\"transportTripsId\":1547496509025751042,\"transportOrderIdList\":[\"SL1000000000582\",\"SL1000000000583\",\"SL1000000000584\",\"SL1000000000585\"],\"startOrganId\":996725895563695297,\"truckPlanId\":1547507411087200258,\"driverIds\":[996493444425814625,996443375584479201]}";
        listener.listenTransportTaskMsg(msg);
    }
}