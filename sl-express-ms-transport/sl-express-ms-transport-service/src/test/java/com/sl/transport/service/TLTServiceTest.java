package com.sl.transport.service;

import com.sl.transport.entity.node.TLTEntity;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.data.geo.Point;

import javax.annotation.Resource;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class TLTServiceTest {

    @Resource
    private TLTService TLTService;

    @Test
    public void queryByBid() {
        TLTEntity TLTEntity = this.TLTService.queryByBid(90010L);
        System.out.println(TLTEntity);
    }

    @Test
    public void create() {
        TLTEntity TLTEntity = new TLTEntity();
        TLTEntity.setAddress("testTLT");
        TLTEntity.setName("testTLT");
        TLTEntity.setBid(90010L);
        TLTEntity.setLocation(new Point(40.220952, 116.231034));
        TLTEntity.setPhone("123");
        TLTEntity TLTEntity1 = this.TLTService.create(TLTEntity);
        System.out.println(TLTEntity1);
    }

    @Test
    public void update() {
        TLTEntity TLTEntity = new TLTEntity();
        TLTEntity.setAddress("testTLT1");
        TLTEntity.setName("testTLT1");
        TLTEntity.setBid(90010L);
        TLTEntity.setLocation(new Point(40.220952, 116.231034));
        TLTEntity.setPhone("123");
        TLTEntity TLTEntity1 = this.TLTService.update(TLTEntity);
        System.out.println(TLTEntity1);
    }

    @Test
    public void deleteByBid() {
        Boolean result = this.TLTService.deleteByBid(90002L);
        System.out.println(result);
    }

}