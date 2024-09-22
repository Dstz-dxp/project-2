package com.sl.ms.dispatch.job;

import org.junit.jupiter.api.Test;
import org.redisson.api.RLock;
import org.redisson.api.RedissonClient;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

/**
 * @author caiqk
 * @version 1.0
 */
@SpringBootTest
public class RedissonClientTest {

    @Resource
    private RedissonClient redissonClient;

    @Test
    public void testThread() {
        String key = "test_thread";
        for (int i = 0; i < 5; i++) {
            final int index = i;
            new Thread(() -> {
                System.out.println("线程" + index + "启动......");
                RLock lock = redissonClient.getLock(key);
                System.out.println("线程" + index + "获取到锁......");
                try {
                    lock.lock();
                    System.out.println("线程" + index + "锁定成功......");
                    try {
                        Thread.sleep(5000);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                    System.out.println("线程" + index + "结束......");
                } finally {
                    lock.unlock();
                }
            }).start();
        }

        System.out.println("等待......");
        try {
            Thread.sleep(1000000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

}
