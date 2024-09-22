package com.sl.transport.repository;

import com.sl.transport.domain.TransportLineNodeDTO;
import com.sl.transport.entity.line.TransportLine;
import com.sl.transport.entity.node.AgencyEntity;
import com.sl.transport.entity.node.TLTEntity;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;
import java.util.Collection;
import java.util.List;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class TransportLineRepositoryTest {

    @Resource
    private TransportLineRepository transportLineRepository;

    @Test
    public void testFindShortestPath() {
        AgencyEntity start = AgencyEntity.builder().bid(100280L).build();
        AgencyEntity end = AgencyEntity.builder().bid(25073L).build();
        TransportLineNodeDTO transportLineNodeDTO = this.transportLineRepository.findShortestPath(start, end);
        System.out.println(transportLineNodeDTO);
    }

    @Test
    public void testFindAllPath() {
        AgencyEntity start = AgencyEntity.builder().bid(100280L).build();
        AgencyEntity end = AgencyEntity.builder().bid(25073L).build();
        Collection<TransportLineNodeDTO> list = this.transportLineRepository.findPathList(start, end, 10, 5);
        for (TransportLineNodeDTO transportLineNodeDTO : list) {
            System.out.println(transportLineNodeDTO);
        }
    }

    @Test
    public void testFindRelationshipCount() {
        AgencyEntity start = AgencyEntity.builder().bid(25073L).build();
        TLTEntity end = TLTEntity.builder().bid(90004L).build();
        Long count = this.transportLineRepository.queryCount(start, end);
        System.out.println(count);
    }

    @Test
    public void testQueryTransportLineByIds() {
        List<TransportLine> transportLineList =
                this.transportLineRepository.queryByIds(34L);
        for (TransportLine transportLine : transportLineList) {
            System.out.println(transportLine);
        }
    }

}