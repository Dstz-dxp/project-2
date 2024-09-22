package com.sl.ms.work.service;

import com.sl.ms.transport.api.TransportLineFeign;
import com.sl.transport.common.util.ObjectUtil;
import com.sl.transport.common.util.PageResponse;
import com.sl.transport.domain.TransportLineDTO;
import com.sl.transport.domain.TransportLineSearchDTO;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

/**
 * @author caiqk
 * @version 1.0
 */
@Slf4j
@SpringBootTest
public class TransportOrderServiceTest {

    @Resource
    private TransportOrderService transportOrderService;

    @Resource
    private TransportLineFeign transportLineFeign;

    @Test
    public void orderToTransportOrder() {
        this.transportOrderService.orderToTransportOrder(1551446359886290945L);
    }


    @Test
    public void TestDistance() {
        //查询路线距离
        TransportLineSearchDTO transportLineSearchDTO = new TransportLineSearchDTO();
        transportLineSearchDTO.setPage(1);
        transportLineSearchDTO.setPageSize(1);
        transportLineSearchDTO.setStartOrganId(996725895563695297L);
        transportLineSearchDTO.setEndOrganId(996725807940490305L);
        PageResponse<TransportLineDTO> transportLineResponse = transportLineFeign.queryPageList(transportLineSearchDTO);
        if (ObjectUtil.isAllNotEmpty(transportLineResponse, transportLineResponse.getItems())) {
            TransportLineDTO transportLineDTO = transportLineResponse.getItems().get(0);
            //设置距离
            log.info(transportLineDTO.toString());
        }
    }
}