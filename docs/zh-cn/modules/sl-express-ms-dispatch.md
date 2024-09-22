## sl-express-ms-dispatch使用手册

## 说明

为了将所有工程的公用枚举、拦截器、配置模板、ID生成模板、工具类、公共VO、常量、公共实体等进行统一，所以将这些内容抽取到sl-express-common工程中。

主要功能：

- 公共配置抽取。
- 公共枚举抽取。
- 公共代码抽取。
- 工具类抽取。

## 使用

### 导入依赖

~~~xml
 <properties>
    <maven.compiler.source>11</maven.compiler.source>
    <maven.compiler.target>11</maven.compiler.target>
    <sl-express-common.version>1.1-SNAPSHOT</sl-express-common.version>
 </properties>
~~~
~~~xml
<dependency>
    <groupId>com.sl-express.common</groupId>
    <artifactId>sl-express-common</artifactId>
    <version>${sl-express-common.version}</version>
</dependency>
~~~