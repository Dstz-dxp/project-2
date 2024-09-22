package com.sl.transport.service;

import cn.hutool.extra.spring.SpringUtil;
import com.sl.transport.common.util.PageResponse;
import com.sl.transport.domain.OrganDTO;
import com.sl.transport.entity.node.OLTEntity;
import com.sl.transport.entity.node.TLTEntity;
import com.sl.transport.repository.BaseRepository;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.Map;


/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class OLTServiceTest {

    @Resource
    private OLTService OLTService;

    @Test
    public void queryByBid() {
        Map<String, BaseRepository> beansOfType = SpringUtil.getBeansOfType(BaseRepository.class);
        System.out.println(beansOfType);
        OLTEntity OLTEntity = this.OLTService.queryByBid(8003L);
        System.out.println(OLTEntity);
    }

    @Test
    public void create() {
    }

    @Test
    public void update() {
    }

    @Test
    public void deleteByBid() {
    }

}