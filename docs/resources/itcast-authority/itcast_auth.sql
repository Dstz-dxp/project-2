SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for caiqk_application
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_application`;
CREATE TABLE `caiqk_application`  (
                                       `id` bigint(20) NOT NULL COMMENT 'ID',
                                       `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '编码',
                                       `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '名称',
                                       `status` bit(1) NULL DEFAULT b'1' COMMENT '状态',
                                       `describe_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '描述',
                                       `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路径',
                                       `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '颜色',
                                       `logo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'logo图片',
                                       `create_time` datetime NULL DEFAULT NULL,
                                       `create_user` bigint(20) NULL DEFAULT NULL,
                                       `update_time` datetime NULL DEFAULT NULL,
                                       `update_user` bigint(20) NULL DEFAULT NULL,
                                       `last_use_time` datetime NULL DEFAULT NULL,
                                       PRIMARY KEY (`id`) USING BTREE,
                                       UNIQUE INDEX `index_app_name`(`name`) USING BTREE,
                                       UNIQUE INDEX `index_app_code_tenant`(`name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '应用' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of caiqk_application
-- ----------------------------

-- ----------------------------
-- Table structure for caiqk_auth_menu
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_menu`;
CREATE TABLE `caiqk_auth_menu` (
                                    `id` bigint NOT NULL COMMENT '主键',
                                    `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '菜单名称',
                                    `describe_` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '功能描述',
                                    `is_public` bit(1) DEFAULT b'0' COMMENT '是否公开菜单\r\n就是无需分配就可以访问的。所有人可见',
                                    `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '对应路由path',
                                    `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '对应路由组件component',
                                    `is_enable` bit(1) DEFAULT b'1' COMMENT '状态',
                                    `sort_value` int DEFAULT '1' COMMENT '排序',
                                    `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '菜单图标',
                                    `group_` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '菜单分组',
                                    `application_id` bigint DEFAULT NULL COMMENT '应用id',
                                    `parent_id` bigint DEFAULT '0' COMMENT '父级菜单id',
                                    `create_user` bigint DEFAULT NULL COMMENT '创建人id',
                                    `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                    `hidden` float DEFAULT NULL COMMENT '隐藏字段',
                                    `update_user` bigint DEFAULT NULL COMMENT '更新人id',
                                    `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                    PRIMARY KEY (`id`) USING BTREE,
                                    UNIQUE KEY `PAM_name` (`name`,`application_id`) USING BTREE,
                                    KEY `INX_STATUS` (`is_enable`,`is_public`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='菜单';

-- ----------------------------
-- Records of caiqk_auth_menu
-- ----------------------------
INSERT INTO `caiqk_auth_menu` VALUES (101, '用户管理', '系统管理', b'0', '/users/user-list', '/users/user-list/index', b'1', 1, 'el-icon-user-solid', '', 1, 0, 1, '2019-08-20 23:35:12', 1, '2022-02-22 09:30:41');
INSERT INTO `caiqk_auth_menu` VALUES (104, '监控管理', '开发者', b'0', '/developer', '/developer/index', b'1', 6, 'el-icon-user-solid', '', 1, 0, 1, '2019-12-08 06:38:34', 1, '2021-04-12 18:23:14');
INSERT INTO `caiqk_auth_menu` VALUES (603976297063910529, '菜单配置', '', b'0', '/menu', '/menu/index', b'1', 2, 'el-icon-s-order', '', 1, 0, 1, '2019-08-07 23:46:11', 1, '2022-03-25 11:09:24');
INSERT INTO `caiqk_auth_menu` VALUES (603981723864141121, '角色管理', '', b'0', '/role', '/role/index', b'1', 2, 'el-icon-s-custom', '', 1, 0, 1, '2019-08-10 00:07:45', 1, '2021-04-14 00:48:00');
INSERT INTO `caiqk_auth_menu` VALUES (603982542332235201, '组织管理', '', b'0', '/organization', '/organization/index', b'1', 3, 'el-icon-s-flag', '', 1, 0, 1, '2019-08-06 16:11:00', 1, '2021-04-14 00:50:26');
INSERT INTO `caiqk_auth_menu` VALUES (603982713849908801, '岗位管理', '', b'0', '/post', '/post/index', b'1', 4, 'el-icon-s-platform', '', 1, 0, 1, '2019-08-07 00:11:41', 1, '2021-04-08 02:12:12');
INSERT INTO `caiqk_auth_menu` VALUES (605078672772170209, '操作日志', '', b'0', '/monitoring/log-operation', '/monitoring/log-operation/index', b'1', 1, '', '', 1, 104, 1, '2019-08-01 00:46:38', 1, '2021-04-01 10:09:52');
INSERT INTO `caiqk_auth_menu` VALUES (645215230518909025, '登录日志', '', b'0', '/monitoring/log-login', '/monitoring/log-login/index', b'1', 0, '', '', 1, 104, 3, '2019-11-19 18:54:59', 1, '2021-04-01 10:09:52');
INSERT INTO `caiqk_auth_menu` VALUES (829717676565049825, '应用管理', '', b'0', '/adhibition', '/adhibition/index', b'1', 5, 'el-icon-menu', '', 1, 0, 1, '2021-04-08 22:01:50', 1, '2021-04-14 00:47:35');
INSERT INTO `caiqk_auth_menu` VALUES (834002593268115937, '首页', '', b'0', '/dashboard', '/dashboard/index', b'1', 0, 'el-icon-s-home', '', 1, 0, 1, '2021-04-20 17:48:33', 1, '2022-04-30 17:57:54');

-- ----------------------------
-- Table structure for caiqk_auth_resource
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_resource`;
CREATE TABLE `caiqk_auth_resource`  (
                                         `id` bigint(20) NOT NULL COMMENT 'ID',
                                         `code` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '资源编码\n规则：\n链接：\n数据列：\n按钮：',
                                         `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '接口名称',
                                         `menu_id` bigint(20) NULL DEFAULT NULL COMMENT '菜单ID\n#c_auth_menu',
                                         `method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
                                         `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
                                         `describe_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '接口描述',
                                         `application_id` bigint(20) NULL DEFAULT NULL COMMENT '应用id',
                                         `create_user` bigint(20) NULL DEFAULT NULL COMMENT '创建人id',
                                         `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                         `update_user` bigint(20) NULL DEFAULT NULL COMMENT '更新人id',
                                         `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                         PRIMARY KEY (`id`) USING BTREE,
                                         UNIQUE INDEX `UN_CODE`(`code`) USING BTREE COMMENT '编码唯一'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '资源' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of caiqk_auth_resource
-- ----------------------------
INSERT INTO `caiqk_auth_resource` VALUES (643444685339100193, 'org:add', '添加', 603982542332235201, 'POST', '/org', '', 1, 3, '2019-11-12 13:39:28', 3, '2019-11-12 13:39:50');
INSERT INTO `caiqk_auth_resource` VALUES (643444685339100194, 'role:config', '配置', 603981723864141121, 'POST', '/role/authority', '', 1, 3, '2019-11-12 13:39:28', 3, '2020-03-04 19:57:51');
INSERT INTO `caiqk_auth_resource` VALUES (643444685339100195, 'resource:add', '添加资源', 603976297063910529, 'POST', '/resource', '', 1, 3, '2019-11-12 13:39:28', 1, '2021-03-20 01:47:26');
INSERT INTO `caiqk_auth_resource` VALUES (643444685339100196, 'resource:update', '修改资源', 603976297063910529, 'PUT', '/resource', '', 1, 3, '2019-11-12 13:39:28', 1, '2021-03-20 01:47:34');
INSERT INTO `caiqk_auth_resource` VALUES (643444685339100197, 'resource:delete', '删除资源', 603976297063910529, 'DELETE', '/resource', '', 1, 3, '2019-11-12 13:39:28', 1, '2021-03-20 01:47:40');
INSERT INTO `caiqk_auth_resource` VALUES (643444819758154945, 'org:update', '修改', 603982542332235201, 'PUT', '/org', '', 1, 3, '2019-11-12 13:40:00', 3, '2019-11-12 13:40:00');
INSERT INTO `caiqk_auth_resource` VALUES (643444858974897441, 'org:delete', '删除', 603982542332235201, 'DELETE', '/org', '', 1, 3, '2019-11-12 13:40:09', 3, '2019-11-12 13:40:09');
INSERT INTO `caiqk_auth_resource` VALUES (643444897201784193, 'org:tree', '组织树', 603982542332235201, 'GET', '/org/tree', '', 1, 3, '2019-11-12 13:40:18', 3, '2020-03-04 19:53:41');
INSERT INTO `caiqk_auth_resource` VALUES (643445116756821697, 'station:add', '添加', 603982713849908801, 'POST', '/station', '', 1, 3, '2019-11-12 13:41:11', 3, '2019-11-12 13:41:11');
INSERT INTO `caiqk_auth_resource` VALUES (643445162915137313, 'station:update', '修改', 603982713849908801, 'PUT', '/station', '', 1, 3, '2019-11-12 13:41:22', 3, '2019-11-12 13:41:22');
INSERT INTO `caiqk_auth_resource` VALUES (643445197954353025, 'station:delete', '删除', 603982713849908801, 'DELETE', '/station', '', 1, 3, '2019-11-12 13:41:30', 3, '2019-11-12 13:41:30');
INSERT INTO `caiqk_auth_resource` VALUES (643445229575210977, 'station:page', '分页', 603982713849908801, 'GET', '/station/page', '', 1, 3, '2019-11-12 13:41:38', 3, '2020-04-10 09:21:06');
INSERT INTO `caiqk_auth_resource` VALUES (643445352703199521, 'user:add', '添加', 101, 'POST', '/user', '', 1, 3, '2019-11-12 13:42:07', 3, '2020-03-10 21:34:38');
INSERT INTO `caiqk_auth_resource` VALUES (643445412774021505, 'user:update', '修改', 101, 'PUT', '/user/*', '', 1, 3, '2019-11-12 13:42:21', 1, '2021-11-25 14:53:11');
INSERT INTO `caiqk_auth_resource` VALUES (643445448081672673, 'user:delete', '删除', 101, 'DELETE', '/user', '', 1, 3, '2019-11-12 13:42:30', 3, '2019-11-12 13:42:30');
INSERT INTO `caiqk_auth_resource` VALUES (643445477274028609, 'user:page', '分页', 101, 'GET', '/user/page', '', 1, 3, '2019-11-12 13:42:37', 1, '2021-08-13 17:40:15');
INSERT INTO `caiqk_auth_resource` VALUES (643445514607528609, 'user:import', '导入', 101, 'POST', '/user/importExcel', '', 1, 3, '2019-11-12 13:42:46', 822139309904628833, '2021-03-19 16:40:48');
INSERT INTO `caiqk_auth_resource` VALUES (643445641149680705, 'menu:add', '添加菜单', 603976297063910529, 'POST', '/menu', '', 1, 3, '2019-11-12 13:43:16', 1, '2021-03-20 01:47:50');
INSERT INTO `caiqk_auth_resource` VALUES (643445674330819745, 'menu:update', '修改菜单', 603976297063910529, 'PUT', '/menu', '', 1, 3, '2019-11-12 13:43:24', 1, '2021-03-20 01:47:54');
INSERT INTO `caiqk_auth_resource` VALUES (643445704177487105, 'menu:delete', '删除菜单', 603976297063910529, 'DELETE', '/menu', '', 1, 3, '2019-11-12 13:43:31', 1, '2021-03-20 01:48:00');
INSERT INTO `caiqk_auth_resource` VALUES (643448338154263521, 'role:add', '添加', 603981723864141121, 'POST', '/role', '', 1, 3, '2019-11-12 13:53:59', 3, '2019-11-12 13:53:59');
INSERT INTO `caiqk_auth_resource` VALUES (643448369779315777, 'role:update', '修改', 603981723864141121, 'PUT', '/role', '', 1, 3, '2019-11-12 13:54:06', 3, '2019-11-12 13:54:06');
INSERT INTO `caiqk_auth_resource` VALUES (643448507767723169, 'role:delete', '删除', 603981723864141121, 'DELETE', '/role', '', 1, 3, '2019-11-12 13:54:39', 3, '2019-11-12 13:54:39');
INSERT INTO `caiqk_auth_resource` VALUES (643448611161511169, 'role:page', '分页', 603981723864141121, 'GET', '/role/page', '', 1, 3, '2019-11-12 13:55:04', 3, '2020-03-04 19:55:44');
INSERT INTO `caiqk_auth_resource` VALUES (643448826945869409, 'role:auth', '授权', 603981723864141121, 'POST', '/role/user', '', 1, 3, '2019-11-12 13:55:55', 3, '2020-03-04 19:57:57');
INSERT INTO `caiqk_auth_resource` VALUES (643450770317909249, 'optLog:view', '查看', 605078672772170209, 'GET', '/optLog/page', '', 1, 3, '2019-11-12 14:03:39', 3, '2020-03-10 21:45:24');
INSERT INTO `caiqk_auth_resource` VALUES (643450853134441825, 'optLog:export', '导出', 605078672772170209, 'GET', '/optLog', '', 1, 3, '2019-11-12 14:03:58', 3, '2019-11-12 14:03:58');
INSERT INTO `caiqk_auth_resource` VALUES (645288214990422241, 'optLog:delete', '删除', 605078672772170209, 'DELETE', '/optLog', '', 1, 3, '2019-11-17 15:45:00', 3, '2019-11-17 15:45:00');
INSERT INTO `caiqk_auth_resource` VALUES (645288283693121889, 'loginLog:delete', '删除', 645215230518909025, 'DELETE', '/loginLog', '', 1, 3, '2019-11-17 15:45:16', 3, '2019-11-17 15:45:16');
INSERT INTO `caiqk_auth_resource` VALUES (645288375300915649, 'loginLog:export', '导出', 645215230518909025, 'GET', '/loginLog', '', 1, 3, '2019-11-17 15:45:38', 3, '2019-11-17 15:45:38');
INSERT INTO `caiqk_auth_resource` VALUES (684536767625301441, 'rule:config-get', '配置-查看', 603981723864141121, 'GET', '/role/authority/*', '', 1, 3, '2020-03-04 23:04:44', 3, '2020-03-04 23:26:26');
INSERT INTO `caiqk_auth_resource` VALUES (684539815017848257, 'resource:page', '资源分页', 603976297063910529, 'GET', '/resource/page', '', 1, 3, '2020-03-04 23:16:50', 1, '2021-03-20 01:48:11');
INSERT INTO `caiqk_auth_resource` VALUES (686681252069121761, 'role:user-list', '查看用户', 603981723864141121, 'GET', '/role/user/*', '', 1, 3, '2020-03-10 21:06:09', 3, '2020-03-10 21:06:09');
INSERT INTO `caiqk_auth_resource` VALUES (686690530444191361, 'loginLog:page', '分页查询', 645215230518909025, 'GET', '/loginLog/page', '', 1, 3, '2020-03-10 21:43:01', 3, '2020-03-10 21:47:09');
INSERT INTO `caiqk_auth_resource` VALUES (697738050637137985, 'station:list', '查询', 603982713849908801, 'GET', '/station/list', '', 1, 3, '2020-04-10 09:21:55', 3, '2020-04-10 09:21:55');
INSERT INTO `caiqk_auth_resource` VALUES (819979689903793377, 'role:get', '查看角色', 603981723864141121, 'GET', '/role/*', '', 1, 3, '2021-03-13 17:06:33', 3, '2021-03-13 17:06:33');
INSERT INTO `caiqk_auth_resource` VALUES (819980292310707361, 'menu:resource-tree', '查看菜单资源树', 603981723864141121, 'GET', '/menu/resource/tree', '', 1, 3, '2021-03-13 17:08:56', 3, '2021-03-13 17:08:56');
INSERT INTO `caiqk_auth_resource` VALUES (819980764757114209, 'menu:get', '查看菜单', 603976297063910529, 'GET', '/menu/*', '', 1, 3, '2021-03-13 17:10:49', 1, '2021-03-20 01:48:19');
INSERT INTO `caiqk_auth_resource` VALUES (819981352018401697, 'org:get', '查看组织', 603982542332235201, 'GET', '/org/*', '', 1, 3, '2021-03-13 17:13:09', 3, '2021-03-13 17:13:09');
INSERT INTO `caiqk_auth_resource` VALUES (819981559128939745, 'menu:enable', '禁用菜单', 603976297063910529, 'PUT', '/menu/enable', '', 1, 3, '2021-03-13 17:13:58', 1, '2021-03-20 01:48:28');
INSERT INTO `caiqk_auth_resource` VALUES (819984731746600865, 'org:status', '组织状态变更', 603982542332235201, 'PUT', '/org/status', '', 1, 3, '2021-03-13 17:26:35', 3, '2021-03-13 17:26:35');
INSERT INTO `caiqk_auth_resource` VALUES (819985775964724545, 'org:move', '拖动组织', 603982542332235201, 'PUT', '/org/move', '', 1, 3, '2021-03-13 17:30:44', 3, '2021-03-13 17:30:44');
INSERT INTO `caiqk_auth_resource` VALUES (820003240325155361, 'menu:move', '移动菜单', 603976297063910529, 'PUT', '/menu/move', '', 1, 819970379316561441, '2021-03-13 18:40:08', 819970379316561441, '2021-03-13 18:40:08');
INSERT INTO `caiqk_auth_resource` VALUES (821040097440002593, 'user:get', '查询用户', 101, 'GET', '/user/*', '', 1, 821033290931822305, '2021-03-16 15:20:14', 1, '2021-08-13 17:40:30');
INSERT INTO `caiqk_auth_resource` VALUES (821043867263674209, 'resource:get', '查看资源', 603976297063910529, 'GET', '/resource/*', '', 1, 821033290931822305, '2021-03-16 15:35:12', 1, '2021-03-20 01:48:41');
INSERT INTO `caiqk_auth_resource` VALUES (857648193905653729, 'application:list', '查询应用列表', 603981723864141121, 'GET', '/application/list', '', 1, 1, '2021-06-24 15:47:44', 1, '2021-06-24 15:48:05');
INSERT INTO `caiqk_auth_resource` VALUES (860103477676743073, 'user:listall', '查询全部用户', 101, 'GET', '/user', '', 1, 1, '2021-07-01 10:24:09', 1, '2021-07-01 10:24:09');
INSERT INTO `caiqk_auth_resource` VALUES (874599773141730049, 'user:update-role', '分配角色', 101, 'PUT', '/user/role', '', 1, 1, '2021-08-10 10:27:15', 1, '2021-08-10 10:27:26');
INSERT INTO `caiqk_auth_resource` VALUES (876848743419269377, 'application:page', '分页', 829717676565049825, 'GET', '/application/page', '', 1, 1, '2021-08-16 15:23:52', 1, '2021-08-16 15:23:52');
INSERT INTO `caiqk_auth_resource` VALUES (876848904275022241, 'application:add', '添加', 829717676565049825, 'POST', '/application', '', 1, 1, '2021-08-16 15:24:30', 1, '2021-08-16 15:24:30');
INSERT INTO `caiqk_auth_resource` VALUES (876849034311029281, 'application:update', '修改', 829717676565049825, 'PUT', '/application', '', 1, 1, '2021-08-16 15:25:01', 1, '2021-08-16 15:25:01');
INSERT INTO `caiqk_auth_resource` VALUES (876849208202678913, 'application:delete', '删除', 829717676565049825, 'DELETE', '/application', '', 1, 1, '2021-08-16 15:25:43', 1, '2021-08-16 15:25:43');
INSERT INTO `caiqk_auth_resource` VALUES (906124052698017729, 'user:orgtree', '查看组织树', 101, 'GET', '/org/tree', '', 1, 1, '2021-11-05 10:13:29', 1, '2021-11-05 10:13:29');
INSERT INTO `caiqk_auth_resource` VALUES (906124162924326945, 'user:stationlist', '查看岗位列表', 101, 'GET', '/station/list', '', 1, 1, '2021-11-05 10:13:56', 1, '2021-11-05 10:30:39');
INSERT INTO `caiqk_auth_resource` VALUES (913442483030066881, 'user:password', '修改密码', 101, 'PUT', '/user/password', '', 1, 1, '2021-11-25 14:54:19', 1, '2021-11-25 14:54:19');

-- ----------------------------
-- Table structure for caiqk_auth_role
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_role`;
CREATE TABLE `caiqk_auth_role`  (
                                     `id` bigint(20) NOT NULL,
                                     `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '角色名称',
                                     `code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '角色编码',
                                     `describe_` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '功能描述',
                                     `status` bit(1) NULL DEFAULT b'1' COMMENT '状态',
                                     `readonly` bit(1) NULL DEFAULT b'0' COMMENT '是否内置角色',
                                     `ds_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'SELF' COMMENT '数据权限类型\n#DataScopeType{ALL:1,全部;THIS_LEVEL:2,本级;THIS_LEVEL_CHILDREN:3,本级以及子级;CUSTOMIZE:4,自定义;SELF:5,个人;}',
                                     `repel` bigint(20) NULL DEFAULT NULL COMMENT '互斥角色',
                                     `application_id` bigint(20) NULL DEFAULT NULL COMMENT '应用id',
                                     `create_user` bigint(20) NULL DEFAULT 0 COMMENT '创建人id',
                                     `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                     `update_user` bigint(20) NULL DEFAULT 0 COMMENT '更新人id',
                                     `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                     PRIMARY KEY (`id`) USING BTREE,
                                     UNIQUE INDEX `UN_CODE`(`code`, `application_id`) USING BTREE,
                                     UNIQUE INDEX `PAR_NAME`(`name`, `application_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for caiqk_auth_role_application
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_role_application`;
CREATE TABLE `caiqk_auth_role_application`  (
                                                 `id` bigint(20) NOT NULL COMMENT 'ID',
                                                 `role_id` bigint(20) NULL DEFAULT NULL COMMENT '角色ID',
                                                 `application_id` bigint(20) NULL DEFAULT NULL COMMENT '应用ID',
                                                 `create_time` datetime NULL DEFAULT NULL,
                                                 `create_user` bigint(20) NULL DEFAULT NULL,
                                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色应用关系' ROW_FORMAT = Dynamic;

DROP TABLE IF EXISTS `caiqk_auth_role_authority`;
CREATE TABLE `caiqk_auth_role_authority`  (
                                               `id` bigint(20) NOT NULL COMMENT '主键',
                                               `authority_id` bigint(20) NOT NULL COMMENT '资源id\n#c_auth_resource\n#c_auth_menu',
                                               `authority_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'MENU' COMMENT '权限类型\n#AuthorizeType{MENU:菜单;RESOURCE:资源;}',
                                               `role_id` bigint(20) NOT NULL COMMENT '角色id\n#c_auth_role',
                                               `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                               `create_user` bigint(20) NULL DEFAULT 0 COMMENT '创建人',
                                               PRIMARY KEY (`id`) USING BTREE,
                                               INDEX `IDX_KEY`(`role_id`, `authority_type`, `authority_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色的资源' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for caiqk_auth_role_org
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_role_org`;
CREATE TABLE `caiqk_auth_role_org`  (
                                         `id` bigint(20) NOT NULL COMMENT 'ID',
                                         `role_id` bigint(20) NULL DEFAULT NULL COMMENT '角色ID\n#c_auth_role',
                                         `org_id` bigint(20) NULL DEFAULT NULL COMMENT '部门ID\n#c_core_org',
                                         `create_time` datetime NULL DEFAULT NULL,
                                         `create_user` bigint(20) NULL DEFAULT NULL,
                                         PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色组织关系' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for caiqk_auth_user
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_user`;
CREATE TABLE `caiqk_auth_user`  (
                                     `id` bigint(20) NOT NULL COMMENT 'ID',
                                     `account` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '账号',
                                     `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '姓名',
                                     `org_id` bigint(20) NULL DEFAULT NULL COMMENT '组织ID\n#c_core_org',
                                     `station_id` bigint(20) NULL DEFAULT NULL COMMENT '岗位ID\n#c_core_station',
                                     `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
                                     `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机',
                                     `sex` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '性别\n#Sex{W:女;M:男;N:未知}',
                                     `status` bit(1) NULL DEFAULT b'0' COMMENT '启用状态 1启用 0禁用',
                                     `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像',
                                     `work_describe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '工作描述\r\n比如：  市长、管理员、局长等等   用于登陆展示',
                                     `password_error_last_time` datetime NULL DEFAULT NULL COMMENT '最后一次输错密码时间',
                                     `password_error_num` int(11) NULL DEFAULT 0 COMMENT '密码错误次数',
                                     `password_expire_time` datetime NULL DEFAULT NULL COMMENT '密码过期时间',
                                     `password` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '密码',
                                     `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
                                     `superior` bigint(20) NULL DEFAULT NULL COMMENT '上级领导',
                                     `administrator` bit(1) NOT NULL DEFAULT b'0' COMMENT '超级管理员',
                                     `create_user` bigint(20) NULL DEFAULT 0 COMMENT '创建人id',
                                     `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                     `update_user` bigint(20) NULL DEFAULT 0 COMMENT '更新人id',
                                     `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                     PRIMARY KEY (`id`) USING BTREE,
                                     UNIQUE INDEX `UN_ACCOUNT`(`account`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of caiqk_auth_user
-- ----------------------------
INSERT INTO `caiqk_auth_user` VALUES (1, 'admin', '平台管理员', 874227615173449825, 857940157460957537, '', '13756644565', 'M', b'1', 'http://oss-file-services.oss-cn-zhangjiakou.aliyuncs.com/pd_files/2021/04/ffdc9d9b-287f-4c5c-beb5-8487132898d3.jpg', '超级管理员', '2022-05-06 02:50:15', 0, NULL, 'e10adc3949ba59abbe56e057f20f883e', '2022-05-05 09:32:50', -1, b'1', 1, '2019-09-02 19:32:02', 1, '2021-12-02 09:16:44');

-- ----------------------------
-- Table structure for caiqk_auth_user_group
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_user_group`;
CREATE TABLE `caiqk_auth_user_group`  (
                                           `id` bigint(20) NOT NULL,
                                           `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户组名称',
                                           `user_count` int(11) NOT NULL COMMENT '用户数量',
                                           `role_id` bigint(20) NOT NULL COMMENT '角色id',
                                           `describe_` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '功能描述',
                                           `status` bit(1) NULL DEFAULT b'1' COMMENT '状态',
                                           `create_user` bigint(20) NULL DEFAULT 0 COMMENT '创建人id',
                                           `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                           `update_user` bigint(20) NULL DEFAULT 0 COMMENT '更新人id',
                                           `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                           PRIMARY KEY (`id`) USING BTREE,
                                           UNIQUE INDEX `user_group_name`(`name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户组' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for caiqk_auth_user_group_user
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_user_group_user`;
CREATE TABLE `caiqk_auth_user_group_user`  (
                                                `id` bigint(20) NOT NULL,
                                                `group_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '用户组ID',
                                                `user_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '用户ID',
                                                `create_user` bigint(20) NULL DEFAULT NULL COMMENT '创建人ID',
                                                `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                                PRIMARY KEY (`id`) USING BTREE,
                                                INDEX `IDX_KEY`(`group_id`, `user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户组、用户绑定' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for caiqk_auth_user_role
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_auth_user_role`;
CREATE TABLE `caiqk_auth_user_role`  (
                                          `id` bigint(20) NOT NULL,
                                          `role_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '角色ID\n#c_auth_role',
                                          `user_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '用户ID\n#c_core_accou',
                                          `type` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0用户 1 用户组',
                                          `application_id` bigint(20) NULL DEFAULT NULL COMMENT '应用id',
                                          `create_user` bigint(20) NULL DEFAULT NULL COMMENT '创建人ID',
                                          `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                          PRIMARY KEY (`id`) USING BTREE,
                                          INDEX `IDX_KEY`(`role_id`, `user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色分配\r\n账号角色绑定' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for caiqk_common_login_log
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_common_login_log`;
CREATE TABLE `caiqk_common_login_log`  (
                                            `id` bigint(20) NOT NULL COMMENT '主键',
                                            `request_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作IP',
                                            `user_id` bigint(20) NULL DEFAULT NULL COMMENT '登录人ID',
                                            `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '登录人姓名',
                                            `account` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录人账号',
                                            `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录描述',
                                            `login_date` date NULL DEFAULT NULL COMMENT '登录时间',
                                            `ua` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '浏览器请求头',
                                            `browser` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '浏览器名称',
                                            `browser_version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '浏览器版本',
                                            `operating_system` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作系统',
                                            `location` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录地点',
                                            `create_time` datetime NULL DEFAULT NULL,
                                            `create_user` bigint(20) NULL DEFAULT NULL,
                                            PRIMARY KEY (`id`) USING BTREE,
                                            INDEX `IDX_BROWSER`(`browser`) USING BTREE,
                                            INDEX `IDX_OPERATING`(`operating_system`) USING BTREE,
                                            INDEX `IDX_LOGIN_DATE`(`login_date`, `account`) USING BTREE,
                                            INDEX `IDX_ACCOUNT_IP`(`account`, `request_ip`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '登录日志' ROW_FORMAT = Dynamic;

DROP TABLE IF EXISTS `caiqk_common_opt_log`;
CREATE TABLE `caiqk_common_opt_log`  (
                                          `id` bigint(20) NOT NULL COMMENT '主键',
                                          `request_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作IP',
                                          `type` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'OPT' COMMENT '日志类型\n#LogType{OPT:操作类型;EX:异常类型}',
                                          `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作人',
                                          `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作描述',
                                          `class_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '类路径',
                                          `action_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求方法',
                                          `request_uri` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求地址',
                                          `http_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'GET' COMMENT '请求类型\n#HttpMethod{GET:GET请求;POST:POST请求;PUT:PUT请求;DELETE:DELETE请求;PATCH:PATCH请求;TRACE:TRACE请求;HEAD:HEAD请求;OPTIONS:OPTIONS请求;}',
                                          `params` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '请求参数',
                                          `result` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '返回值',
                                          `ex_desc` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '异常详情信息',
                                          `ex_detail` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '异常描述',
                                          `start_time` timestamp NULL DEFAULT NULL COMMENT '开始时间',
                                          `finish_time` timestamp NULL DEFAULT NULL COMMENT '完成时间',
                                          `consuming_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
                                          `ua` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器',
                                          `create_time` datetime NULL DEFAULT NULL,
                                          `create_user` bigint(20) NULL DEFAULT NULL,
                                          PRIMARY KEY (`id`) USING BTREE,
                                          INDEX `index_type`(`type`) USING BTREE COMMENT '日志类型'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统日志' ROW_FORMAT = Dynamic;

DROP TABLE IF EXISTS `caiqk_core_org`;
CREATE TABLE `caiqk_core_org`  (
                                    `id` bigint(20) NOT NULL COMMENT 'ID',
                                    `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '名称',
                                    `abbreviation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '简称',
                                    `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父ID',
                                    `org_type` tinyint(1) NULL DEFAULT NULL COMMENT '部门类型 1为分公司，2为一级转运中心 3为二级转运中心 4为网点',
                                    `province_id` bigint(20) NULL DEFAULT NULL COMMENT '省',
                                    `city_id` bigint(20) NULL DEFAULT NULL COMMENT '市',
                                    `county_id` bigint(20) NULL DEFAULT NULL COMMENT '区',
                                    `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
                                    `contract_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
                                    `manager_id` bigint(20) NULL DEFAULT NULL COMMENT '负责人id',
                                    `tree_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT ',' COMMENT '树结构',
                                    `sort_value` int(11) NULL DEFAULT 1 COMMENT '排序',
                                    `status` bit(1) NULL DEFAULT b'1' COMMENT '状态',
                                    `describe_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '描述',
                                    `create_time` datetime NULL DEFAULT NULL,
                                    `create_user` bigint(20) NULL DEFAULT NULL,
                                    `update_time` datetime NULL DEFAULT NULL,
                                    `update_user` bigint(20) NULL DEFAULT NULL,
                                    PRIMARY KEY (`id`) USING BTREE,
                                    UNIQUE INDEX `PCO_NAME`(`name`) USING BTREE,
                                    FULLTEXT INDEX `FU_PATH`(`tree_path`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '组织' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for caiqk_core_station
-- ----------------------------
DROP TABLE IF EXISTS `caiqk_core_station`;
CREATE TABLE `caiqk_core_station`  (
                                        `id` bigint(20) NOT NULL COMMENT 'ID',
                                        `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '名称',
                                        `org_id` bigint(20) NULL DEFAULT 0 COMMENT '组织ID\n#c_core_org',
                                        `status` bit(1) NULL DEFAULT b'1' COMMENT '状态',
                                        `describe_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '描述',
                                        `create_time` datetime NULL DEFAULT NULL,
                                        `create_user` bigint(20) NULL DEFAULT NULL,
                                        `update_time` datetime NULL DEFAULT NULL,
                                        `update_user` bigint(20) NULL DEFAULT NULL,
                                        PRIMARY KEY (`id`) USING BTREE,
                                        UNIQUE INDEX `PCS_NAME`(`name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '岗位' ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;