CREATE DATABASE sl_driver charset=utf8mb4;
USE sl_driver;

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

ALTER TABLE `sl_driver_job`
    CHANGE COLUMN `status` `status` INT(10) NULL DEFAULT NULL COMMENT '作业状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为改派（对应 已交付）、4为已完成（对应 已交付）、5为已作废、6为已完成（已回车登记）' AFTER `end_agency_id`;
ALTER TABLE `sl_driver_job`
    CHANGE COLUMN `status` `status` INT(10) NULL DEFAULT NULL COMMENT '作业状态，1为待执行（对应 待提货）、2为进行中（对应在途）、3为改派（对应 已交付）、4为已交付（对应 已交付）、5为已作废、6为已完成（已回车登记）' AFTER `end_agency_id`;

SET FOREIGN_KEY_CHECKS = 1;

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
AUTO_INCREMENT=300
;
