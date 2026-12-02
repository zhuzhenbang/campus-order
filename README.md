# 校园订餐服务平台（Campus Order）

![SpringBoot](https://img.shields.io/badge/SpringBoot-2.7-brightgreen)

![MyBatis](https://img.shields.io/badge/MyBatis-3.x-blue)

![MySQL](https://img.shields.io/badge/MySQL-8.0-orange)

![Redis](https://img.shields.io/badge/Redis-red)

![JDK](https://img.shields.io/badge/JDK-8%2B-blueviolet)

> 面向高校食堂窗口与宿舍配送场景的后端服务，基于 SpringBoot + MyBatis + Redis 的单体架构，覆盖管理端与用户端完整业务流程。
>
> 项目重点在**真实场景下的工程化落地**：业务场景迁移、分层与命名重构、配置脱敏、可复现的启动流程、可在线调试的接口文档。

---

## 一、项目简介

校内食堂窗口在饭点时段订单集中，人工记账易错、配送信息分散。本项目把通用外卖业务模型落到「江财校园订餐 / 宿舍配送」场景：

| 角色 | 场景     | 主要职责             |
| -- | ------ | ---------------- |
| 商家 | 校内食堂窗口 | 菜品与套餐管理、接单、来单提醒  |
| 用户 | 在校学生   | 浏览菜品、购物车、下单、地址管理 |
| 配送 | 宿舍配送   | 订单状态流转、超时订单定时处理  |

---

## 二、技术栈

| 分层   | 技术                              | 用途                  |
| ---- | ------------------------------- | ------------------- |
| 基础框架 | SpringBoot 2.7、Spring MVC       | 单体应用、RESTful 接口     |
| 持久层  | MyBatis、MyBatis-Plus、PageHelper | SQL 映射、CRUD、分页      |
| 数据库  | MySQL 8.0                       | 业务数据持久化             |
| 缓存   | Redis                           | 菜品缓存、登录会话、分布式锁      |
| 鉴权   | JWT                             | 管理端 / 用户端双端令牌校验     |
| 接口文档 | Knife4j（Swagger 增强）             | 在线调试与联调             |
| 其他   | WebSocket、阿里云 OSS、Nginx、Lombok  | 来单提醒、图片存储、静态资源、简化代码 |

---

## 三、功能清单

**管理端**

- 员工登录与 JWT 鉴权
- 分类 / 菜品 / 套餐管理（含图片上传）
- 订单管理与状态流转、超时订单定时任务
- 营业额 / 用户 / 订单 / 销量统计与 Excel 导出
- WebSocket 来单语音提醒

**用户端**

- 微信登录（需自有 appid）
- 菜品 / 套餐浏览、购物车
- 下单支付、地址簿管理、订单状态查询

---

## 四、快速开始

**环境要求**：JDK 8+、Maven 3.6+、MySQL 8.0、Redis

1. 启动 MySQL 与 Redis 服务
2. 创建数据库并导入数据：

```bash
mysql -uroot -p -e "CREATE DATABASE campus_order DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
mysql -uroot -p campus_order < sql/campus_order.sql
```

1. 准备本地配置（**敏感信息不入库**）：

```bash
cp sky-server/src/main/resources/application-dev.yml.example \
   sky-server/src/main/resources/application-dev.yml
# 编辑 application-dev.yml，填入自己的数据库账号密码、Redis、OSS、微信配置
```

1. 运行主类 `com.jufe.campus.CampusApplication`
2. 打开接口文档：<http://localhost:8080/doc.html>

> 仓库只提交 `application-dev.yml.example` 占位模板，真实配置由 `.gitignore` 排除，避免密钥泄露。

---

## 五、接口文档

启动后访问 **<http://localhost:8080/doc.html>**（Knife4j），可直接在线调试全部接口。

- 管理端：先调用登录接口获取 token，在 Knife4j「Authorize」中填入
- 用户端：同理，使用用户端 token

---

## 六、项目结构

```
campus-order/
├── pom.xml                          # 父工程（Maven 多模块）
├── sky-common/                      # 公共模块：常量、异常、统一结果、工具类
├── sky-pojo/                        # 实体模块：Entity / DTO / VO
├── sky-server/                      # 服务模块
│   └── src/main/
│       ├── java/com/jufe/campus/
│       │   ├── config/              # WebMvc / Knife4j / WebSocket 配置
│       │   ├── controller/          # admin / user 接口
│       │   ├── handler/             # 全局异常处理
│       │   ├── interceptor/         # JWT 拦截器
│       │   ├── mapper/              # MyBatis 数据访问
│       │   ├── service/             # 业务逻辑
│       │   ├── task/                # 定时任务
│       │   └── CampusApplication.java
│       └── resources/
│           ├── application.yml
│           ├── application-dev.yml.example   # 脱敏配置模板
│           └── mapper/                        # SQL 映射 XML
├── sql/
│   └── campus_order.sql             # 建库建表 + 校园场景初始数据
└── README.md
```

---

## 七、工程实践与二次改造

本项目不是把课程项目原样跑通，而是按一个可交付的后端工程重新组织。已完成的工作：

| 维度          | 改造前              | 本项目                            |
| ----------- | ---------------- | ------------------------------ |
| 业务场景        | 通用商业外卖           | 江财校园订餐 / 宿舍配送                  |
| Java 包名     | `com.sky`        | `com.jufe.campus`              |
| 数据库         | `sky_take_out`   | `campus_order`                 |
| 启动类         | `SkyApplication` | `CampusApplication`            |
| 接口文档 / 页面标题 | 外卖平台示例           | 校园订餐服务平台                       |
| 初始数据        | 课程示例菜品           | 瓦罐汤、南昌拌粉、白糖糕、藜蒿炒腊肉、食堂套餐等本地化数据  |
| 工程管理        | 单一源码包            | Maven 多模块分层、分模块提交、配置脱敏、可复现启动流程 |

**具体做法**

- **分层与命名**：父工程 + `sky-common` / `sky-pojo` / `sky-server` 三模块；包名、库名、启动类、页面标题统一按校园场景重构，避免"换壳不换里"。
- **配置脱敏**：`application-dev.yml` 由 `.gitignore` 排除，仓库只保留 `.example` 模板；数据库密码、OSS key、微信 appid 均不入库。
- **提交历史可读**：按父工程 → 公共模块 → 实体 → 服务骨架 → 业务代码分多次提交，改动可追溯、便于 review。
- **接口可调试**：集成 Knife4j，启动即可在线联调，不依赖额外接口文档。
- **数据场景化**：建库脚本内置江财食堂菜品与套餐初始数据，让业务模型真正对应校园场景。

---

## 八、项目来源

本项目在系统学习 Java 后端课程后，选取其中的企业级外卖项目作为练习底座，在其基础上独立完成上述场景迁移与工程化改造。

- 黑马程序员《苍穹外卖》Java 项目实战课程（SpringBoot + SSM 企业级项目）
- 黑马程序员 Redis 高阶篇（缓存三兄弟、分布式锁）

---

## 九、说明

- 本项目为学习与实践用途，管理端 / 用户端页面与后端接口均在本地或自建环境运行。
- 微信登录、阿里云 OSS 等功能需要自行申请并配置对应账号，配置方式见第四节。
