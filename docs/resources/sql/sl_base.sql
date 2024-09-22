CREATE DATABASE sl_base charset=utf8mb4;
USE sl_base;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sl_area
-- ----------------------------
DROP TABLE IF EXISTS `sl_area`;
CREATE TABLE `sl_area`  (
  `id` int(0) NOT NULL COMMENT '行政id',
  `parent_id` int(0) NULL DEFAULT NULL COMMENT '父级行政',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '行政名称',
  `area_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `city_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `merger_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `short_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `zip_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `level` tinyint(0) NULL DEFAULT 0 COMMENT '行政区域等级（0: 省级 1:市级 2:县级 3:镇级 4:乡村级）',
  `lng` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lat` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `pinyin` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '拼音',
  `first` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '首字母',
  `updated` datetime(0) NULL DEFAULT NULL,
  `update_user` bigint(0) NULL DEFAULT NULL,
  `created` datetime(0) NULL DEFAULT NULL,
  `create_user` bigint(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_parent_id`(`parent_id`) USING BTREE,
  INDEX `area_code`(`area_code`) USING BTREE,
  INDEX `city_code`(`city_code`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_goods_type
-- ----------------------------
DROP TABLE IF EXISTS `sl_goods_type`;
CREATE TABLE `sl_goods_type`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '货物类型名称',
  `default_weight` decimal(32, 2) NULL DEFAULT NULL COMMENT '默认重量，单位：千克',
  `default_volume` decimal(32, 2) NULL DEFAULT NULL COMMENT '默认体积，单位：方',
  `remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '说明',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '状态 0：禁用 1：正常',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `status`(`status`) USING BTREE,
  INDEX `created`(`created`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '货物类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_message
-- ----------------------------
DROP TABLE IF EXISTS `sl_message`;
CREATE TABLE `sl_message`  (
  `id` bigint(0) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'id(唯一索引)',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息标题',
  `content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息内容',
  `bussiness_type` tinyint(0) NOT NULL DEFAULT 0 COMMENT '1：用户端，2：司机端，3：快递员端，4：后台管理系统',
  `user_id` bigint(0) NOT NULL DEFAULT 0 COMMENT '消息接受者',
  `content_type` int(0) NOT NULL DEFAULT 0 COMMENT '消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，200：司机端公告，201：司机端系统通知',
  `is_read` tinyint(0) NOT NULL DEFAULT 0 COMMENT '消息是否已读，0：未读，1：已读',
  `read_time` datetime(0) NULL DEFAULT NULL COMMENT '读时间',
  `relevant_id` bigint(0) NOT NULL DEFAULT 0 COMMENT '相关id',
  `created` datetime(0) NOT NULL COMMENT '创建时间',
  `create_user` bigint(0) NOT NULL DEFAULT 0 COMMENT '创建者',
  `updated` datetime(0) NOT NULL COMMENT '更新时间',
  `update_user` bigint(0) NOT NULL DEFAULT 0 COMMENT '更新者',
  `is_delete` tinyint(0) NOT NULL DEFAULT 0 COMMENT '逻辑删除，0：未删除，1：已删除',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `bussiness_type`(`bussiness_type`, `content_type`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE,
  INDEX `created`(`created`) USING BTREE,
  INDEX `updated`(`updated`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '消息表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_message`
    CHANGE COLUMN `content_type` `content_type` INT(10) NOT NULL DEFAULT '0' COMMENT '消息类型，300：快递员端公告，301：寄件相关消息，302：签收相关消息，303：快件取消消息，304:派件相关消息，200：司机端公告，201：司机端系统通知' AFTER `user_id`;

-- ----------------------------
-- Table structure for sl_truck
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck`;
CREATE TABLE `sl_truck`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `truck_type_id` bigint(0) NULL DEFAULT NULL COMMENT '车辆类型id',
  `brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '品牌',
  `license_plate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '车牌号码',
  `device_gps_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'GPS设备id',
  `allowable_load` decimal(32, 2) NULL DEFAULT NULL COMMENT '准载重量',
  `allowable_volume` decimal(32, 2) NULL DEFAULT NULL COMMENT '准载体积',
  `truck_license_id` bigint(0) NULL DEFAULT NULL COMMENT '车辆行驶证信息id',
  `current_organ_id` bigint(0) NULL DEFAULT NULL COMMENT '当前所在机构id',
  `run_status` tinyint(0) NULL DEFAULT 1 COMMENT '运输状态 0：已到达 1：运输中',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '状态 0：禁用 1：正常',
  `picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片信息',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `license_plate_index`(`license_plate`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车辆信息表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_truck`
	ADD COLUMN `loading_ratio` DOUBLE NULL DEFAULT NULL COMMENT '满载系数' AFTER `picture`;

ALTER TABLE `sl_truck`
	ADD COLUMN `work_status` TINYINT(3) NOT NULL DEFAULT '1' COMMENT '工作状态：1启用 0停用' AFTER `status`;

ALTER TABLE `sl_truck`
	CHANGE COLUMN `work_status` `work_status` TINYINT(3) NOT NULL DEFAULT '0' COMMENT '工作状态：1启用 0停用' AFTER `status`;

-- ----------------------------
-- Table structure for sl_truck_driver
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_driver`;
CREATE TABLE `sl_truck_driver`  (
  `id` bigint(0) NOT NULL,
  `user_id` bigint(0) NOT NULL DEFAULT 0 COMMENT '用户id，来自用户表',
  `age` int(0) NULL DEFAULT NULL COMMENT '年龄',
  `picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片',
  `driving_age` int(0) NULL DEFAULT NULL COMMENT '驾龄',
  `truck_id` bigint(0) NULL DEFAULT NULL COMMENT '车辆ID',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '司机表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_truck_driver_license
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_driver_license`;
CREATE TABLE `sl_truck_driver_license`  (
  `id` bigint(0) NOT NULL,
  `user_id` bigint(0) NOT NULL COMMENT '用户id',
  `allowable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '准驾车型',
  `initial_certificate_date` date NULL DEFAULT NULL COMMENT '初次领证日期',
  `valid_period` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '有效期限',
  `license_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '驾驶证号',
  `driver_age` int(0) NULL DEFAULT NULL COMMENT '驾龄',
  `license_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '驾驶证类型',
  `qualification_certificate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '从业资格证信息',
  `pass_certificate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '入场证信息',
  `picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '司机驾驶证表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_truck_license
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_license`;
CREATE TABLE `sl_truck_license`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `truck_id` bigint(0) NOT NULL COMMENT '车辆id',
  `engine_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发动机编号',
  `registration_date` date NULL DEFAULT NULL COMMENT '注册时间',
  `mandatory_scrap` date NULL DEFAULT NULL COMMENT '国家强制报废日期',
  `expiration_date` date NULL DEFAULT NULL COMMENT '检验有效期',
  `overall_quality` decimal(32, 2) NULL DEFAULT NULL COMMENT '整备质量',
  `allowable_weight` decimal(32, 2) NULL DEFAULT NULL COMMENT '核定载质量',
  `outside_dimensions` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '外廓尺寸',
  `validity_period` date NULL DEFAULT NULL COMMENT '行驶证有效期',
  `transport_certificate_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '道路运输证号',
  `picture` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片信息',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `truck_id`(`truck_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车辆行驶证表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_truck_license`
	CHANGE COLUMN `transport_certificate_number` `transport_certificate_number` VARCHAR(255) NULL DEFAULT NULL COMMENT '行驶证号' COLLATE 'utf8mb4_0900_ai_ci' AFTER `validity_period`;

-- ----------------------------
-- Table structure for sl_truck_plan
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_plan`;
CREATE TABLE `sl_truck_plan`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `truck_id` bigint(0) NOT NULL DEFAULT 0 COMMENT '车辆id',
  `transport_trips_id` bigint(0) NOT NULL DEFAULT 0 COMMENT '车次id',
  `driver_ids` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '司机id',
  `status` int(0) NULL DEFAULT 1 COMMENT '状态 0：禁用 1：正常，2-完成',
  `plan_departure_time` datetime(0) NULL DEFAULT NULL COMMENT '计划发车时间',
  `plan_arrival_time` datetime(0) NULL DEFAULT NULL COMMENT '计划到达时间',
  `schedule_status` tinyint(0) NULL DEFAULT 0 COMMENT '计划调度状态，0-待分配，1-已分配，2已调度',
  `created` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `truckId_driverId_tripsId_time_index`(`truck_id`, `driver_ids`, `transport_trips_id`, `plan_departure_time`) USING BTREE,
  INDEX `schedule_status_index`(`schedule_status`) USING BTREE,
  INDEX `plan_departure_time_index`(`plan_departure_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车辆计划表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_truck_plan`
	DROP PRIMARY KEY,
	DROP INDEX `truckId_driverId_tripsId_time_index`,
	DROP INDEX `schedule_status_index`,
	DROP INDEX `plan_departure_time_index`;

ALTER TABLE `sl_truck_plan`
    ADD PRIMARY KEY (`id`);

-- ----------------------------
-- Table structure for sl_truck_return_register
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_return_register`;
CREATE TABLE `sl_truck_return_register`  (
  `id` bigint(0) NOT NULL COMMENT '主键',
  `truck_id` bigint(0) NOT NULL COMMENT '车辆id',
  `transport_task_id` bigint(0) NOT NULL COMMENT '运输任务id',
  `out_storage_time` datetime(0) NOT NULL COMMENT '出库时间',
  `into_storage_time` datetime(0) NOT NULL COMMENT '入库时间',
  `is_break_rules` tinyint(1) NOT NULL DEFAULT 0 COMMENT '车辆是否违章，1-是，0-否',
  `break_rules_type` int(0) NULL DEFAULT NULL COMMENT '违章类型，1-闯红灯，2-无证驾驶，3-超载，4-酒后驾驶，5-超速行驶，6-其他',
  `break_rules_description` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '违章说明，类型为“其他”时填写',
  `penalty_amount` decimal(12, 2) NULL DEFAULT NULL COMMENT '罚款金额',
  `deduct_points` int(0) NULL DEFAULT NULL COMMENT '扣分',
  `is_fault` tinyint(1) NOT NULL DEFAULT 0 COMMENT '车辆是否故障，1-是，0-否',
  `is_available` tinyint(1) NULL DEFAULT 1 COMMENT '车辆是否可用，1-是，0-否',
  `fault_type` int(0) NULL DEFAULT NULL COMMENT '故障类型，1-发动机启动困难，2-不着车，3-漏油，4-漏水，5-照明失灵，6-有异响，7-排烟异常，8-温度异常，9-其他',
  `fault_description` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '故障说明，类型为“其他”时填写',
  `fault_images` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '故障图片',
  `is_accident` tinyint(1) NOT NULL DEFAULT 0 COMMENT '车辆是否发生事故，1-是，0-否',
  `accident_type` int(0) NULL DEFAULT NULL COMMENT '事故类型，1-直行事故，2-追尾事故，3-超车事故，4-左转弯事故，5-右转弯事故，6-弯道事故，7-坡道事故，8-会车事故，9-其他',
  `accident_description` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '事故说明，类型为“其他”时填写',
  `accident_images` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '事故图片',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `truck_id`(`truck_id`) USING BTREE,
  INDEX `transport_task_id`(`transport_task_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '回车登记表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_truck_return_register`
    CHANGE COLUMN `fault_images` `fault_images` VARCHAR(1000) NULL DEFAULT NULL COMMENT '故障图片' COLLATE 'utf8mb4_0900_ai_ci' AFTER `fault_description`,
    CHANGE COLUMN `accident_images` `accident_images` VARCHAR(1000) NULL DEFAULT NULL COMMENT '事故图片' COLLATE 'utf8mb4_0900_ai_ci' AFTER `accident_description`;

-- ----------------------------
-- Table structure for sl_truck_trips
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_trips`;
CREATE TABLE `sl_truck_trips`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车次名称',
  `departure_time` int(0) NULL DEFAULT NULL COMMENT '发车时间（分钟）',
  `transport_line_id` bigint(0) NULL DEFAULT NULL COMMENT '运输路线id',
  `period` tinyint(0) NOT NULL COMMENT '周期，1为天，2为周，3为月',
  `estimated_time` int(0) NULL DEFAULT NULL COMMENT '持续时间（分钟）',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '状态  0：禁用   1：正常',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车次信息表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_truck_trips`
	ADD UNIQUE INDEX `name` (`name`);
ALTER TABLE `sl_truck_trips`
	DROP INDEX `name`;

-- ----------------------------
-- Table structure for sl_truck_trips_truck_driver
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_trips_truck_driver`;
CREATE TABLE `sl_truck_trips_truck_driver`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `truck_id` bigint(0) NULL DEFAULT NULL COMMENT '车辆id',
  `transport_trips_id` bigint(0) NULL DEFAULT NULL COMMENT '车次id',
  `driver_id` bigint(0) NULL DEFAULT NULL COMMENT '司机id',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车次与车辆和司机关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_truck_type
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_type`;
CREATE TABLE `sl_truck_type`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车辆类型名称',
  `allowable_load` decimal(32, 2) NULL DEFAULT NULL COMMENT '准载重量',
  `allowable_volume` decimal(32, 2) NULL DEFAULT NULL COMMENT '准载体积',
  `measure_long` decimal(32, 2) NULL DEFAULT NULL COMMENT '长',
  `measure_width` decimal(32, 2) NULL DEFAULT NULL COMMENT '宽',
  `measure_high` decimal(32, 2) NULL DEFAULT NULL COMMENT '高',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '状态 0：禁用 1：正常',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name_index`(`name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车辆类型表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_truck_type`
    CHANGE COLUMN `allowable_load` `allowable_load` DECIMAL(32,2) NULL DEFAULT NULL COMMENT '准载重量，单位：吨' AFTER `name`,
    CHANGE COLUMN `allowable_volume` `allowable_volume` DECIMAL(32,2) NULL DEFAULT NULL COMMENT '准载体积，单位：立方米' AFTER `allowable_load`,
    CHANGE COLUMN `measure_long` `measure_long` DECIMAL(32,2) NULL DEFAULT NULL COMMENT '长，单位：米' AFTER `allowable_volume`,
    CHANGE COLUMN `measure_width` `measure_width` DECIMAL(32,2) NULL DEFAULT NULL COMMENT '宽，单位：米' AFTER `measure_long`,
    CHANGE COLUMN `measure_high` `measure_high` DECIMAL(32,2) NULL DEFAULT NULL COMMENT '高，单位：米' AFTER `measure_width`;

-- ----------------------------
-- Table structure for sl_truck_type_goods_type
-- ----------------------------
DROP TABLE IF EXISTS `sl_truck_type_goods_type`;
CREATE TABLE `sl_truck_type_goods_type`  (
  `id` bigint(0) NOT NULL,
  `truck_type_id` bigint(0) NOT NULL COMMENT '车辆类型id',
  `goods_type_id` bigint(0) NOT NULL COMMENT '货物类型id',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `truck_type_id`(`truck_type_id`) USING BTREE,
  INDEX `goods_type_id`(`goods_type_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车辆类型与货物类型关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_work_history_scheduling
-- ----------------------------
DROP TABLE IF EXISTS `sl_work_history_scheduling`;
CREATE TABLE `sl_work_history_scheduling`  (
  `id` bigint(0) NOT NULL COMMENT '历史记录id',
  `user_id` bigint(0) NOT NULL COMMENT '员工id',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工手机号',
  `employee_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工编号',
  `work_day` int(0) NOT NULL COMMENT '上班日，格式yyyyMMdd',
  `work_start_time` datetime(0) NOT NULL COMMENT '工作开始时间',
  `work_end_time` datetime(0) NOT NULL COMMENT '工作结束时间',
  `user_type` tinyint(0) NOT NULL COMMENT '1:员工，2：快递员，3：司机',
  `work_pattern_type` tinyint(0) NOT NULL COMMENT '工作模式类型1：礼拜制，2：连续制',
  `work_pattern_id` bigint(0) NOT NULL COMMENT '工作模式id，如果没有工作模式，则该用户是都有模式',
  `created` datetime(0) NOT NULL COMMENT '创建时间',
  `updated` datetime(0) NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_user_id`(`user_id`) USING BTREE COMMENT '员工id索引',
  INDEX `index_created`(`created`) USING BTREE COMMENT '创建时间索引',
  INDEX `index_updated`(`updated`) USING BTREE COMMENT '更新时间索引'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '工作历史表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_work_history_scheduling`
	CHANGE COLUMN `work_day` `work_day` INT(10) NOT NULL COMMENT '上班日 1-31' AFTER `employee_number`,
	ADD COLUMN `work_month` INT(10) NOT NULL COMMENT '上班月 1-12' AFTER `work_day`;

ALTER TABLE `sl_work_history_scheduling`
	CHANGE COLUMN `work_month` `work_month` VARCHAR(50) NOT NULL DEFAULT '' COMMENT '上班月 1-12' AFTER `work_day`;

ALTER TABLE `sl_work_history_scheduling`
	DROP COLUMN `work_start_time`,
	DROP COLUMN `work_end_time`;

ALTER TABLE `sl_work_history_scheduling`
	DROP INDEX `index_user_id`;

ALTER TABLE `sl_work_history_scheduling`
	DROP INDEX `index_created`,
	DROP INDEX `index_updated`;

-- ----------------------------
-- Table structure for sl_work_pattern
-- ----------------------------
DROP TABLE IF EXISTS `sl_work_pattern`;
CREATE TABLE `sl_work_pattern`  (
  `id` bigint(0) NOT NULL COMMENT '工作模式id',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工作模式名称',
  `user_type` tinyint(0) NOT NULL DEFAULT 1 COMMENT '1:员工，2：快递员，3：司机',
  `work_pattern_type` tinyint(0) NOT NULL COMMENT '工作模式类型1：礼拜制，2：连续制',
  `monday` tinyint(0) NOT NULL DEFAULT 0 COMMENT '礼拜制，周一是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `tuesday` tinyint(0) NOT NULL DEFAULT 0 COMMENT '礼拜制，周二是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `wednesday` tinyint(0) NOT NULL DEFAULT 0 COMMENT '礼拜制，三是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `thursday` tinyint(0) NOT NULL DEFAULT 0 COMMENT '礼拜制，周四是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `friday` tinyint(0) NOT NULL DEFAULT 0 COMMENT '礼拜制，周五是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `saturday` tinyint(0) NOT NULL DEFAULT 0 COMMENT '礼拜制，周六是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `sunday` tinyint(0) NOT NULL DEFAULT 0 COMMENT '礼拜制，周日是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `work_day_num` int(0) NOT NULL DEFAULT 0 COMMENT '连续制，连续工作天数',
  `rest_day_num` int(0) NOT NULL COMMENT '连续制，休息天数',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '工作模式使用状态，1：正常使用2：停用了',
  `work_start_minute1` int(0) NOT NULL COMMENT '开始工作分钟数1，从凌晨开始算起',
  `work_end_minute1` int(0) NOT NULL COMMENT '结束工作分钟数1，从凌晨开始算起',
  `creater` bigint(0) NOT NULL COMMENT '创建者',
  `created` datetime(0) NOT NULL COMMENT '创建时间',
  `updater` bigint(0) NOT NULL COMMENT '修改者',
  `updated` datetime(0) NOT NULL COMMENT '修改时间',
  `is_delete` bit(1) NOT NULL DEFAULT b'0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE,
  INDEX `index_created`(`created`) USING BTREE,
  INDEX `index_updated`(`updated`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '工作模式表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_work_scheduling
-- ----------------------------
DROP TABLE IF EXISTS `sl_work_scheduling`;
CREATE TABLE `sl_work_scheduling`  (
  `id` bigint(0) NOT NULL COMMENT '主键',
  `user_id` bigint(0) NOT NULL,
  `user_type` tinyint(0) NOT NULL COMMENT '1:员工，2：快递员，3：司机',
  `agency_id` bigint(0) NOT NULL COMMENT '快递员网点',
  `employee_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工编号',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工手机号',
  `state` int(0) NOT NULL COMMENT '1:正常，2:停用',
  `work_pattern_id` bigint(0) NOT NULL COMMENT '工作模式id，如果没有工作模式，则该用户是都有模式',
  `work_pattern_type` tinyint(0) NOT NULL COMMENT '工作模式类型1：礼拜制，2：连续制',
  `work_pattern_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `monday` tinyint(0) NOT NULL COMMENT '礼拜制，周一是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `tuesday` tinyint(0) NOT NULL COMMENT '礼拜制，周二是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `wednesday` tinyint(0) NOT NULL COMMENT '礼拜制，周三是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `thursday` tinyint(0) NOT NULL COMMENT '礼拜制，周四是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `friday` tinyint(0) NOT NULL COMMENT '礼拜制，周五是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `saturday` tinyint(0) NOT NULL COMMENT '礼拜制，周六是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `sunday` tinyint(0) NOT NULL COMMENT '礼拜制，周日是否上班,0：表示未填，1:代表上班，2：代表不上班',
  `work_day_num` int(0) NOT NULL COMMENT '连续制，连续工作天数',
  `rest_day_num` int(0) NOT NULL COMMENT '连续制，休息天数',
  `work_continue_start_time` datetime(0) NULL DEFAULT NULL COMMENT '连续制，开始工作日期，用来计算工作时间',
  `creater` bigint(0) NOT NULL COMMENT '创建者',
  `created` datetime(0) NOT NULL COMMENT '创建时间',
  `updater` bigint(0) NOT NULL COMMENT '更新者',
  `updated` datetime(0) NOT NULL ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  `is_delete` bit(1) NOT NULL COMMENT '逻辑删除',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_user_id`(`user_id`) USING BTREE,
  INDEX `index_agency_id`(`agency_id`) USING BTREE,
  INDEX `index_created`(`created`) USING BTREE,
  INDEX `index_updated`(`updated`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工排班信息表' ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;

ALTER TABLE `sl_work_scheduling`
        CHANGE COLUMN `user_id` `user_id` BIGINT(19) NOT NULL COMMENT '员工编号' AFTER `id`,
        DROP COLUMN `work_pattern_type`,
        DROP COLUMN `work_pattern_name`,
        DROP COLUMN `monday`,
        DROP COLUMN `tuesday`,
        DROP COLUMN `wednesday`,
        DROP COLUMN `thursday`,
        DROP COLUMN `friday`,
        DROP COLUMN `saturday`,
        DROP COLUMN `sunday`,
        DROP COLUMN `work_day_num`,
        DROP COLUMN `rest_day_num`,
        DROP COLUMN `work_continue_start_time`;

ALTER TABLE `sl_work_scheduling`
ADD COLUMN `work_continue_start_time` DATETIME NULL DEFAULT NULL COMMENT '连续制，开始工作日期，用来计算工作时间' AFTER `work_pattern_id`;

ALTER TABLE `sl_work_scheduling`
	DROP INDEX `index_user_id`,
	ADD UNIQUE INDEX `index_user_id` (`user_id`) USING BTREE;

ALTER TABLE `sl_work_scheduling`
	CHANGE COLUMN `work_pattern_id` `work_pattern_id` BIGINT(19) NULL COMMENT '工作模式id，如果没有工作模式，默认不上班' AFTER `state`;

ALTER TABLE `sl_work_scheduling`
	CHANGE COLUMN `agency_id` `agency_id` BIGINT(19) NOT NULL COMMENT '网点ID' AFTER `user_type`,
	CHANGE COLUMN `employee_number` `employee_number` VARCHAR(50) NOT NULL COMMENT '员工账号' COLLATE 'utf8mb4_0900_ai_ci' AFTER `agency_id`;

CREATE TABLE `undo_log` (
    `id` BIGINT(19) NOT NULL AUTO_INCREMENT,
    `branch_id` BIGINT(19) NOT NULL,
    `xid` VARCHAR(100) NOT NULL COLLATE 'utf8_general_ci',
    `context` VARCHAR(128) NOT NULL COLLATE 'utf8_general_ci',
    `rollback_info` LONGBLOB NOT NULL,
    `log_status` INT(10) NOT NULL,
    `log_created` DATETIME NOT NULL,
    `log_modified` DATETIME NOT NULL,
    `ext` VARCHAR(100) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
    PRIMARY KEY (`id`) USING BTREE,
    UNIQUE INDEX `ux_undo_log` (`xid`, `branch_id`) USING BTREE
)
    COLLATE='utf8_general_ci'
ENGINE=InnoDB
AUTO_INCREMENT=321
;

-- ----------------------------
-- Table structure for sl_fail_msg
-- ----------------------------
DROP TABLE IF EXISTS `sl_fail_msg`;
CREATE TABLE `sl_fail_msg`  (
  `id` bigint(0) NOT NULL,
  `exchange` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '交换机',
  `routing_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由key',
  `msg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '消息内容',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `created`(`created`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '失败消息记录表' ROW_FORMAT = Dynamic;