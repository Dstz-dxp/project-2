# sl-express-ms-user使用手册

## 1、说明

user服务主要用于客户(下单用户)数据，地址薄数据记录，
主要功能：

- 提供地址簿功能，可以设置默认地址簿。
- 提供用户功能，存储了包括微信绑定信息，身份信息，名称，电话等。

## 2、技术方案
### 2.1 地址簿表结构
```sql
CREATE TABLE `sl_address_book` (
	`id` BIGINT(19) NOT NULL COMMENT 'id',
	`user_id` BIGINT(19) NULL DEFAULT NULL COMMENT '用户id',
	`type` TINYINT(1) NULL DEFAULT '1' COMMENT '地址簿类型  1寄件 2收件',
	`name` VARCHAR(50) NULL DEFAULT NULL COMMENT '姓名' COLLATE 'utf8mb4_0900_ai_ci',
	`phone_number` VARCHAR(20) NULL DEFAULT NULL COMMENT '电话号' COLLATE 'utf8mb4_0900_ai_ci',
	`extension_number` VARCHAR(10) NULL DEFAULT NULL COMMENT '分机号' COLLATE 'utf8mb4_0900_ai_ci',
	`province_id` BIGINT(19) NULL DEFAULT NULL COMMENT '所属省份id',
	`city_id` BIGINT(19) NULL DEFAULT NULL COMMENT '所属城市id',
	`county_id` BIGINT(19) NULL DEFAULT NULL COMMENT '所属区县id',
	`address` VARCHAR(255) NULL DEFAULT NULL COMMENT '详细地址' COLLATE 'utf8mb4_0900_ai_ci',
	`company_name` VARCHAR(100) NULL DEFAULT NULL COMMENT '公司名称' COLLATE 'utf8mb4_0900_ai_ci',
	`is_default` TINYINT(1) NOT NULL DEFAULT '0' COMMENT '是否默认 0:否，1:是',
	`is_show` TINYINT(1) NOT NULL DEFAULT '1' COMMENT '是否展示 0:否，1:是',
	`created` DATETIME NULL DEFAULT NULL COMMENT '创建时间',
	`updated` DATETIME NULL DEFAULT NULL COMMENT '更新时间',
	PRIMARY KEY (`id`) USING BTREE,
	INDEX `user_id` (`user_id`) USING BTREE
)
COMMENT='地址簿'
COLLATE='utf8mb4_0900_ai_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
;
```
### 2.1 用户表结构
```sql
CREATE TABLE `sl_member` (
	`id` BIGINT(19) NOT NULL COMMENT 'id',
	`auth_id` VARCHAR(255) NULL DEFAULT NULL COMMENT '统一认证id' COLLATE 'utf8mb4_0900_ai_ci',
	`id_card_no` VARCHAR(20) NULL DEFAULT NULL COMMENT '身份证号' COLLATE 'utf8mb4_0900_ai_ci',
	`id_card_no_verify` TINYINT(1) NOT NULL DEFAULT '0' COMMENT '身份证号是否验证0：未验证 1：验证通过 2：验证未通过',
	`phone` VARCHAR(20) NULL DEFAULT NULL COMMENT '手机号' COLLATE 'utf8mb4_0900_ai_ci',
	`name` VARCHAR(200) NULL DEFAULT NULL COMMENT '名称' COLLATE 'utf8mb4_0900_ai_ci',
	`avatar` VARCHAR(200) NULL DEFAULT NULL COMMENT '头像' COLLATE 'utf8mb4_0900_ai_ci',
	`open_id` VARCHAR(200) NULL DEFAULT NULL COMMENT '微信openID' COLLATE 'utf8mb4_0900_ai_ci',
	`sex` TINYINT(3) NULL DEFAULT NULL COMMENT '性别 1-男，0-女',
	`birthday` VARCHAR(200) NULL DEFAULT NULL COMMENT '生日' COLLATE 'utf8mb4_0900_ai_ci',
	`created` DATETIME NULL DEFAULT NULL COMMENT '创建时间',
	`updated` DATETIME NULL DEFAULT NULL COMMENT '更新时间',
	PRIMARY KEY (`id`) USING BTREE,
	INDEX `auth_id` (`auth_id`) USING BTREE
)
COMMENT='用户表'
COLLATE='utf8mb4_0900_ai_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
;
```

## 3、使用
### 3.1 新增用户接口
#### 地址： 
```json
/member
```
#### 参数：
```json
{
  "authId": "", // 微信认证ID
  "created": "", // 创建时间
  "openId": "", // 微信openId
  "phone": ""// 手机号
}
```

### 3.1 实名认证后更新用户信息
#### 地址： 
```json
/member
```
#### 参数：
```json
{
  "idCardNo": "",  // 身份证号
  "idCardNoVerify": 0, // 是否已经实名认证
  "name": "" // 姓名
}
```