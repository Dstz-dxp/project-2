## 说明

神领物流项目所依赖使用了一些基础服务，本文将介绍这些基础服务以及它们的部署安装方法。

!> 说明：基础服务都是基于Centos7并且使用docker进行安装的。<br>本地开发环境的ip地址为：192.168.150.101 （建议统一成该ip地址）。

> 服务列表：
>

| 服务名称      | 版本   | 备注                                                         |
| ------------- | ------ | ------------------------------------------------------------ |
| MySQL         | 8.0.29 | 业务数据存储                                                 |
| Redis         | 7.0.4  | 用作缓存以及分布式锁                                         |
| RabbitMQ      | 3.9.17 | 需要集成官方的延迟队列插件                                   |
| Nacos         | v2.1.0 | 配置中心与注册中心解决方案                                   |
| Neo4j         | 4.4.5  | 基于图数据库计算运输路线                                     |
| xxl-job       | 2.3.0  | 分布式定时任务框架                                           |
| MongoDB       | 4.4    | 存储轨迹、作业范围等数据                                     |
| Seata         | 1.5.2  | 分布式事务解决方案                                           |
| Elasticsearch | 7.17.5 | 分布式全文索引解决方案                                       |
| Skywalking | 9.1.0  | 链路追踪解决方案                                             |
| Graylog       | 4.3    | 分布式日志解决方案                                           |
| Leaf       | 1.0.1    | 美团点评分布式ID生成系统                              |
| EagleMap      | 1.0    | 黑马程序员自研开源项目<br />https://eaglemap.itheima.net/    |
| 权限管家      | 1.0.7  | 黑马程序员自研开源项目<br />https://gitee.com/caiqkopen/caiqk-authority |
| nexus | 2.15.1 | maven私服 |
| gogs | 0.12 | git代码管理 |
| Jenkins | lts-jdk11 | 持续集成 |

## MySQL

> Docker部署脚本：
>

~~~shell
docker run \
  -d \
  --name mysql \
  --restart=always \
  -e MYSQL_ROOT_PASSWORD=123 \
  -p 3306:3306 \
  -v /usr/local/src/mysql/conf:/etc/mysql/conf.d \
  -v /usr/local/src/mysql/data:/var/lib/mysql \
  mysql:8.0.29
~~~

- 数据目录：`/usr/local/src/mysql/data`
- 配置文件目录：`/usr/local/src/mysql/conf`，其中的hmy.cnf文件可以自定义mysql配置
- 默认端口：**3306**

> hmy.cnf配置文件内容：
>

~~~bash
[mysqld]
skip-name-resolve
character_set_server=UTF8MB4
datadir=/var/lib/mysql
server-id=1000
~~~

## Redis

> Docker部署脚本：
>

~~~shell
docker run \
  -d \
  --name redis \
  -p 6379:6379 \
  --restart=always \
  -v redis-data:/data \
  redis:7.0.4 \
  --appendonly yes \
  --requirepass "123321"
~~~

- 默认端口：**3306**
- 开启aof持久化方式
- 开启认证，默认密码为：123321

## RabbitMQ

> 由于需要延时队列，所以基于官方的Docker镜像做了定制，并上传于阿里云仓库，可以直接下载使用。
>
> Docker部署脚本：
>

~~~shell
docker run \
 -e RABBITMQ_DEFAULT_USER=sl \
 -e RABBITMQ_DEFAULT_PASS=sl321 \
 --restart=always \
 --name mq \
 --hostname mq1 \
 -p 15672:15672 \
 -p 5672:5672 \
 -d \
 registry.cn-hangzhou.aliyuncs.com/itheima/rabbitmq:3.9.17-management-delayed
~~~

- 地址：http://192.168.150.101:15672/
- 端口：15672（管理界面端口），5672（程序交互端口）
- 用户名：sl，密码：sl321
- 需要创建Virtual Hosts：/dispatch
  ![](assets/1001.png)

## Nacos

> Docker部署脚本（开发环境使用单节点模式以及内嵌数据库的方式）：
>

~~~shell
 docker run \
   --restart=always \
   --env MODE=standalone \
   --name nacos \
   -d \
   -p 8848:8848 \
   nacos/nacos-server:v2.1.0
~~~

- 默认端口：8848
- 默认账号密码：nacos/nacos
- 地址：http://192.168.150.101:8848/nacos/

