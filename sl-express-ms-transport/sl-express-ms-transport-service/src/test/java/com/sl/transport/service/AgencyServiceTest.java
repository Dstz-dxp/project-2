package com.sl.transport.service;

import com.sl.transport.entity.node.AgencyEntity;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.data.geo.Point;

import javax.annotation.Resource;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class AgencyServiceTest {

    @Resource
    private AgencyService agencyService;

    @Test
    public void queryByBid() {
        System.out.println(this.agencyService.queryByBid(25073L));
        // System.out.println(this.agencyService.queryByBid(25074L));
    }

    @Test
    public void create() {
        AgencyEntity agencyEntity = new AgencyEntity();
        agencyEntity.setAddress("test");
        agencyEntity.setName("test");
        agencyEntity.setBid(9999L);
        agencyEntity.setLocation(new Point(40.060456, 116.343368));
        agencyEntity.setPhone("123");

        AgencyEntity agencyEntity1 = this.agencyService.create(agencyEntity);
        System.out.println(agencyEntity1);
    }

    @Test
    public void update() {
        AgencyEntity agencyEntity = new AgencyEntity();
        agencyEntity.setAddress("test");
        agencyEntity.setName("test1111");
        agencyEntity.setBid(9999L);
        agencyEntity.setLocation(new Point(40.060456, 116.343368));
        agencyEntity.setPhone("123");

        AgencyEntity agencyEntity1 = this.agencyService.update(agencyEntity);
        System.out.println(agencyEntity1);
    }

    @Test
    public void deleteByBid() {
        Boolean aBoolean = this.agencyService.deleteByBid(9999L);
        System.out.println(aBoolean);
    }

}