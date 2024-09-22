CREATE DATABASE sl_carriage charset=utf8mb4;
USE sl_carriage;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sl_carriage
-- ----------------------------
DROP TABLE IF EXISTS `sl_carriage`;
CREATE TABLE `sl_carriage`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '运费模板id',
  `template_type` tinyint(0) NOT NULL COMMENT '模板类型，1-同城寄 2-省内寄 3-经济区互寄 4-跨省',
  `transport_type` tinyint(0) NOT NULL COMMENT '运送类型，1-普快 2-特快',
  `associated_city` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '关联城市，1-全国 2-京津冀 3-江浙沪 4-川渝 5-黑吉辽',
  `first_weight` double NOT NULL COMMENT '首重价格',
  `continuous_weight` double NOT NULL DEFAULT 1 COMMENT '续重价格',
  `light_throwing_coefficient` int(0) NOT NULL COMMENT '轻抛系数',
  `created` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `updated` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '运费模板表' ROW_FORMAT = Dynamic;

ALTER TABLE `sl_carriage`
    MODIFY COLUMN `id` bigint(20) NOT NULL COMMENT '运费模板id' FIRST;

SET FOREIGN_KEY_CHECKS = 1;
