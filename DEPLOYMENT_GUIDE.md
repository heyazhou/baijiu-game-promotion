# 🚀 白酒游戏促销 - 远程部署指南

## 📋 概述

本项目支持多种部署方式，可以在局域网或公网上部署，让手机用户通过扫描二维码访问游戏。

## 🛠️ 部署方式

### 方式一：使用自定义部署脚本（推荐）

```bash
# 启动远程服务器
npm run deploy

# 或者直接运行
node deploy.js
```

**特点：**
- ✅ 自动检测本机IP地址
- ✅ 支持局域网访问
- ✅ 内置安全检查
- ✅ 优雅的错误处理
- ✅ 自动依赖安装

### 方式二：使用http-server

```bash
# 安装依赖
npm install

# 启动服务器（监听所有网络接口）
npx http-server -p 8080 -a 0.0.0.0 -o
```

### 方式三：使用live-server（开发模式）

```bash
# 启动开发服务器
npm run dev
```

## 🌐 访问地址

启动服务器后，您将看到以下访问地址：

```
📱 本地访问: http://localhost:8080
🌐 局域网访问: http://192.168.x.x:8080
📋 二维码生成器: http://192.168.x.x:8080/qr-generator.html
```

## 📱 手机访问步骤

1. **确保手机和电脑在同一局域网内**
2. **使用二维码生成器创建访问链接**
3. **用手机扫描生成的二维码**
4. **开始游戏体验**

## 🔧 配置选项

### 修改端口

编辑 `package.json` 中的配置：

```json
{
  "config": {
    "port": 8080,
    "host": "0.0.0.0"
  }
}
```

### 修改部署脚本配置

编辑 `deploy.js` 中的配置：

```javascript
const config = {
    port: 8080,
    host: '0.0.0.0', // 监听所有网络接口
    publicDir: './',
    indexFile: 'index.html'
};
```

## 🛡️ 安全注意事项

### 防火墙设置

**Windows:**
1. 打开"Windows Defender 防火墙"
2. 点击"允许应用或功能通过Windows Defender防火墙"
3. 添加Node.js或您的应用程序
4. 确保在"专用"和"公用"网络都勾选

**macOS:**
1. 系统偏好设置 → 安全性与隐私 → 防火墙
2. 点击"防火墙选项"
3. 添加Node.js应用程序

**Linux:**
```bash
# Ubuntu/Debian
sudo ufw allow 8080

# CentOS/RHEL
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload
```

### 网络安全

- ⚠️ 仅在可信任的局域网内使用
- ⚠️ 不要在生产环境中直接暴露到公网
- ⚠️ 考虑使用HTTPS加密传输
- ⚠️ 定期更新依赖包

## 🚀 生产环境部署

### 使用PM2（推荐）

```bash
# 安装PM2
npm install -g pm2

# 启动应用
pm2 start deploy.js --name "baijiu-game"

# 设置开机自启
pm2 startup
pm2 save

# 查看状态
pm2 status

# 查看日志
pm2 logs baijiu-game
```

### 使用Docker

创建 `Dockerfile`：

```dockerfile
FROM node:16-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 8080

CMD ["node", "deploy.js"]
```

构建和运行：

```bash
# 构建镜像
docker build -t baijiu-game .

# 运行容器
docker run -p 8080:8080 baijiu-game
```

### 使用Nginx反向代理

```nginx
server {
    listen 80;
    server_name your-domain.com;

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

## 🔍 故障排除

### 常见问题

**1. 手机无法访问**
- 检查防火墙设置
- 确认手机和电脑在同一网络
- 尝试使用IP地址而不是localhost

**2. 端口被占用**
```bash
# 查看端口占用
netstat -ano | findstr :8080

# 杀死进程
taskkill /PID <进程ID> /F
```

**3. 依赖安装失败**
```bash
# 清除缓存
npm cache clean --force

# 删除node_modules重新安装
rm -rf node_modules package-lock.json
npm install
```

**4. 服务器启动失败**
- 检查Node.js版本（需要14.0.0+）
- 确认在项目根目录运行
- 查看错误日志

### 日志查看

```bash
# 查看实时日志
npm run deploy

# 如果使用PM2
pm2 logs baijiu-game
```

## 📞 技术支持

如果遇到问题，请：

1. 查看控制台错误信息
2. 检查网络连接
3. 确认防火墙设置
4. 查看本文档的故障排除部分

## 📝 更新日志

- **v1.0.0**: 初始版本，支持基本游戏功能
- **v1.1.0**: 添加二维码生成器
- **v1.2.0**: 添加远程部署支持
- **v1.3.0**: 优化部署脚本，添加安全检查

---

**祝您使用愉快！🎮📱** 