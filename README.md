# 🍶 白酒游戏促销 - 手机Web应用

一个专为白酒促销设计的手机Web应用，包含互动游戏和二维码扫描功能。

## ✨ 功能特色

- 🎮 **互动游戏**：手机屏速滑、自动投骰子等趣味游戏
- 📱 **移动优化**：专为手机屏幕设计的响应式界面
- 📋 **二维码扫描**：支持扫描二维码快速访问
- 🌐 **远程部署**：支持局域网和公网部署
- ☁️ **云部署**：支持多种云平台一键部署

## 🚀 快速开始

### 本地运行

```bash
# 克隆项目
git clone https://github.com/your-username/baijiu-game-promotion.git
cd baijiu-game-promotion

# 安装依赖
npm install

# 启动本地服务器
npm start
```

### 云部署（推荐）

#### 方式一：使用部署脚本（最简单）

**Windows用户：**
```bash
deploy-cloud.bat
```

**Linux/macOS用户：**
```bash
chmod +x deploy-cloud.sh
./deploy-cloud.sh
```

#### 方式二：Vercel部署（免费）

```bash
# 安装Vercel CLI
npm install -g vercel

# 部署到Vercel
vercel --prod
```

#### 方式三：Docker部署

```bash
# 构建镜像
docker build -t baijiu-game .

# 运行容器
docker run -p 8080:8080 baijiu-game
```

## 📱 手机访问

1. **局域网访问**：
   - 确保手机和电脑在同一WiFi网络
   - 访问：`http://192.168.x.x:8080`

2. **公网访问**：
   - 部署到云平台后获得公网地址
   - 使用二维码生成器生成访问链接

3. **二维码生成**：
   - 访问：`/qr-generator-simple.html`（推荐）
   - 输入项目地址，生成可扫描的二维码

## 🛠️ 部署方案

### 云平台部署

| 平台 | 优点 | 适用场景 |
|------|------|----------|
| **Vercel** | 免费、自动HTTPS、全球CDN | 个人项目、演示 |
| **Netlify** | 免费额度大、支持自定义域名 | 企业项目 |
| **阿里云/腾讯云** | 完全控制、高性能 | 生产环境 |

### 本地部署

| 方式 | 优点 | 适用场景 |
|------|------|----------|
| **http-server** | 简单快速 | 开发测试 |
| **PM2** | 进程管理、自动重启 | 生产环境 |
| **Docker** | 环境一致、易于扩展 | 容器化部署 |

## 📁 项目结构

```
baijiu-game-promotion/
├── index.html              # 主页面
├── styles.css              # 样式文件
├── script.js               # 游戏逻辑
├── deploy.js               # 自定义服务器
├── qr-generator.html       # 二维码生成器
├── qr-generator-simple.html # 简单二维码生成器
├── qr-generator-offline.html # 离线二维码生成器
├── test.html               # 测试页面
├── package.json            # 项目配置
├── vercel.json             # Vercel配置
├── netlify.toml            # Netlify配置
├── Dockerfile              # Docker配置
├── docker-compose.yml      # Docker Compose配置
├── deploy-cloud.sh         # Linux/macOS部署脚本
├── deploy-cloud.bat        # Windows部署脚本
├── CLOUD_DEPLOYMENT.md     # 云部署指南
└── DEPLOYMENT_GUIDE.md     # 部署指南
```

## 🔧 配置选项

### 环境变量

```bash
# 生产环境配置
NODE_ENV=production
PORT=8080
HOST=0.0.0.0
```

### 端口配置

编辑 `package.json` 中的配置：

```json
{
  "config": {
    "port": 8080,
    "host": "0.0.0.0"
  }
}
```

## 📋 二维码生成器

项目提供多种二维码生成器：

1. **简单生成器** (`/qr-generator-simple.html`) - **推荐**
   - 使用Google Charts API
   - 稳定可靠，手机可扫描

2. **主生成器** (`/qr-generator.html`)
   - 多API备用
   - 自动重试机制

3. **离线生成器** (`/qr-generator-offline.html`)
   - 完全离线
   - 不依赖网络

## 🌐 访问地址

启动服务器后，您将看到以下访问地址：

```
📱 本地访问: http://localhost:8080
🌐 局域网访问: http://192.168.x.x:8080
📋 二维码生成器: http://192.168.x.x:8080/qr-generator-simple.html
🧪 测试页面: http://192.168.x.x:8080/test.html
```

## 🔍 故障排除

### 常见问题

1. **手机无法访问**
   - 检查防火墙设置
   - 确认手机和电脑在同一网络
   - 尝试使用IP地址而不是localhost

2. **二维码无法扫描**
   - 使用简单生成器 `/qr-generator-simple.html`
   - 确保网络连接正常
   - 检查生成的URL是否正确

3. **端口被占用**
   ```bash
   # 查看端口占用
   netstat -ano | findstr :8080
   
   # 杀死进程
   taskkill /PID <进程ID> /F
   ```

## 📞 技术支持

如果遇到问题，请：

1. 查看控制台错误信息
2. 检查网络连接
3. 确认防火墙设置
4. 查看部署指南文档

## 📝 更新日志

- **v1.0.0**: 初始版本，支持基本游戏功能
- **v1.1.0**: 添加二维码生成器
- **v1.2.0**: 添加远程部署支持
- **v1.3.0**: 优化部署脚本，添加安全检查
- **v1.4.0**: 添加云部署支持，支持多种云平台

## 📄 许可证

MIT License

---

**祝您使用愉快！🎮📱🍶** 