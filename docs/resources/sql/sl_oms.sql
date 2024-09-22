CREATE DATABASE sl_oms charset=utf8mb4;
USE sl_oms;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sl_order
-- ----------------------------
DROP TABLE IF EXISTS `sl_order`;
CREATE TABLE `sl_order`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `trading_order_no` bigint(0) NULL DEFAULT NULL COMMENT '交易系统订单号',
  `payment_channel` bigint(0) NULL DEFAULT NULL COMMENT '支付渠道',
  `payment_method` tinyint(0) NULL DEFAULT NULL COMMENT '付款方式,1.预结2到付',
  `payment_status` tinyint(0) NULL DEFAULT NULL COMMENT '付款状态,1.未付2已付',
  `amount` decimal(32, 2) NULL DEFAULT NULL COMMENT '金额',
  `refund` decimal(12, 2) NULL DEFAULT 0.00 COMMENT '退款金额【付款后，单位：元',
  `is_refund` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否有退款：YES，NO',
  `order_type` tinyint(0) NOT NULL COMMENT '订单类型，1为同城订单，2为城际订单',
  `pickup_type` tinyint(0) NOT NULL COMMENT '取件类型，1为网点自寄，2为上门取件',
  `member_id` bigint(0) NULL DEFAULT NULL COMMENT '下单客户ID',
  `receiver_member_id` bigint(0) NULL DEFAULT NULL COMMENT '收件人ID',
  `status` int(0) NULL DEFAULT NULL COMMENT '订单状态',
  `receiver_province_id` bigint(0) NULL DEFAULT NULL COMMENT '收件人省份id',
  `receiver_city_id` bigint(0) NULL DEFAULT NULL COMMENT '收件人城市id',
  `receiver_county_id` bigint(0) NULL DEFAULT NULL COMMENT '收件人区县id',
  `receiver_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收件人详细地址',
  `receiver_address_id` bigint(0) NULL DEFAULT NULL COMMENT '收件人地址id',
  `receiver_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收件人姓名',
  `receiver_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收件人电话',
  `sender_province_id` bigint(0) NULL DEFAULT NULL COMMENT '发件人省份id',
  `sender_city_id` bigint(0) NULL DEFAULT NULL COMMENT '发件人城市id',
  `sender_county_id` bigint(0) NULL DEFAULT NULL COMMENT '发件人区县id',
  `sender_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发件人详细地址',
  `sender_address_id` bigint(0) NULL DEFAULT NULL COMMENT '发件人地址id',
  `sender_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发件人姓名',
  `sender_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发件人电话',
  `current_agency_id` bigint(0) NULL DEFAULT NULL COMMENT '订单当前所属网点',
  `distance` (10, 6) NULL DEFAULT NULL COMMENT '距离，单位：公里',
  `mark` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NOT NULL COMMENT '下单时间',
  `estimated_start_time` datetime(0) NULL DEFAULT NULL COMMENT '预计取件开始时间',
  `estimated_arrival_time` datetime(0) NULL DEFAULT NULL COMMENT '预计到达时间',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_order`
	CHANGE COLUMN `distance` `distance` DOUBLE NULL DEFAULT NULL COMMENT '距离，单位：米' AFTER `estimated_start_time`;
ALTER TABLE `sl_order`
	CHANGE COLUMN `trading_channel` `trading_channel` VARCHAR(50) NOT NULL DEFAULT '0' COMMENT '支付渠道【支付宝、微信、现金、免单挂账】' COLLATE 'utf8mb4_0900_ai_ci' AFTER `trading_order_no`;

-- ----------------------------
-- Table structure for sl_order_cargo
-- ----------------------------
DROP TABLE IF EXISTS `sl_order_cargo`;
CREATE TABLE `sl_order_cargo`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `order_id` bigint(0) NOT NULL COMMENT '订单id',
  `tran_order_id` bigint(0) NULL DEFAULT NULL COMMENT '运单id',
  `goods_type_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '货物类型id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '货物名称',
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '货物单位',
  `cargo_value` decimal(32, 2) NULL DEFAULT NULL COMMENT '货品货值',
  `cargo_barcode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '货品条码',
  `quantity` int(0) NULL DEFAULT NULL COMMENT '货品数量',
  `volume` decimal(32, 4) NULL DEFAULT NULL COMMENT '货品体积',
  `weight` decimal(32, 2) NULL DEFAULT NULL COMMENT '货品重量',
  `remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '货品备注',
  `total_volume` decimal(32, 4) NULL DEFAULT NULL COMMENT '货品总体积',
  `total_weight` decimal(32, 2) NULL DEFAULT NULL COMMENT '货品总重量',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `order_id`(`order_id`) USING BTREE,
  INDEX `created`(`created`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '货品总重量 ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_order_location
-- ----------------------------
DROP TABLE IF EXISTS `sl_order_location`;
CREATE TABLE `sl_order_location`  (
  `id` bigint(0) NOT NULL COMMENT 'id',
  `order_id` bigint(0) NOT NULL COMMENT '订单id',
  `send_location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发货地址坐标',
  `receive_location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货地址坐标',
  `send_agent_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发货起始网点计算结果',
  `receive_agent_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '接受终止网点计算结果',
  `status` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '记录状态 0：无效，1有效',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单位置信息 ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_hot_good
-- ----------------------------
DROP TABLE IF EXISTS `sl_hot_good`;
CREATE TABLE `sl_hot_good` (
	`id` BIGINT(19) NOT NULL COMMENT 'id',
	`goods_type_id` VARCHAR(20) NOT NULL COMMENT '货物类型id' COLLATE 'utf8mb4_0900_ai_ci',
	`name` VARCHAR(255) NULL DEFAULT NULL COMMENT '货物名称' COLLATE 'utf8mb4_0900_ai_ci',
	`unit` VARCHAR(255) NULL DEFAULT NULL COMMENT '货物单位' COLLATE 'utf8mb4_0900_ai_ci',
	`cargo_value` DECIMAL(32,8) NULL DEFAULT NULL COMMENT '货品货值',
	`cargo_barcode` VARCHAR(255) NULL DEFAULT NULL COMMENT '货品条码' COLLATE 'utf8mb4_0900_ai_ci',
	`quantity` INT(10) NULL DEFAULT NULL COMMENT '货品数量',
	`volume` DECIMAL(32,10) NULL DEFAULT NULL COMMENT '货品体积',
	`weight` DECIMAL(32,10) NULL DEFAULT NULL COMMENT '货品重量',
	`remark` TEXT NULL DEFAULT NULL COMMENT '货品备注' COLLATE 'utf8mb4_0900_ai_ci',
	`total_volume` DECIMAL(32,10) NULL DEFAULT NULL COMMENT '货品总体积',
	`total_weight` DECIMAL(32,10) NULL DEFAULT NULL COMMENT '货品总重量',
	`created` DATETIME NULL DEFAULT NULL COMMENT '创建时间',
	`updated` DATETIME NULL DEFAULT NULL COMMENT '更新时间',
	PRIMARY KEY (`id`) USING BTREE,
	INDEX `name` (`name`) USING BTREE,
	INDEX `created` (`created`) USING BTREE
)
COMMENT='热门货物 '
COLLATE='utf8mb4_0900_ai_ci'
ENGINE=InnoDB
;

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
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
