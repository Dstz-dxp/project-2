package com.sl.transport.repository;

import com.sl.transport.entity.node.TLTEntity;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class TLTRepositoryTest {

    @Resource
    private TLTRepository tltRepository;

    @Test
    public void findByBid() {
        System.out.println(this.tltRepository.findByBid(987328165208692129L));
        System.out.println(this.tltRepository.findByBid(987327680636556193L));
    }

}