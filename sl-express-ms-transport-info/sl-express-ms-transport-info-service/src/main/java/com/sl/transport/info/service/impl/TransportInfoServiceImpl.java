package com.sl.transport.info.service.impl;

import cn.hutool.core.collection.ListUtil;
import com.github.benmanes.caffeine.cache.Cache;
import com.sl.transport.common.util.ObjectUtil;
import com.sl.transport.info.config.RedisConfig;
import com.sl.transport.info.domain.TransportInfoDTO;
import com.sl.transport.info.entity.TransportInfoDetail;
import com.sl.transport.info.entity.TransportInfoEntity;
import com.sl.transport.info.service.BloomFilterService;
import com.sl.transport.info.service.TransportInfoService;
import org.bson.types.ObjectId;
import org.springframework.cache.annotation.CachePut;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.core.query.Criteria;
import org.springframework.data.mongodb.core.query.Query;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

@Service
public class TransportInfoServiceImpl implements TransportInfoService {

    @Resource
    private MongoTemplate mongoTemplate;
    @Resource
    private Cache<String, TransportInfoDTO> transportInfoCache;
    @Resource
    private StringRedisTemplate stringRedisTemplate;
    @Resource
    private BloomFilterService bloomFilterService;

    @Override
    @CachePut(value = "transport-info", key = "#p0") //更新缓存数据
    public TransportInfoEntity saveOrUpdate(String transportOrderId, TransportInfoDetail infoDetail) {
        //定义查询条件
        Query query = Query.query(Criteria.where("transportOrderId").is(transportOrderId));

        //查询数据
        TransportInfoEntity transportInfoEntity = this.mongoTemplate.findOne(query, TransportInfoEntity.class);
        if (ObjectUtil.isEmpty(transportInfoEntity)) {
            //新增操作
            transportInfoEntity = new TransportInfoEntity();
            transportInfoEntity.setId(ObjectId.get());
            transportInfoEntity.setTransportOrderId(transportOrderId);
            transportInfoEntity.setCreated(System.currentTimeMillis());
            transportInfoEntity.setUpdated(transportInfoEntity.getCreated());
            transportInfoEntity.setInfoList(ListUtil.toList(infoDetail));
        } else {
            //更新操作
            transportInfoEntity.setUpdated(System.currentTimeMillis());
            transportInfoEntity.getInfoList().add(infoDetail);
        }

        //清除缓存中的数据
        // this.transportInfoCache.invalidate(transportOrderId);

        //写入到MongoDB
        transportInfoEntity = this.mongoTemplate.save(transportInfoEntity);

        //发布订阅消息到redis
        this.stringRedisTemplate.convertAndSend(RedisConfig.CHANNEL_TOPIC, transportOrderId);

        //写入到布隆过滤器中
        this.bloomFilterService.add(transportOrderId);

        return transportInfoEntity;
    }

    @Override
    @Cacheable(value = "transport-info", key = "#p0") //新增缓存数据
    public TransportInfoEntity queryByTransportOrderId(String transportOrderId) {
        //定义查询条件
        Query query = Query.query(Criteria.where("transportOrderId").is(transportOrderId));
        //查询数据
        return this.mongoTemplate.findOne(query, TransportInfoEntity.class);
    }

}
