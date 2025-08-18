# 白酒游戏促销应用 - 部署指南

## 📱 手机访问方法总览

### 方法一：本地服务器访问（开发测试）
### 方法二：在线托管服务（正式部署）
### 方法三：二维码快速访问

---

## 🖥️ 方法一：本地服务器访问

### 步骤1：启动本地服务器

#### 使用Node.js（推荐）
```bash
# 1. 安装Node.js（如果还没有安装）
# 下载地址：https://nodejs.org/

# 2. 进入项目目录
cd 白酒游戏促销

# 3. 启动本地服务器
npx http-server -p 8080

# 或者使用npm脚本
npm start
```

#### 使用Python
```bash
# Python 3
python -m http.server 8080

# Python 2
python -m SimpleHTTPServer 8080
```

#### 使用Live Server（VS Code插件）
1. 在VS Code中安装Live Server插件
2. 右键点击`index.html`
3. 选择"Open with Live Server"

### 步骤2：获取电脑IP地址

#### Windows
```cmd
ipconfig
# 查找"IPv4 地址"，通常是192.168.x.x格式
```

#### Mac/Linux
```bash
ifconfig
# 或
ip addr show
```

### 步骤3：手机访问
1. 确保手机和电脑在同一个WiFi网络下
2. 在手机浏览器中输入：`http://电脑IP:8080`
3. 例如：`http://192.168.1.100:8080`

---

## ☁️ 方法二：在线托管服务

### 选项1：GitHub Pages（免费）

#### 步骤1：创建GitHub仓库
```bash
# 1. 在GitHub上创建新仓库
# 2. 克隆仓库到本地
git clone https://github.com/your-username/baijiu-game-promotion.git
cd baijiu-game-promotion

# 3. 复制项目文件到仓库
# 4. 提交并推送
git add .
git commit -m "Initial commit"
git push origin main
```

#### 步骤2：启用GitHub Pages
1. 进入仓库设置（Settings）
2. 找到Pages选项
3. 选择Source为"Deploy from a branch"
4. 选择main分支
5. 保存设置

#### 步骤3：访问应用
- 访问地址：`https://your-username.github.io/baijiu-game-promotion`

### 选项2：Netlify（免费）

#### 步骤1：注册Netlify
1. 访问 https://netlify.com
2. 使用GitHub账号注册

#### 步骤2：部署项目
1. 点击"New site from Git"
2. 选择GitHub
3. 选择项目仓库
4. 设置部署选项：
   - Build command: 留空
   - Publish directory: `.`
5. 点击"Deploy site"

#### 步骤3：访问应用
- 获得类似 `https://your-project.netlify.app` 的地址

### 选项3：Vercel（免费）

#### 步骤1：注册Vercel
1. 访问 https://vercel.com
2. 使用GitHub账号注册

#### 步骤2：部署项目
1. 点击"New Project"
2. 导入GitHub仓库
3. 设置项目配置
4. 点击"Deploy"

#### 步骤3：访问应用
- 获得类似 `https://your-project.vercel.app` 的地址

---

## 📱 方法三：二维码快速访问

### 使用项目自带的二维码生成器

1. 打开 `qr-generator.html` 文件
2. 输入项目访问地址
3. 点击"生成二维码"
4. 用手机扫描二维码即可访问

### 生成酒瓶二维码

1. 使用 `qr-generator.html` 生成项目访问二维码
2. 将二维码打印并贴在酒瓶上
3. 用户扫描酒瓶二维码即可进入游戏

---

## 🔧 部署配置

### 确保HTTPS支持
```bash
# 本地开发时，如果需要HTTPS
npx http-server -p 8080 --ssl

# 在线托管服务通常自动提供HTTPS
```

### 配置自定义域名（可选）
1. 购买域名
2. 在托管服务中配置自定义域名
3. 更新DNS记录

---

## 📋 部署检查清单

### 本地部署检查
- [ ] Node.js已安装
- [ ] 项目文件完整
- [ ] 本地服务器启动成功
- [ ] 电脑IP地址正确
- [ ] 手机和电脑在同一网络
- [ ] 防火墙允许8080端口

### 在线部署检查
- [ ] 项目文件已上传到Git仓库
- [ ] 托管服务配置正确
- [ ] HTTPS协议可用
- [ ] 域名解析正常
- [ ] 移动端访问正常

### 功能测试检查
- [ ] 页面加载正常
- [ ] 二维码扫描功能正常
- [ ] 游戏功能正常
- [ ] 触摸操作响应正常
- [ ] 摄像头权限正常

---

## 🚨 常见问题解决

### 问题1：手机无法访问本地服务器
**解决方案：**
- 检查防火墙设置
- 确认IP地址正确
- 尝试使用其他端口

### 问题2：摄像头权限被拒绝
**解决方案：**
- 确保使用HTTPS协议
- 检查浏览器权限设置
- 尝试刷新页面

### 问题3：游戏功能异常
**解决方案：**
- 检查浏览器兼容性
- 清除浏览器缓存
- 更新到最新版本

### 问题4：二维码扫描失败
**解决方案：**
- 确保二维码清晰可见
- 检查扫描距离
- 尝试手动输入URL

---

## 📞 技术支持

如果遇到部署问题，可以：

1. 检查浏览器控制台错误信息
2. 查看托管服务的部署日志
3. 确认网络连接正常
4. 尝试使用不同的浏览器

---

## 🎯 最佳实践建议

1. **开发阶段**：使用本地服务器进行测试
2. **演示阶段**：使用GitHub Pages快速部署
3. **正式使用**：使用Netlify或Vercel获得更好的性能
4. **商业使用**：考虑使用付费托管服务获得更好的支持

---

**注意**：确保在部署前测试所有功能，特别是二维码扫描和游戏功能。 