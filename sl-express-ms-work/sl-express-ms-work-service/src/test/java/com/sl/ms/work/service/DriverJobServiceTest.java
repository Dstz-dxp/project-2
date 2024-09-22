package com.sl.ms.work.service;

import com.sl.ms.driver.api.DriverJobFeign;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

@SpringBootTest
public class DriverJobServiceTest {

    @Resource
    private DriverJobFeign driverJobFeign;

//    @Test
//    public void intoStorage() {
//        this.driverJobFeign.intoStorage(1527918717073653763L);
//    }
//
//    @Test
//    public void outStorage() {
//        this.driverJobFeign.outStorage(1527918717073653763L);
//    }
}