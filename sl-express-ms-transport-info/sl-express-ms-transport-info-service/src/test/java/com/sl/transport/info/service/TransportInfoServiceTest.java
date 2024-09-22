package com.sl.transport.info.service;

import com.sl.ms.transport.api.OrganFeign;
import com.sl.transport.domain.OrganDTO;
import com.sl.transport.info.entity.TransportInfoDetail;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

@SpringBootTest
public class TransportInfoServiceTest {

    @Resource
    private OrganFeign organFeign;
    @Resource
    private TransportInfoService transportInfoService;

    @Test
    public void test(){
        OrganDTO organDTO = this.organFeign.queryById(null);
        System.out.println(organDTO);
    }

    @Test
    public void test2(){
        String transportOrderId = "SL1000000000569";
        TransportInfoDetail detail = TransportInfoDetail.builder()
                .info("test")
                .build();
        this.transportInfoService.saveOrUpdate(transportOrderId, detail);
    }

}