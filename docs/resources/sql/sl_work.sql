CREATE DATABASE sl_work charset=utf8mb4;
USE sl_work;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sl_driver_job
-- ----------------------------
DROP TABLE IF EXISTS `sl_driver_job`;
CREATE TABLE `sl_driver_job`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `start_agency_id` bigint(0) NULL DEFAULT NULL COMMENT '起始机构id',
  `end_agency_id` bigint(0) NULL DEFAULT NULL COMMENT '目的机构id',
  `status` int(0) NULL DEFAULT NULL COMMENT '作业状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为改派（对应 已交付）、4为已完成（对应 已交付）、5为已作废',
  `driver_id` bigint(0) NULL DEFAULT NULL COMMENT '司机id',
  `transport_task_id` bigint(0) NULL DEFAULT NULL COMMENT '运输任务id',
  `start_handover` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '提货对接人',
  `finish_handover` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '交付对接人',
  `plan_departure_time` datetime(0) NULL DEFAULT NULL COMMENT '计划发车时间',
  `actual_departure_time` datetime(0) NULL DEFAULT NULL COMMENT '实际发车时间',
  `plan_arrival_time` datetime(0) NULL DEFAULT NULL COMMENT '计划到达时间',
  `actual_arrival_time` datetime(0) NULL DEFAULT NULL COMMENT '实际到达时间',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `task_transport_id`(`transport_task_id`) USING BTREE,
  INDEX `created`(`created`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '司机作业单' ROW_FORMAT = Dynamic;

DROP TABLE `sl_driver_job`;

-- ----------------------------
-- Table structure for sl_fail_msg
-- ----------------------------
DROP TABLE IF EXISTS `sl_fail_msg`;
CREATE TABLE `sl_fail_msg`  (
  `id` bigint(0) NOT NULL,
  `msg_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息id',
  `exchange` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '交换机',
  `routing_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由key',
  `msg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '消息内容',
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '失败原因',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `created`(`created`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '失败消息记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_pickup_dispatch_task
-- ----------------------------
DROP TABLE IF EXISTS `sl_pickup_dispatch_task`;
CREATE TABLE `sl_pickup_dispatch_task`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `order_id` bigint(0) NOT NULL COMMENT '关联订单id',
  `task_type` tinyint(0) NULL DEFAULT NULL COMMENT '任务类型，1为取件任务，2为派件任务',
  `status` int(0) NULL DEFAULT NULL COMMENT '任务状态，1为新任务、2为已完成、3为已取消',
  `sign_status` int(0) NULL DEFAULT 0 COMMENT '签收状态(0为未签收, 1为已签收，2为拒收)',
  `sign_recipient` tinyint(0) NULL DEFAULT 0 COMMENT '签收人，1本人，2代收',
  `agency_id` bigint(0) NULL DEFAULT NULL COMMENT '网点ID',
  `courier_id` bigint(0) NULL DEFAULT NULL COMMENT '快递员ID',
  `estimated_start_time` datetime(0) NULL DEFAULT NULL COMMENT '预计取/派件开始时间',
  `actual_start_time` datetime(0) NULL DEFAULT NULL COMMENT '实际开始时间',
  `estimated_end_time` datetime(0) NULL DEFAULT NULL COMMENT '预计完成时间',
  `actual_end_time` datetime(0) NULL DEFAULT NULL COMMENT '实际完成时间',
  `cancel_time` datetime(0) NULL DEFAULT NULL COMMENT '取消时间',
  `cancel_reason` int(0) NULL DEFAULT NULL COMMENT '取消原因',
  `cancel_reason_description` varchar(100) CHARACTER SET armscii8 COLLATE armscii8_general_ci NULL DEFAULT NULL COMMENT '取消原因具体描述',
  `assigned_status` int(0) NOT NULL COMMENT '任务分配状态(1未分配2已分配3待人工分配)',
  `mark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `is_deleted` int(0) NULL DEFAULT 0 COMMENT '删除：0-否，1-是',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `order_id`(`order_id`) USING BTREE,
  INDEX `created`(`created`) USING BTREE,
  INDEX `task_type`(`task_type`) USING BTREE,
  INDEX `courier_id`(`courier_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '取件、派件任务信息表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_pickup_dispatch_task`
DROP COLUMN `confirm_time`;

ALTER TABLE `sl_pickup_dispatch_task`
    CHANGE COLUMN `assigned_status` `assigned_status` TINYINT(3) NOT NULL COMMENT '任务分配状态(2已分配3待人工分配)' AFTER `sign_status`;

-- ----------------------------
-- Table structure for sl_transport_order
-- ----------------------------
DROP TABLE IF EXISTS `sl_transport_order`;
CREATE TABLE `sl_transport_order`  (
  `id` varchar(18) CHARACTER SET utf16 COLLATE utf16_general_ci NOT NULL DEFAULT '' COMMENT 'id',
  `order_id` bigint(0) NOT NULL COMMENT '订单ID',
  `status` int(0) NULL DEFAULT NULL COMMENT '运单状态(1.新建 2.已装车 3.运输中 4.到达终端网点 5.已签收 6.拒收)',
  `scheduling_status` int(0) NULL DEFAULT NULL COMMENT '调度状态(1.待调度2.未匹配线路3.已调度)',
  `start_agency_id` bigint(0) NULL DEFAULT NULL COMMENT '起始网点id',
  `end_agency_id` bigint(0) NULL DEFAULT NULL COMMENT '终点网点id',
  `current_agency_id` bigint(0) NULL DEFAULT NULL COMMENT '当前所在机构id',
  `next_agency_id` bigint(0) NULL DEFAULT NULL COMMENT '下一个机构id',
  `transport_line` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '完整的运输路线',
  `total_volume` decimal(32, 4) NULL DEFAULT NULL COMMENT '货品总体积，单位：立方米',
  `total_weight` decimal(32, 2) NULL DEFAULT NULL COMMENT '货品总重量，单位：kg',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `order_id`(`order_id`) USING BTREE,
  INDEX `created`(`created`) USING BTREE,
  INDEX `status`(`status`) USING BTREE,
  INDEX `scheduling_status`(`scheduling_status`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '运单表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_transport_order` ADD COLUMN `is_rejection` tinyint(1) NULL COMMENT '是否为拒收运单' AFTER `total_weight`;

ALTER TABLE `sl_transport_order`
    CHANGE COLUMN `total_volume` `total_volume` DECIMAL(32,10) NULL DEFAULT NULL COMMENT '货品总体积，单位：立方米' AFTER `transport_line`,
    CHANGE COLUMN `total_weight` `total_weight` DECIMAL(32,10) NULL DEFAULT NULL COMMENT '货品总重量，单位：kg' AFTER `total_volume`;

ALTER TABLE `sl_transport_order`
	CHANGE COLUMN `status` `status` INT(10) NULL DEFAULT NULL COMMENT '运单状态(1.新建 2.已装车 3.运输中 4.到达终端网点 6.拒收)' AFTER `order_id`;

-- ----------------------------
-- Table structure for sl_transport_order_task
-- ----------------------------
DROP TABLE IF EXISTS `sl_transport_order_task`;
CREATE TABLE `sl_transport_order_task`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `transport_order_id` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '运单id',
  `transport_task_id` bigint(0) NOT NULL COMMENT '运输任务id',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `transport_order_id`(`transport_order_id`) USING BTREE,
  INDEX `transport_task_id`(`transport_task_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '运单与运输任务关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_transport_task
-- ----------------------------
DROP TABLE IF EXISTS `sl_transport_task`;
CREATE TABLE `sl_transport_task`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `truck_plan_id` bigint(0) NULL DEFAULT NULL COMMENT '车辆计划id',
  `transport_trips_id` bigint(0) NULL DEFAULT NULL COMMENT '车次id',
  `start_agency_id` bigint(0) NOT NULL COMMENT '起始机构id',
  `end_agency_id` bigint(0) NOT NULL COMMENT '目的机构id',
  `status` int(0) NOT NULL COMMENT '任务状态，1为待执行（对应 未发车）、2为进行中（对应在途）、3为待确认（保留状态）、4为已完成（对应 已交付）、5为已取消',
  `assigned_status` tinyint(0) NOT NULL COMMENT '任务分配状态(1未分配2已分配3待人工分配)',
  `loading_status` int(0) NOT NULL COMMENT '满载状态(1.半载2.满载3.空载)',
  `truck_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '车辆id',
  `cargo_pick_up_picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '提货凭证',
  `cargo_picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '货物照片',
  `transport_certificate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运回单凭证',
  `deliver_picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '交付货物照片',
  `delivery_latitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '提货纬度值',
  `delivery_longitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '提货经度值',
  `deliver_latitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '交付纬度值',
  `deliver_longitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '交付经度值',
  `plan_departure_time` datetime(0) NULL DEFAULT NULL COMMENT '计划发车时间',
  `actual_departure_time` datetime(0) NULL DEFAULT NULL COMMENT '实际发车时间',
  `plan_arrival_time` datetime(0) NULL DEFAULT NULL COMMENT '计划到达时间',
  `actual_arrival_time` datetime(0) NULL DEFAULT NULL COMMENT '实际到达时间',
  `mark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `distance` double NULL DEFAULT NULL COMMENT '距离，单位：米',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `transport_trips_id`(`truck_plan_id`) USING BTREE,
  INDEX `status`(`status`) USING BTREE,
  INDEX `created`(`created`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '运输任务表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_transport_task`
    CHANGE COLUMN `cargo_pick_up_picture` `cargo_pick_up_picture` VARCHAR(1000) NULL DEFAULT NULL COMMENT '提货凭证' COLLATE 'utf8mb4_0900_ai_ci' AFTER `truck_id`,
    CHANGE COLUMN `cargo_picture` `cargo_picture` VARCHAR(1000) NULL DEFAULT NULL COMMENT '货物照片' COLLATE 'utf8mb4_0900_ai_ci' AFTER `cargo_pick_up_picture`,
    CHANGE COLUMN `transport_certificate` `transport_certificate` VARCHAR(1000) NULL DEFAULT NULL COMMENT '运回单凭证' COLLATE 'utf8mb4_0900_ai_ci' AFTER `cargo_picture`,
    CHANGE COLUMN `deliver_picture` `deliver_picture` VARCHAR(1000) NULL DEFAULT NULL COMMENT '交付货物照片' COLLATE 'utf8mb4_0900_ai_ci' AFTER `transport_certificate`;

-- ----------------------------
-- Table structure for undo_log
-- ----------------------------
DROP TABLE IF EXISTS `undo_log`;
CREATE TABLE `undo_log`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `branch_id` bigint(0) NOT NULL,
  `xid` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `context` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `rollback_info` longblob NOT NULL,
  `log_status` int(0) NOT NULL,
  `log_created` datetime(0) NOT NULL,
  `log_modified` datetime(0) NOT NULL,
  `ext` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `ux_undo_log`(`xid`, `branch_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
