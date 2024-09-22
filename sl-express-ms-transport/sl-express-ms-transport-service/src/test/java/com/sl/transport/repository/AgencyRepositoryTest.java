package com.sl.transport.repository;

import cn.hutool.core.util.CoordinateUtil;
import com.sl.transport.entity.node.AgencyEntity;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class AgencyRepositoryTest {

    @Resource
    private AgencyRepository agencyRepository;
    @Test
    public void findByBid() {
        System.out.println(this.agencyRepository.findByBid(987328223597598241L));
        System.out.println(this.agencyRepository.findByBid(987328223597598241L));
    }

    @Test
    public void removeAll() {
        CoordinateUtil.Coordinate coordinate = CoordinateUtil.bd09ToGcj02(116.20009991819454,40.19809536496889);
        System.out.println(coordinate);
        // this.agencyRepository.deleteAll();
    }

}