![image-20220720152552554](assets/image-20220720152552554.png)

## Neo4j

> Docker部署脚本：
>

~~~shell
docker run \
-d \
--restart=always \
--name neo4j \
-p 7474:7474 \
-p 7687:7687 \
-v neo4j:/data \
neo4j:4.4.5
~~~

- 端口：7474（管理界面端口），7687（数据交互端口）
- 数据挂载到默认目录下的neo4j中（/var/lib/docker/volumes/）
- 默认账户密码：neo4j/neo4j（首次登录需要修改密码，我们统一密码成：neo4j123）
- 地址：http://192.168.150.101:7474/browser/

![image-20220720152641978](assets/image-20220720152641978.png)

## xxl-job

> Docker部署脚本：
>

~~~shell
 docker run \
  -e PARAMS="--spring.datasource.url=jdbc:mysql://192.168.150.101:3306/xxl_job?Unicode=true&characterEncoding=UTF-8 \
  --spring.datasource.username=root \
  --spring.datasource.password=123" \
  --restart=always \
  -p 28080:8080 \
  -v xxl-job-admin-applogs:/data/applogs \
  --name xxl-job-admin \
  -d \
  xuxueli/xxl-job-admin:2.3.0
~~~

- 默认端口映射到28080
- 日志挂载到/var/lib/docker/volumes/xxl-job-admin-applogs
- 通过PARAMS环境变量设置数据库链接参数

数据库创建脚本：

~~~sql
#来源：https://gitee.com/xuxueli0323/xxl-job/blob/2.3.0/doc/db/tables_xxl_job.sql
#
# XXL-JOB v2.4.0-SNAPSHOT
# Copyright (c) 2015-present, xuxueli.

CREATE database if NOT EXISTS `xxl_job` default character set utf8mb4 collate utf8mb4_unicode_ci;
use `xxl_job`;

SET NAMES utf8mb4;

