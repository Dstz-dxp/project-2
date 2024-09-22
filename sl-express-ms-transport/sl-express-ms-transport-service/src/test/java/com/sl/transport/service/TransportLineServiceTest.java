package com.sl.transport.service;

import com.sl.transport.common.util.PageResponse;
import com.sl.transport.domain.TransportLineSearchDTO;
import com.sl.transport.entity.line.TransportLine;
import com.sl.transport.enums.TransportLineEnum;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class TransportLineServiceTest {

    @Resource
    private TransportLineService transportLineService;

    @Test
    public void createLine() {
        TransportLine transportLine = new TransportLine();
        transportLine.setType(TransportLineEnum.CONNECT_LINE.getCode());
        transportLine.setStartOrganId(987328223597598241L);
        transportLine.setEndOrganId(987328165208692129L);
        transportLine.setName("航头到浦东区路线");
        transportLine.setCost(11.22);
        transportLine.setDistance(33.33);
        transportLine.setTime(1111L);

        Boolean result = this.transportLineService.createLine(transportLine);
        System.out.println(result);
    }

    @Test
    void updateLine() {
        TransportLine transportLine = new TransportLine();
        transportLine.setId(2L);
        transportLine.setName("航头到浦东区路线1");

        Boolean result = this.transportLineService.updateLine(transportLine);
        System.out.println(result);
    }

    @Test
    void deleteLine() {
    }

    @Test
    void queryPageList() {
        TransportLineSearchDTO transportLineSearchDTO = new TransportLineSearchDTO();
        transportLineSearchDTO.setPage(1);
        transportLineSearchDTO.setPageSize(2);
        transportLineSearchDTO.setName("上");
        PageResponse<TransportLine> pageResponse = this.transportLineService.queryPageList(transportLineSearchDTO);
        System.out.println(pageResponse);
    }

    @Test
    void queryShortestPath() {
    }

    @Test
    void findLowestPath() {
    }

    @Test
    void queryByIds() {
    }

    @Test
    void queryById() {
        TransportLine transportLine = this.transportLineService.queryById(2L);
        System.out.println(transportLine);
    }
}