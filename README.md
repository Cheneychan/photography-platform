# 摄影公司预约平台

基于 Vue3 + Spring Boot 3.0 的全栈摄影服务预约平台

## 技术栈

### 前端
- Vue 3 + TypeScript
- Vite
- Element Plus
- Pinia (状态管理)
- Vue Router
- Axios

### 后端
- Spring Boot 3.0 + Java 17
- MyBatis Plus
- MySQL 8.0
- Redis
- RabbitMQ
- Redisson (分布式锁)
- JWT Token
- Spring Security

## 项目结构

```
photography-platform/
├── frontend/
│   ├── web/                    # 客户端前端
│   └── admin/                  # 管理后台前端
├── backend/
│   └── photography-service/    # Spring Boot 后端
└── docker/
    ├── docker-compose.yml      # Docker 编排文件
    └── init.sql                # 数据库初始化脚本
```

## 快速开始

### 1. 启动基础服务 (MySQL + Redis + RabbitMQ)

```bash
cd docker
docker-compose up -d
```

服务端口:
- MySQL: 3306 (用户名: root, 密码: root123456)
- Redis: 6379 (密码: redis123456)
- RabbitMQ: 5672 (AMQP), 15672 (管理界面)
  - 管理界面: http://localhost:15672
  - 用户名: admin, 密码: admin123456

### 2. 启动后端服务

```bash
cd backend/photography-service

# 使用 Maven 构建并运行
mvn clean install
mvn spring-boot:run

# 或使用 IDE (IntelliJ IDEA / Eclipse) 直接运行
```

后端服务将在 http://localhost:8080/api 启动

### 3. 启动客户端前端

```bash
cd frontend/web

# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

客户端将在 http://localhost:3000 启动

### 4. 启动管理后台

```bash
cd frontend/admin

# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

管理后台将在 http://localhost:3001 启动

## 核心功能

### 客户端 (P0 功能)
- ✅ 首页展示 (轮播图、服务分类、推荐摄影师)
- ✅ 作品展示 (按分类浏览、作品详情)
- ✅ 服务预约 (套餐选择、摄影师选择、日期时间选择)
- ✅ 订单管理 (订单列表、订单详情、取消/改期)
- ✅ 用户中心 (个人信息、我的收藏、优惠券)
- ✅ 用户认证 (手机验证码登录、微信登录)

### 管理后台 (P0 功能)
- ✅ 订单管理 (查看、更新状态、处理退款)
- ✅ 作品管理 (上传、编辑、删除)
- ✅ 服务套餐管理 (创建、编辑、删除)
- ✅ 摄影师管理 (信息管理、档期设置)

## 数据库说明

数据库会在首次启动 Docker 时自动初始化，包含以下表:
- user (用户表)
- photographer (摄影师表)
- service_category (服务分类表)
- service_package (服务套餐表)
- portfolio_work (作品集表)
- order (订单表)
- photographer_schedule (摄影师档期表)
- payment (支付记录表)
- user_favorite (用户收藏表)
- coupon (优惠券表)
- user_coupon (用户优惠券表)
- admin_user (管理员表)

### 初始数据
- 5个服务分类 (婚纱摄影、儿童摄影、个人写真、商业摄影、证件照)
- 3个摄影师
- 5个服务套餐
- 1个管理员账户 (用户名: admin, 密码: admin123)

## API 文档

### 认证模块
- POST /api/auth/login - 手机号登录
- POST /api/auth/sms/send - 发送验证码
- POST /api/auth/wechat/login - 微信登录

### 作品展示模块
- GET /api/portfolio/works - 作品列表
- GET /api/portfolio/works/{id} - 作品详情
- GET /api/portfolio/categories - 分类列表

### 服务预约模块
- GET /api/services/packages - 套餐列表
- GET /api/photographers - 摄影师列表
- GET /api/photographers/{id}/availability - 查询档期
- POST /api/bookings - 创建预约

### 订单模块
- GET /api/orders - 订单列表
- GET /api/orders/{id} - 订单详情
- POST /api/orders/{id}/cancel - 取消订单

### 管理后台模块
- POST /api/admin/login - 管理员登录
- GET /api/admin/orders - 订单管理
- POST /api/admin/portfolio/works - 上传作品
- POST /api/admin/packages - 创建套餐

## 开发说明

### 后端开发
1. 实体类位于 `backend/src/main/java/com/photography/entity/`
2. Mapper 接口位于 `backend/src/main/java/com/photography/mapper/`
3. 服务层位于 `backend/src/main/java/com/photography/service/`
4. 控制器位于 `backend/src/main/java/com/photography/controller/`

### 前端开发
1. 页面组件位于 `frontend/web/src/views/`
2. 公共组件位于 `frontend/web/src/components/`
3. API 封装位于 `frontend/web/src/api/`
4. 状态管理位于 `frontend/web/src/stores/`

## 配置说明

### 后端配置
主要配置文件: `backend/photography-service/src/main/resources/application.yml`

需要配置的内容:
- 数据库连接信息
- Redis 连接信息
- RabbitMQ 连接信息
- JWT 密钥
- 支付宝配置 (沙箱环境)
- 微信支付配置
- 阿里云 OSS 配置
- 短信服务配置

### 前端配置
- 客户端代理配置: `frontend/web/vite.config.ts`
- 管理后台代理配置: `frontend/admin/vite.config.ts`

## 部署说明

### 生产环境部署
1. 修改 `application.yml` 中的配置为生产环境配置
2. 构建后端: `mvn clean package`
3. 构建前端: `npm run build`
4. 使用 Docker 或直接部署到服务器

## 注意事项

1. 首次运行需要确保 Docker 服务已启动
2. 支付功能需要配置真实的支付宝和微信支付账号
3. 图片上传需要配置阿里云 OSS 或使用本地存储
4. 短信验证码需要配置阿里云短信服务
5. 生产环境请修改所有默认密码和密钥

## License

MIT
