# sl-express-parent使用手册

## 1.说明

为了将所有工程的公用依赖包进行版本统一，所以将依赖版本定义到sl-express-parent工程中，其他工程都继承parent工程。


- 版本定义

## 2.使用

### pom文件增加如下配置

~~~xml
<parent>
        <groupId>com.sl-express</groupId>
        <artifactId>sl-express-parent</artifactId>
        <version>1.3</version>
</parent>
~~~

## 3.依赖版本统一管理

```xml
<properties>
    <maven.compiler.source>11</maven.compiler.source>
    <maven.compiler.target>11</maven.compiler.target>
    <spring-boot.version>2.6.6</spring-boot.version>
    <spring-cloud.version>2021.0.1</spring-cloud.version>
    <spring-cloud-alibaba.version>2021.0.1.0</spring-cloud-alibaba.version>
    <lombok.version>1.18.22</lombok.version>
    <hutool.version>5.8.0.M3</hutool.version>
    <mybatis.mybatis-plus>3.5.2</mybatis.mybatis-plus>
    <mysql.version>8.0.28</mysql.version>
    <jjwt.version>0.9.1</jjwt.version>
    <nacos-config.version>0.2.10</nacos-config.version>
    <redisson.version>3.17.1</redisson.version>
    <caiqk-auth.version>1.0.8</caiqk-auth.version>
    <aspectj.version>1.9.7</aspectj.version>
    <eaglemap.version>1.0</eaglemap.version>
    <hikaricp.version>4.0.3</hikaricp.version>
    <caffeine.version>3.1.1</caffeine.version>
    <aliyun.sdk.oss>3.10.2</aliyun.sdk.oss>
    <okhttp.version>3.13.1</okhttp.version>
    <xxl-job.version>2.3.0</xxl-job.version>
    <seata.version>1.5.2</seata.version>
</properties>
```