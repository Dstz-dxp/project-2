package com.sl.transport.repository;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class OLTRepositoryTest {

    @Resource
    private OLTRepository OLTRepository;

    @Test
    public void findByBid() {
        System.out.println(this.OLTRepository.findByBid(987328060552418593L));
        System.out.println(this.OLTRepository.findByBid(987327492140340001L));
    }

}