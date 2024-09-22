package com.sl.ms.track.service.impl;

import com.sl.ms.track.service.TrackService;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class TrackServiceImplTest {

    @Resource
    private TrackService trackService;

    @Test
    public void create() {
        this.trackService.create("SL1000000000692");
    }

    @Test
    public void queryByTransportOrderId() {
    }
}