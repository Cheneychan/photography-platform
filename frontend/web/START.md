# 快速启动指南

## 前提条件
- Node.js 16+ 已安装
- npm 或 yarn 已安装

## 启动步骤

### 1. 进入前端项目目录
```bash
cd F:\shahe\claudeProject\photography-platform\frontend\web
```

### 2. 安装依赖
```bash
npm install
```

如果安装速度慢，可以使用国内镜像：
```bash
npm install --registry=https://registry.npmmirror.com
```

### 3. 启动开发服务器
```bash
npm run dev
```

### 4. 访问应用
打开浏览器访问: http://localhost:3000

## 常见问题

### 问题1: 端口被占用
如果 3000 端口被占用，可以修改 `vite.config.ts` 中的端口号：
```typescript
server: {
  port: 3001,  // 改成其他端口
  ...
}
```

### 问题2: 依赖安装失败
尝试清除缓存后重新安装：
```bash
npm cache clean --force
npm install
```

### 问题3: TypeScript 错误
确保已安装所有依赖，特别是 TypeScript 相关的包。

## 项目结构
```
frontend/web/
├── src/
│   ├── views/          # 页面组件
│   ├── components/     # 公共组件
│   ├── router/         # 路由配置
│   ├── utils/          # 工具函数
│   ├── api/            # API 接口
│   ├── stores/         # 状态管理
│   ├── App.vue         # 根组件
│   └── main.ts         # 入口文件
├── index.html          # HTML 模板
├── vite.config.ts      # Vite 配置
├── tsconfig.json       # TypeScript 配置
└── package.json        # 项目配置
```

## 下一步
- 后端服务启动后，前端可以调用 API
- 可以开始开发其他页面功能
- 查看 README.md 了解更多信息
