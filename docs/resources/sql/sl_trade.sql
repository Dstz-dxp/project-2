CREATE DATABASE sl_trade charset=utf8mb4;
USE sl_trade;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sl_pay_channel
-- ----------------------------
DROP TABLE IF EXISTS `sl_pay_channel`;
CREATE TABLE `sl_pay_channel`  (
  `id` bigint(0) NOT NULL COMMENT '主键',
  `channel_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '通道名称',
  `channel_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '通道唯一标记',
  `domain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '域名',
  `app_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '商户appid',
  `public_key` varchar(2000) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '支付公钥',
  `merchant_private_key` varchar(2000) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '商户私钥',
  `other_config` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '其他配置',
  `encrypt_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'AES混淆密钥',
  `remark` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '说明',
  `notify_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '回调地址',
  `enable_flag` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '是否有效',
  `enterprise_id` bigint(0) NULL DEFAULT NULL COMMENT '商户ID【系统内部识别使用】',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '交易渠道表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_refund_record
-- ----------------------------
DROP TABLE IF EXISTS `sl_refund_record`;
CREATE TABLE `sl_refund_record`  (
  `id` bigint(0) NOT NULL COMMENT '主键',
  `trading_order_no` bigint(0) NOT NULL COMMENT '交易系统订单号【对于三方来说：商户订单】',
  `product_order_no` bigint(0) NOT NULL COMMENT '业务系统订单号',
  `refund_no` bigint(0) NOT NULL COMMENT '本次退款订单号',
  `enterprise_id` bigint(0) NOT NULL COMMENT '商户号',
  `trading_channel` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '退款渠道【支付宝、微信、现金】',
  `refund_status` int(0) NOT NULL COMMENT '退款状态：1-退款中，2-成功, 3-失败',
  `refund_code` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '返回编码',
  `refund_msg` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '返回信息',
  `memo` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '备注【订单门店，桌台信息】',
  `refund_amount` decimal(12, 2) NOT NULL COMMENT '本次退款金额',
  `total` decimal(12, 2) NOT NULL COMMENT '原订单金额',
  `created` datetime(0) NOT NULL COMMENT '创建时间',
  `updated` datetime(0) NOT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `trading_order_no`(`trading_order_no`) USING BTREE,
  INDEX `product_order_no`(`product_order_no`) USING BTREE,
  INDEX `refund_no`(`refund_no`) USING BTREE,
  INDEX `created`(`created`) USING BTREE,
  INDEX `refund_status`(`refund_status`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '退款记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sl_trading
-- ----------------------------
DROP TABLE IF EXISTS `sl_trading`;
CREATE TABLE `sl_trading`  (
  `id` bigint(0) NOT NULL COMMENT '主键',
  `product_order_no` bigint(0) NOT NULL COMMENT '业务系统订单号',
  `trading_order_no` bigint(0) NOT NULL COMMENT '交易系统订单号【对于三方来说：商户订单】',
  `trading_channel` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '支付渠道【支付宝、微信、现金、免单挂账】',
  `trading_type` varchar(22) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '交易类型【付款、退款、免单、挂账】',
  `trading_state` int(0) NOT NULL COMMENT '交易单状态【1-待付款,2-付款中,3-付款失败,4-已结算,5-取消订单,6-免单,7-挂账】',
  `payee_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收款人姓名',
  `payee_id` bigint(0) NULL DEFAULT NULL COMMENT '收款人账户ID',
  `payer_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '付款人姓名',
  `payer_id` bigint(0) NULL DEFAULT NULL COMMENT '付款人Id',
  `trading_amount` decimal(22, 2) NOT NULL COMMENT '交易金额，单位：元',
  `refund` decimal(12, 2) NULL DEFAULT 0.00 COMMENT '退款金额【付款后，单位：元',
  `is_refund` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否有退款：YES，NO',
  `result_code` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '第三方交易返回编码【最终确认交易结果】',
  `result_msg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '第三方交易返回提示消息【最终确认交易信息】',
  `result_json` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '第三方交易返回信息json【分析交易最终信息】',
  `place_order_code` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '统一下单返回编码',
  `place_order_msg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '统一下单返回信息',
  `place_order_json` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '统一下单返回信息json【用于生产二维码、Android ios唤醒支付等】',
  `enterprise_id` bigint(0) NOT NULL COMMENT '商户号',
  `memo` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注【订单门店，桌台信息】',
  `qr_code` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '二维码base64数据',
  `open_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'open_id标识',
  `enable_flag` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否有效',
  `updated` datetime(0) NOT NULL COMMENT '创建时间',
  `created` datetime(0) NOT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_order_id`(`product_order_no`) USING BTREE,
  INDEX `index_tpptrs`(`trading_channel`) USING BTREE,
  INDEX `trading_order_no`(`trading_order_no`) USING BTREE,
  INDEX `trading_state`(`trading_state`) USING BTREE,
  INDEX `created`(`created`) USING BTREE,
  INDEX `enable_flag`(`enable_flag`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '交易订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for undo_log
-- ----------------------------
DROP TABLE IF EXISTS `undo_log`;
CREATE TABLE `undo_log`  (
  `branch_id` bigint(0) NOT NULL COMMENT 'branch transaction id',
  `xid` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'global transaction id',
  `context` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'undo_log context,such as serialization',
  `rollback_info` longblob NOT NULL COMMENT 'rollback info',
  `log_status` int(0) NOT NULL COMMENT '0:normal status,1:defense status',
  `log_created` datetime(6) NOT NULL COMMENT 'create datetime',
  `log_modified` datetime(6) NOT NULL COMMENT 'modify datetime',
  UNIQUE INDEX `ux_undo_log`(`xid`, `branch_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'AT transaction mode undo table' ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
