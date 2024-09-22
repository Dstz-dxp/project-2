# sl-express-ms-web-manager使用手册

## 1、说明

manager服务作为后台web服务，提供管理后台用户登录，菜单，基础数据配置，营业部数据查询（对接权限系统），运费配置，调度查询与配置，订单查询，转运查询，线路查询等。
主要功能：

- 提供基础数据配置功能。
- 提供订单、运单、运输任务查询、手动调整功能。
- 提供线路查询配置功能。
- 提供营业部数据查询、服务范围配置、取派件任务手动分配功能。

## 2、技术方案
### 2.1 司机列表数据请求流程
![后台整体流程](../assets/后台整体流程.png)

## 3、依赖服务版本
    <properties>
        <maven.compiler.source>11</maven.compiler.source>
        <maven.compiler.target>11</maven.compiler.target>
        <sl-express-common.version>1.1-SNAPSHOT</sl-express-common.version>
        <sl-express-ms-base-domain.version>1.0-SNAPSHOT</sl-express-ms-base-domain.version>
        <sl-express-ms-base-api.version>1.0-SNAPSHOT</sl-express-ms-base-api.version>
        <sl-express-ms-work-api.version>1.0-SNAPSHOT</sl-express-ms-work-api.version>
        <sl-express-ms-oms-api.version>1.0-SNAPSHOT</sl-express-ms-oms-api.version>
        <sl-express-ms-transport-api.version>1.0-SNAPSHOT</sl-express-ms-transport-api.version>
        <sl-express-ms-service-scope-api.version>1.0-SNAPSHOT</sl-express-ms-service-scope-api.version>
        <sl-express-ms-carriage-api.version>1.0-SNAPSHOT</sl-express-ms-carriage-api.version>
    </properties>
## 4、使用
### 4.1 权限系统增加用户
![权限系统增加用户](../assets/权限系统增加用户.png)
### 4.2 后台登录 操作
![后台登录](../assets/后台登录.png)