CREATE TABLE `xxl_job_info` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_group` int(11) NOT NULL COMMENT '执行器主键ID',
  `job_desc` varchar(255) NOT NULL,
  `add_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `author` varchar(64) DEFAULT NULL COMMENT '作者',
  `alarm_email` varchar(255) DEFAULT NULL COMMENT '报警邮件',
  `schedule_type` varchar(50) NOT NULL DEFAULT 'NONE' COMMENT '调度类型',
  `schedule_conf` varchar(128) DEFAULT NULL COMMENT '调度配置，值含义取决于调度类型',
  `misfire_strategy` varchar(50) NOT NULL DEFAULT 'DO_NOTHING' COMMENT '调度过期策略',
  `executor_route_strategy` varchar(50) DEFAULT NULL COMMENT '执行器路由策略',
  `executor_handler` varchar(255) DEFAULT NULL COMMENT '执行器任务handler',
  `executor_param` varchar(512) DEFAULT NULL COMMENT '执行器任务参数',
  `executor_block_strategy` varchar(50) DEFAULT NULL COMMENT '阻塞处理策略',
  `executor_timeout` int(11) NOT NULL DEFAULT '0' COMMENT '任务执行超时时间，单位秒',
  `executor_fail_retry_count` int(11) NOT NULL DEFAULT '0' COMMENT '失败重试次数',
  `glue_type` varchar(50) NOT NULL COMMENT 'GLUE类型',
  `glue_source` mediumtext COMMENT 'GLUE源代码',
  `glue_remark` varchar(128) DEFAULT NULL COMMENT 'GLUE备注',
  `glue_updatetime` datetime DEFAULT NULL COMMENT 'GLUE更新时间',
  `child_jobid` varchar(255) DEFAULT NULL COMMENT '子任务ID，多个逗号分隔',
  `trigger_status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '调度状态：0-停止，1-运行',
  `trigger_last_time` bigint(13) NOT NULL DEFAULT '0' COMMENT '上次调度时间',
  `trigger_next_time` bigint(13) NOT NULL DEFAULT '0' COMMENT '下次调度时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xxl_job_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `job_group` int(11) NOT NULL COMMENT '执行器主键ID',
  `job_id` int(11) NOT NULL COMMENT '任务，主键ID',
  `executor_address` varchar(255) DEFAULT NULL COMMENT '执行器地址，本次执行的地址',
  `executor_handler` varchar(255) DEFAULT NULL COMMENT '执行器任务handler',
  `executor_param` varchar(512) DEFAULT NULL COMMENT '执行器任务参数',
  `executor_sharding_param` varchar(20) DEFAULT NULL COMMENT '执行器任务分片参数，格式如 1/2',
  `executor_fail_retry_count` int(11) NOT NULL DEFAULT '0' COMMENT '失败重试次数',
  `trigger_time` datetime DEFAULT NULL COMMENT '调度-时间',
  `trigger_code` int(11) NOT NULL COMMENT '调度-结果',
  `trigger_msg` text COMMENT '调度-日志',
  `handle_time` datetime DEFAULT NULL COMMENT '执行-时间',
  `handle_code` int(11) NOT NULL COMMENT '执行-状态',
  `handle_msg` text COMMENT '执行-日志',
  `alarm_status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '告警状态：0-默认、1-无需告警、2-告警成功、3-告警失败',
  PRIMARY KEY (`id`),
  KEY `I_trigger_time` (`trigger_time`),
  KEY `I_handle_code` (`handle_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xxl_job_log_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trigger_day` datetime DEFAULT NULL COMMENT '调度-时间',
  `running_count` int(11) NOT NULL DEFAULT '0' COMMENT '运行中-日志数量',
  `suc_count` int(11) NOT NULL DEFAULT '0' COMMENT '执行成功-日志数量',
  `fail_count` int(11) NOT NULL DEFAULT '0' COMMENT '执行失败-日志数量',
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `i_trigger_day` (`trigger_day`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xxl_job_logglue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL COMMENT '任务，主键ID',
  `glue_type` varchar(50) DEFAULT NULL COMMENT 'GLUE类型',
  `glue_source` mediumtext COMMENT 'GLUE源代码',
  `glue_remark` varchar(128) NOT NULL COMMENT 'GLUE备注',
  `add_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xxl_job_registry` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `registry_group` varchar(50) NOT NULL,
  `registry_key` varchar(255) NOT NULL,
  `registry_value` varchar(255) NOT NULL,
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `i_g_k_v` (`registry_group`,`registry_key`,`registry_value`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xxl_job_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_name` varchar(64) NOT NULL COMMENT '执行器AppName',
  `title` varchar(12) NOT NULL COMMENT '执行器名称',
  `address_type` tinyint(4) NOT NULL DEFAULT '0' COMMENT '执行器地址类型：0=自动注册、1=手动录入',
  `address_list` text COMMENT '执行器地址列表，多地址逗号分隔',
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xxl_job_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL COMMENT '账号',
  `password` varchar(50) NOT NULL COMMENT '密码',
  `role` tinyint(4) NOT NULL COMMENT '角色：0-普通用户、1-管理员',
  `permission` varchar(255) DEFAULT NULL COMMENT '权限：执行器ID列表，多个逗号分割',
  PRIMARY KEY (`id`),
  UNIQUE KEY `i_username` (`username`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xxl_job_lock` (
  `lock_name` varchar(50) NOT NULL COMMENT '锁名称',
  PRIMARY KEY (`lock_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `xxl_job_group`(`id`, `app_name`, `title`, `address_type`, `address_list`, `update_time`) VALUES (1, 'xxl-job-executor-sample', '示例执行器', 0, NULL, '2018-11-03 22:21:31' );
INSERT INTO `xxl_job_info`(`id`, `job_group`, `job_desc`, `add_time`, `update_time`, `author`, `alarm_email`, `schedule_type`, `schedule_conf`, `misfire_strategy`, `executor_route_strategy`, `executor_handler`, `executor_param`, `executor_block_strategy`, `executor_timeout`, `executor_fail_retry_count`, `glue_type`, `glue_source`, `glue_remark`, `glue_updatetime`, `child_jobid`) VALUES (1, 1, '测试任务1', '2018-11-03 22:21:31', '2018-11-03 22:21:31', 'XXL', '', 'CRON', '0 0 0 * * ? *', 'DO_NOTHING', 'FIRST', 'demoJobHandler', '', 'SERIAL_EXECUTION', 0, 0, 'BEAN', '', 'GLUE代码初始化', '2018-11-03 22:21:31', '');
INSERT INTO `xxl_job_user`(`id`, `username`, `password`, `role`, `permission`) VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', 1, NULL);
INSERT INTO `xxl_job_lock` ( `lock_name`) VALUES ( 'schedule_lock');

commit;
~~~

- 访问地址：http://192.168.150.101:28080/xxl-job-admin/
- 默认账号密码：admin/123456

![image-20220720152709364](assets/image-20220720152709364.png)

## MongoDB

> Docker部署脚本：
>

~~~shell
docker run -d \
--name mongodb \
-p 27017:27017 \
--restart=always \
-v mongodb:/data/db \
-e MONGO_INITDB_ROOT_USERNAME=sl \
-e MONGO_INITDB_ROOT_PASSWORD=123321 \
mongo:4.4

#进入容器进行设置
docker exec -it mongodb /bin/bash
#进行认证
mongo -u "sl" -p "123321" --authenticationDatabase "admin"
~~~

- 默认端口：27017
- 数据挂载到/var/lib/docker/volumes/mongodb
- 开启了认证，用户名：sl，密码：123321

## Seata

> Docker部署脚本：
>

~~~shell
docker run -d \
--name seata-server \
--restart always \
-p 8091:8091 \
-p 7091:7091 \
-v /caiqk/seata/config/resources:/seata-server/resources  \
-e SEATA_IP=192.168.150.101 \
seataio/seata-server:1.5.2
~~~

- 默认账号：seata/seata
- 登录地址：http://192.168.150.101:7091/
- 端口：8091（程序交互端口），7091（管理工具端口）
- resources目录下的文件，[点此](https://sl-express.itheima.net/resources/seata/resources.tar)下载，只需要修改application.yml中的nacos地址
- SEATA_IP指定了seata注册到注册中心的服务地址

nacos中的配置文件seata-server.properties：

~~~properties
store.mode = db
store.db.datasource = druid
store.db.dbType = mysql
store.db.driverClassName = com.mysql.cj.jdbc.Driver
store.db.url = jdbc:mysql://192.168.150.101:3306/seata?useUnicode=true&characterEncoding=utf8&autoReconnect=true&allowMultiQueries=true&useSSL=false
store.db.user = root
store.db.password = 123
store.db.minConn = 5
store.db.maxConn = 100
store.db.globalTable = global_table
store.db.branchTable = branch_table
store.db.lockTable = lock_table
store.db.distributedLockTable = distributed_lock
store.db.queryLimit = 100
store.db.maxWait = 5000
~~~

seta表结构：

~~~sql
-- 来源：https://gitee.com/seata-io/seata/blob/v1.5.2/script/server/db/mysql.sql
-- -------------------------------- The script used when storeMode is 'db' --------------------------------
-- the table to store GlobalSession data
CREATE TABLE IF NOT EXISTS `global_table`
(
    `xid`                       VARCHAR(128) NOT NULL,
    `transaction_id`            BIGINT,
    `status`                    TINYINT      NOT NULL,
    `application_id`            VARCHAR(32),
    `transaction_service_group` VARCHAR(32),
    `transaction_name`          VARCHAR(128),
    `timeout`                   INT,
    `begin_time`                BIGINT,
    `application_data`          VARCHAR(2000),
    `gmt_create`                DATETIME,
    `gmt_modified`              DATETIME,
    PRIMARY KEY (`xid`),
    KEY `idx_status_gmt_modified` (`status` , `gmt_modified`),
    KEY `idx_transaction_id` (`transaction_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4;

-- the table to store BranchSession data
CREATE TABLE IF NOT EXISTS `branch_table`
(
    `branch_id`         BIGINT       NOT NULL,
    `xid`               VARCHAR(128) NOT NULL,
    `transaction_id`    BIGINT,
    `resource_group_id` VARCHAR(32),
    `resource_id`       VARCHAR(256),
    `branch_type`       VARCHAR(8),
    `status`            TINYINT,
    `client_id`         VARCHAR(64),
    `application_data`  VARCHAR(2000),
    `gmt_create`        DATETIME(6),
    `gmt_modified`      DATETIME(6),
    PRIMARY KEY (`branch_id`),
    KEY `idx_xid` (`xid`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4;

-- the table to store lock data
CREATE TABLE IF NOT EXISTS `lock_table`
(
    `row_key`        VARCHAR(128) NOT NULL,
    `xid`            VARCHAR(128),
    `transaction_id` BIGINT,
    `branch_id`      BIGINT       NOT NULL,
    `resource_id`    VARCHAR(256),
    `table_name`     VARCHAR(32),
    `pk`             VARCHAR(36),
    `status`         TINYINT      NOT NULL DEFAULT '0' COMMENT '0:locked ,1:rollbacking',
    `gmt_create`     DATETIME,
    `gmt_modified`   DATETIME,
    PRIMARY KEY (`row_key`),
    KEY `idx_status` (`status`),
    KEY `idx_branch_id` (`branch_id`),
    KEY `idx_xid_and_branch_id` (`xid` , `branch_id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4;

CREATE TABLE IF NOT EXISTS `distributed_lock`
(
    `lock_key`       CHAR(20) NOT NULL,
    `lock_value`     VARCHAR(20) NOT NULL,
    `expire`         BIGINT,
    primary key (`lock_key`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4;

INSERT INTO `distributed_lock` (lock_key, lock_value, expire) VALUES ('AsyncCommitting', ' ', 0);
INSERT INTO `distributed_lock` (lock_key, lock_value, expire) VALUES ('RetryCommitting', ' ', 0);
INSERT INTO `distributed_lock` (lock_key, lock_value, expire) VALUES ('RetryRollbacking', ' ', 0);
INSERT INTO `distributed_lock` (lock_key, lock_value, expire) VALUES ('TxTimeoutCheck', ' ', 0);
~~~

![image-20220720152800541](assets/image-20220720152800541.png)

## Elasticsearch

> Docker部署脚本（单节点模式）：
>

~~~shell
docker run -d \
--name elasticsearch \
--restart always \
-p 9200:9200 \
-p 9300:9300 \
-e "discovery.type=single-node" \
-e "ES_JAVA_OPTS=-Xms512m -Xmx512m" \
-v es_data_dir:/usr/share/elasticsearch/data \
-v es_plugins_dir:/usr/share/elasticsearch/plugins \
docker.elastic.co/elasticsearch/elasticsearch:7.17.5
~~~

- 插件目录：es_data_dir
- 数据目录：es_plugins_dir

- http端口：9200
- TCP端口：9300

## Skywalking

> Docker部署脚本（elasticsearch存储模式）：
>

~~~shell
docker run -d \
-e TZ=Asia/Shanghai \
--name oap \
--restart always \
-p 12800:12800 \
-p 11800:11800 \
-e SW_STORAGE=elasticsearch \
-e SW_STORAGE_ES_CLUSTER_NODES=192.168.150.101:9200 \
apache/skywalking-oap-server:9.1.0


docker run -d \
--name oap-ui \
--restart always \
-p 18080:8080 \
-e TZ=Asia/Shanghai \
-e SW_OAP_ADDRESS=http://192.168.150.101:12800 \
apache/skywalking-ui:9.1.0
~~~

- ui管理地址：http://192.168.150.101:18080/general

![image-20220720152818851](assets/image-20220720152818851.png)

## Graylog

> Graylog采用docker-compose方式部署，docker-compose.yml文件内容如下：

~~~yaml
version: '3'
services:
    mongo:
      image: mongo:4.4
      volumes:
        - "mongo_data:/data/db:rw"
      networks:
        - graylog
    elasticsearch:
      image: docker.elastic.co/elasticsearch/elasticsearch-oss:7.17.5
      volumes:
        - "es_data:/usr/share/elasticsearch/data:rw"
      environment:
        - http.host=0.0.0.0
        - transport.host=localhost
        - network.host=0.0.0.0
        - "ES_JAVA_OPTS=-Dlog4j2.formatMsgNoLookups=true -Xms512m -Xmx512m"
      ulimits:
        memlock:
          soft: -1
          hard: -1
      deploy:
        resources:
          limits:
            memory: 1g
      networks:
        - graylog
    graylog:
      image: graylog/graylog:4.3
      volumes:
        - "graylog_data:/usr/share/graylog/data:rw"
      environment:
        # CHANGE ME (must be at least 16 characters)!
        - GRAYLOG_PASSWORD_SECRET=somepasswordpepper
        # Password: admin
        - GRAYLOG_ROOT_PASSWORD_SHA2=8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918
        - GRAYLOG_HTTP_EXTERNAL_URI=http://192.168.150.101:9000/
        - GRAYLOG_WEB_ENDPOINT_URI=http://192.168.150.101:9000/:9000/api
        - GRAYLOG_ROOT_TIMEZONE=Asia/Shanghai
      entrypoint: /usr/bin/tini -- wait-for-it elasticsearch:9200 --  /docker-entrypoint.sh
      networks:
        - graylog
      restart: always
      depends_on:
        - mongo
        - elasticsearch
      ports:
        # Graylog web interface and REST API
        - 9000:9000
        # Syslog TCP
        - 1514:1514
        # Syslog UDP
        - 1514:1514/udp
        # GELF TCP
        - 12201:12201
        # GELF UDP
        - 12201:12201/udp
networks:
    graylog:
      driver: bridge
volumes:
    mongo_data: {}
    es_data: {}
    graylog_data: {}

~~~

~~~shell
#操作

#部署启动
docker-compose --compatibility up

#停止
docker-compose stop

#销毁所有容器以及数据
docker-compose down
~~~

## Leaf

> Leaf是美团开源的id生成系统，我们只用到了号段的方式，并没有使用雪花方式，所以只需要创建数据库表即可，无需安装ZooKeeper。另外，Leaf官方是没有docker镜像的，我们将其进行了镜像制作，并且上传到阿里云仓库，可以直接下载使用。

~~~shell
docker run \
-d \
-v /caiqk/meituan-leaf/leaf.properties:/app/conf/leaf.properties \
--name meituan-leaf \
-p 28838:8080 \
--restart=always \
registry.cn-hangzhou.aliyuncs.com/itheima/meituan-leaf:1.0.1
~~~

> leaf.properties：

~~~properties
leaf.name=leaf-server
leaf.segment.enable=true
leaf.jdbc.url=jdbc:mysql://192.168.150.101:3306/sl_leaf?useUnicode=true&characterEncoding=utf8&autoReconnect=true&allowMultiQueries=true&useSSL=false
leaf.jdbc.username=root
leaf.jdbc.password=123

leaf.snowflake.enable=false
#leaf.snowflake.zk.address=
#leaf.snowflake.port=
~~~

> sl_leaf数据库脚本（只有一张表）：

~~~sql
CREATE TABLE `leaf_alloc` (
  `biz_tag` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `max_id` bigint NOT NULL DEFAULT '1',
  `step` int NOT NULL,
  `description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`biz_tag`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
~~~

> 参考：
>
> https://tech.meituan.com/2017/04/21/mt-leaf.html
>
> https://github.com/Meituan-Dianping/Leaf/blob/master/README_CN.md

## EagleMap

> EagleMap是黑马程序员自研开源项目，地址：https://eaglemap.itheima.net/
>
> 这里我们采用Docker的方式进行部署，我们只使用到了基础服务，所以不需要配置数据库，服务模式采用BASE模式。

~~~shell
docker run -d \
--name eagle-map-server \
-p 8484:8484 \
--net=host \
-v /caiqk/eaglemap/app/application.yml:/app/eagle-map-server/conf/application.yml \
-v /caiqk/eaglemap/app/logs:/app/eagle-map-server/logs \
registry.cn-hangzhou.aliyuncs.com/itheima/eagle-map-server:1.0
~~~

> application.yml配置：

~~~yaml
server:
  port: 8484 #RESTful服务端口
spring:
#  datasource: #数据库的配置
#    driver-class-name: com.mysql.jdbc.Driver
#    url: jdbc:mysql://172.17.2.135:3306/eaglemap?useUnicode=true&characterEncoding=utf8&autoReconnect=true&allowMultiQueries=true&useSSL=false
#    username: root
#    password: root123
eagle:
  #服务模式，可选参数：BASE、COMPLETE，默认：BASE
  #BASE模式中无需配置数据库，只保留基础的地图服务
  service-mode: BASE
  #默认策略，可选参数：BAIDU、AMAP、NONE，默认：NONE
  #如果指定了默认策略，在接口中不指定服务商时才用的策略，如果指定NONE，有系统来决定
  default-provider-strategy: NONE
  baidu-web-api: https://api.map.baidu.com  #百度地图web api服务地址
  baidu-ying-yan-api: http://yingyan.baidu.com #百度地图鹰眼服务地址
  amap-web-api: https://restapi.amap.com #高德地图web api服务地址
  amap-ts-api: https://tsapi.amap.com #高德地图猎鹰服务地址
  admin: #可视化管理系统的配置
    user: eagle #用户名
    password: b09315ea09c6d3b5680094257f1f70e4 #密码：eagle，md5加密后
    #RSA的私钥
    private-key: MIICdwIBADANBgkqhkiG9w0BAQEFAASCAmEwggJdAgEAAoGBAKNHw5pK1Jk0EPflxEMFLXa8UnMCTeZoO2NeAtVuu194mxWdDK6W2sdpV1FMD09n8CKg1qV5vOGqj0w2AacSfSxIcOQuloPN2V4r3STdBuIvp35F88WqVqx8pIZ9WvAIRkwcKDkZ87F3X2S+pf7d1crfbyP3PQ7/iTI8dIUtHANdAgMBAAECgYEAhXkTj5weIEKsoEjF39dqq8YUTAmVLoUEDx15iYlkSA3qEIf6JvoQS7Rz+XQIi+u2JEiATnKukXaAf1cikLWPdgA/Su3HqxPjcWuRw/GEBJcwWMaC06wiB1KBUGrqOK5Se193ZSDFU3yWW+jIoYr9IUKFXAbaEco/kgX2lZVzsA0CQQD3dMhQIjBKtbQWPlsIIiNeIuZvfWtjDWokzZLCGbZZgpd+5AABpV550FqqhzCVJdkG7sSRERlCOG9mEjKYRREXAkEAqOr3qp+nX2wP96TIcwPhurcRoPRLbBZHl5iz3E9Akhoi3V8dHapQejUUy9BZswLU853buwdAxADxrcS6nBjPqwJAS1bJ2ePe0hAqKQ+JBZvnKrTzdYQ42qpt45CXGvNbGjtxRlfCTL39Wpb906dfOjmQrtSpEgWjrA6kk+38a3GztwJBAIdYFW+KEtKbREP5rX6yiohPrPlZJKGLTHvEJ8ELY0JtXKghULP3RhpVM7+GxohvaW91eZzm19b0prDD4321R5cCQB8ZNNC7kpgdXvyEOWu7fau9DmTG8e1EWIOEDALaR9w1VpbUIXKprOVURkaMwE00bBE/2fXJBwlteXP2+8L4vMY=
    #RSA的公钥
    public-key: MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCjR8OaStSZNBD35cRDBS12vFJzAk3maDtjXgLVbrtfeJsVnQyultrHaVdRTA9PZ/AioNalebzhqo9MNgGnEn0sSHDkLpaDzdleK90k3QbiL6d+RfPFqlasfKSGfVrwCEZMHCg5GfOxd19kvqX+3dXK328j9z0O/4kyPHSFLRwDXQIDAQAB
    token-time: 24 #token有效期，单位：小时
  timeout: 30000 #请求超时时间，单位：毫秒
  trace-image: #轨迹缩略图
    scale: 0.9 #缩放比，默认0.9
    background: "#FFFFFF" #背景颜色
    trace-color: "#6699FF" #轨迹颜色
    stroke-width: 3 #画笔宽度
    width: 300 #生成图片的宽度
    height: 300 #生成图片的高度
#  baidu: #百度相关的配置
#    enable: false #是否启用
#    name: 百度地图 #服务商的名称
#    server: #服务端账号的配置
#      id: xxxxx
#      name: xxxxx
#      ak: xxxxx
#      type: xxxxx
#    browser: #浏览器端账号的配置
#      id: xxxxx
#      name: xxxxx
#      ak: xxxxx
#      type: xxxxx
#    trace-servers: #百度地图中的轨迹服务
#      - id: xxxxx
#        name: xxxxx
#        type: xxxxx
#        date: xxxxx
#      - id: xxxxx
#        name: xxxxx
#        type: xxxxx
#        date: xxxxx
  amap: #高德相关的配置
    enable: true #是否启用
    name: 高德地图 #服务商的名称
    server: #服务端账号的配置
      name: EagleMap-Server
      ak: **************
      type: Web服务
    browser: #浏览器端账号的配置
      name: EagleMap-JS
      ak: **************
      sk: **************
      type: Web端
~~~

访问地址：http://192.168.150.101:8484/login

![image-20220720152450671](assets/image-20220720152450671.png)

## 权限管家

> 权限管家是黑马程序员自研开源项目 https://gitee.com/caiqkopen/caiqk-authority
>
> 我们采用Docker的方式进行部署，此服务需要依赖MySQL和RabbitMQ。
>
> 默认账号：admin/123456

~~~shell
docker run -d \
-v /caiqk/caiqk-auth-server:/caiqk/auth/config \
--name caiqk-auth-server \
-p 8764:8764 \
--restart=always \
registry.cn-hangzhou.aliyuncs.com/itheima/caiqk-auth-server:1.0.9
~~~

> 在/caiqk/caiqk-auth-server目录中需要创建application-test.properties文件：

~~~properties
server.port=8764

#mysql配置
caiqk.database.isBlockAttack=false
spring.datasource.druid.username=root
spring.datasource.druid.password=123
spring.datasource.druid.driver-class-name=com.mysql.cj.jdbc.Driver
spring.datasource.druid.url=jdbc:mysql://192.168.150.101:3306/caiqk_auth?serverTimezone=Asia/Shanghai&characterEncoding=utf8&useUnicode=true&useSSL=false&autoReconnect=true&allowMultiQueries=true
spring.datasource.druid.db-type=mysql

#redis
caiqk.redis.ip=192.168.150.101
caiqk.redis.port=6379
caiqk.redis.password=123321
caiqk.redis.database=0
spring.cache.type=GENERIC
spring.redis.host=${caiqk.redis.ip}
spring.redis.password=${caiqk.redis.password}
spring.redis.port=${caiqk.redis.port}
spring.redis.database=${caiqk.redis.database}

#springboot stream Ribbatmq 配置
spring.rabbitmq.host=192.168.150.101
spring.rabbitmq.port=5672
spring.rabbitmq.username=sl
spring.rabbitmq.password=sl321
spring.rabbitmq.virtual-host=/dispatch

#组织信息变更交换机
spring.cloud.stream.bindings.caiqk-auth-input.destination=caiqk-auth
spring.cloud.stream.rabbit.bindings.caiqk-auth-input.consumer.exchangeType=topic

# 用户信息（包括角色）变更交换机
spring.cloud.stream.bindings.caiqk-user-out.destination=caiqk-auth-user
spring.cloud.stream.rabbit.bindings.caiqk-user-out.consumer.exchangeType=topic
~~~

> caiqk_auth数据库脚本：

~~~sql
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
~~~

登录地址：http://192.168.150.101:8764/api/authority/static/index.html

![image-20220720152411015](assets/image-20220720152411015.png)

## nexus

神领物流项目在开发过程中，将微服务中的Feign等jar包deploy到私服中，方便在开发环境和项目发布时使用。

Docker部署脚本：

~~~shell
docker run -d \
-p 8081:8081 \
--name nexus \
--restart=always \
-v nexus-data:/sonatype-work \
sonatype/nexus:2.15.1
~~~

![image-20220721162452676](assets/image-20220721162452676.png)

## gogs

之所以选择使用gogs作为git代码管理工具，是因为它非常的轻量级，占用系统资源消费的小，功能虽然不多，但是可以满足需求的。

Docker部署脚本：

~~~shell
docker run -d \
--name=gogs \
-p 10022:22 \
-p 10880:3000 \
-v gogs-data:/data \
--restart=always \
-e TZ=Asia/Shanghai \
gogs/gogs:0.12
~~~

地址：http://192.168.150.101:10880/

![image-20220721164021924](assets/image-20220721164021924.png)

## Jenkins

使用Jenkins完成自动部署和持续集成。

Docker部署脚本：

~~~shell
docker run -d \
-p 8090:8080 \
-p 50000:50000 \
-v /usr/local/src/jenkins:/var/jenkins_home \
-v  /maven:/maven \
-v /etc/localtime:/etc/localtime \
-v /usr/bin/docker:/usr/bin/docker \
-v /var/run/docker.sock:/var/run/docker.sock \
--name jenkins \
-e TZ=Asia/Shanghai \
jenkins/jenkins:lts-jdk11

#设置权限，否则会出现dokcer打包无权限
chmod a+rw /var/run/docker.sock
~~~

- 地址：http://192.168.150.101:8090/
- jenkins默认用户名：admin，密码：admin
- 学习环境虚拟机中用户名：root，密码：123

![image-20220721164455024](assets/image-20220721164455024.png)