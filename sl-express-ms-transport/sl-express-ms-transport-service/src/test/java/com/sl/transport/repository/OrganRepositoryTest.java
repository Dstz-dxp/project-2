package com.sl.transport.repository;

import com.sl.transport.domain.OrganDTO;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class OrganRepositoryTest {

    @Resource
    private OrganRepository organRepository;

    @Test
    public void findByBid() {
        OrganDTO dto = this.organRepository.findByBid(371067L);
        System.out.println(dto);
    }
}