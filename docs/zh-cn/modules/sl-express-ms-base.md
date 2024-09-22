# sl-express-ms-base使用手册

## 1、说明

base服务主要提供系统中的基础数据功能，包括车辆、车次、车辆计划、行驶证、回车登记、司机、车型、货物类型、排班、行政机构、消息，mq发送公共类、失败mq消息等。

主要功能：

- 提供基础数据配置功能，绑定车辆、司机，安排车次等，记录车辆计划，回车登记信息。
- 提供mq统一发送接口，失败消息处理。
- 提供消息服务。

## 2、技术方案
### 2.1 车辆计划业务流程

![车辆计划业务流程](../assets/车辆计划.png)

### 2.2 车辆计划表结构
```sql
CREATE TABLE `sl_truck_plan` (
	`id` BIGINT(19) NOT NULL COMMENT 'id',
	`truck_id` BIGINT(19) NOT NULL DEFAULT '0' COMMENT '车辆id',
	`transport_trips_id` BIGINT(19) NOT NULL DEFAULT '0' COMMENT '车次id',
	`driver_ids` VARCHAR(500) NULL DEFAULT NULL COMMENT '司机id' COLLATE 'utf8mb4_0900_ai_ci',
	`status` INT(10) NULL DEFAULT '1' COMMENT '状态 0：禁用 1：正常，2-完成',
	`plan_departure_time` DATETIME NULL DEFAULT NULL COMMENT '计划发车时间',
	`plan_arrival_time` DATETIME NULL DEFAULT NULL COMMENT '计划到达时间',
	`schedule_status` TINYINT(3) NULL DEFAULT '0' COMMENT '计划调度状态，0-待分配，1-已分配，2已调度',
	`created` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
	`updated` DATETIME NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
	PRIMARY KEY (`id`) USING BTREE
)
COMMENT='车辆计划表'
COLLATE='utf8mb4_0900_ai_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
;
```

## 3、车辆计划配置
### 3.1 新增车辆、司机、配置司机(至少2名)
![配置司机](../assets/配置司机2名.png)
### 3.2 新增线路，车次
![车次新增](../assets/配置车次演示.png)
### 3.3 绑定车辆 生成车辆计划 
![车次绑定车辆](../assets/车次绑定车辆，生成计划.png)
### 3.4 绑定车辆完成
![安排成功](../assets/安排成功.png)
### 3.5 生成车辆计划完成 调度状态为2表示已被xxl-job调度 生成了运输任务
![计划成功](../assets/计划成功.png)


