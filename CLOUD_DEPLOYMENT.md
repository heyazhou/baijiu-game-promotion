# ☁️ 白酒游戏促销 - 云部署指南

## 📋 概述

本指南将帮助您将白酒游戏促销项目部署到各种云平台，实现公网访问。

## 🚀 部署方案

### 方案一：Vercel 部署（推荐）

**优点：**
- ✅ 完全免费
- ✅ 自动HTTPS
- ✅ 全球CDN
- ✅ 自动部署
- ✅ 简单易用

**步骤：**

1. **准备项目**
   ```bash
   # 确保项目在Git仓库中
   git add .
   git commit -m "准备部署到Vercel"
   git push origin main
   ```

2. **部署到Vercel**
   - 访问 [vercel.com](https://vercel.com)
   - 使用GitHub账号登录
   - 点击"New Project"
   - 导入您的GitHub仓库
   - 选择"白酒游戏促销"项目
   - 点击"Deploy"

3. **配置环境变量**
   - 在Vercel项目设置中添加：
     - `NODE_ENV=production`
     - `PORT=8080`

4. **访问应用**
   - 部署完成后，Vercel会提供类似 `https://your-project.vercel.app` 的域名
   - 使用二维码生成器生成访问链接

### 方案二：Netlify 部署

**优点：**
- ✅ 免费额度大
- ✅ 自动HTTPS
- ✅ 全球CDN
- ✅ 支持自定义域名

**步骤：**

1. **准备项目**
   ```bash
   # 确保项目在Git仓库中
   git add .
   git commit -m "准备部署到Netlify"
   git push origin main
   ```

2. **部署到Netlify**
   - 访问 [netlify.com](https://netlify.com)
   - 使用GitHub账号登录
   - 点击"New site from Git"
   - 选择GitHub，导入项目
   - 配置构建设置：
     - Build command: `npm run build`
     - Publish directory: `.`
   - 点击"Deploy site"

3. **访问应用**
   - 部署完成后，Netlify会提供类似 `https://random-name.netlify.app` 的域名

### 方案三：阿里云/腾讯云服务器部署

**优点：**
- ✅ 完全控制
- ✅ 高性能
- ✅ 可扩展性强
- ✅ 支持自定义域名

**步骤：**

1. **购买云服务器**
   - 阿里云ECS或腾讯云CVM
   - 推荐配置：2核4GB内存
   - 操作系统：Ubuntu 20.04 LTS

2. **连接服务器**
   ```bash
   ssh root@your-server-ip
   ```

3. **安装Node.js**
   ```bash
   # 更新系统
   sudo apt update && sudo apt upgrade -y
   
   # 安装Node.js
   curl -fsSL https://deb.nodesource.com/setup_16.x | sudo -E bash -
   sudo apt-get install -y nodejs
   
   # 验证安装
   node --version
   npm --version
   ```

4. **安装PM2**
   ```bash
   sudo npm install -g pm2
   ```

5. **部署项目**
   ```bash
   # 克隆项目
   git clone https://github.com/your-username/baijiu-game-promotion.git
   cd baijiu-game-promotion
   
   # 安装依赖
   npm install
   
   # 使用PM2启动
   pm2 start deploy.js --name "baijiu-game"
   
   # 设置开机自启
   pm2 startup
   pm2 save
   ```

6. **配置防火墙**
   ```bash
   # 开放8080端口
   sudo ufw allow 8080
   sudo ufw enable
   ```

7. **配置Nginx反向代理（可选）**
   ```bash
   # 安装Nginx
   sudo apt install nginx
   
   # 创建配置文件
   sudo nano /etc/nginx/sites-available/baijiu-game
   ```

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

   ```bash
   # 启用配置
   sudo ln -s /etc/nginx/sites-available/baijiu-game /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl restart nginx
   ```

### 方案四：Docker部署

**优点：**
- ✅ 环境一致
- ✅ 易于扩展
- ✅ 支持多种云平台

**步骤：**

1. **构建Docker镜像**
   ```bash
   docker build -t baijiu-game .
   ```

2. **运行容器**
   ```bash
   # 本地运行
   docker run -p 8080:8080 baijiu-game
   
   # 后台运行
   docker run -d -p 8080:8080 --name baijiu-game baijiu-game
   ```

3. **使用Docker Compose**
   ```bash
   docker-compose up -d
   ```

4. **部署到云平台**
   - **阿里云容器服务**：上传镜像到阿里云容器镜像服务
   - **腾讯云容器服务**：上传镜像到腾讯云容器镜像服务
   - **AWS ECS**：使用AWS容器服务

## 🔧 配置说明

### 环境变量

```bash
# 生产环境配置
NODE_ENV=production
PORT=8080
HOST=0.0.0.0
```

### 域名配置

1. **购买域名**（推荐）
   - 阿里云万网
   - 腾讯云域名
   - 其他域名服务商

2. **解析设置**
   - A记录：指向服务器IP
   - CNAME记录：指向云服务域名

3. **SSL证书**
   - 使用Let's Encrypt免费证书
   - 云平台自动SSL（Vercel/Netlify）

## 📱 手机访问配置

### 二维码生成

部署完成后，使用以下地址生成二维码：

1. **Vercel部署**：
   ```
   https://your-project.vercel.app
   ```

2. **Netlify部署**：
   ```
   https://your-site.netlify.app
   ```

3. **云服务器部署**：
   ```
   http://your-server-ip:8080
   # 或
   https://your-domain.com
   ```

### 测试步骤

1. 访问部署后的地址
2. 使用二维码生成器生成访问链接
3. 用手机扫描二维码
4. 测试游戏功能

## 🔍 监控和维护

### 日志查看

```bash
# PM2日志
pm2 logs baijiu-game

# Docker日志
docker logs baijiu-game

# 系统日志
sudo journalctl -u nginx
```

### 性能监控

```bash
# 查看进程状态
pm2 status

# 查看系统资源
htop

# 查看网络连接
netstat -tulpn
```

### 备份策略

```bash
# 备份项目文件
tar -czf baijiu-game-backup-$(date +%Y%m%d).tar.gz ./

# 备份数据库（如果有）
# 根据实际使用的数据库进行备份
```

## 🛡️ 安全建议

1. **防火墙配置**
   - 只开放必要端口
   - 使用强密码
   - 定期更新系统

2. **HTTPS配置**
   - 强制使用HTTPS
   - 配置安全头部
   - 使用现代加密算法

3. **访问控制**
   - 限制访问频率
   - 配置IP白名单（如需要）
   - 监控异常访问

## 📞 故障排除

### 常见问题

1. **端口被占用**
   ```bash
   # 查看端口占用
   netstat -tulpn | grep :8080
   
   # 杀死进程
   kill -9 <PID>
   ```

2. **内存不足**
   ```bash
   # 查看内存使用
   free -h
   
   # 清理缓存
   sudo sync && echo 3 | sudo tee /proc/sys/vm/drop_caches
   ```

3. **网络连接问题**
   ```bash
   # 测试网络连接
   ping your-domain.com
   
   # 检查DNS解析
   nslookup your-domain.com
   ```

### 联系支持

- **Vercel**：通过Vercel控制台提交工单
- **Netlify**：通过Netlify控制台提交工单
- **云服务器**：联系云服务商技术支持

## 📝 更新日志

- **v1.0.0**: 初始云部署指南
- **v1.1.0**: 添加Docker部署方案
- **v1.2.0**: 完善安全配置
- **v1.3.0**: 添加监控和维护指南

---

**祝您部署成功！☁️📱🎮** 