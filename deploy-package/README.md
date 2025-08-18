# 白酒游戏促销 - 云部署包

## 快速部署说明

### 方法一：Vercel部署（推荐）

1. 访问 [vercel.com](https://vercel.com)
2. 使用GitHub账号登录
3. 点击"New Project"
4. 选择"Upload"或"Import Git Repository"
5. 上传此文件夹中的所有文件
6. 点击"Deploy"

### 方法二：Netlify部署

1. 访问 [netlify.com](https://netlify.com)
2. 使用GitHub账号登录
3. 点击"New site from Git"或"Deploy manually"
4. 上传此文件夹中的所有文件
5. 点击"Deploy site"

### 方法三：GitHub Pages

1. 在GitHub上创建新仓库
2. 上传此文件夹中的所有文件
3. 在仓库设置中启用GitHub Pages
4. 选择main分支作为源

## 部署后的访问

部署完成后，您将获得一个公网地址，例如：
- Vercel: `https://your-project.vercel.app`
- Netlify: `https://your-site.netlify.app`

## 手机访问步骤

1. 访问您的公网地址
2. 使用二维码生成器生成访问链接
3. 用手机扫描二维码开始游戏

## 文件说明

- `index.html` - 主页面
- `styles.css` - 样式文件
- `script.js` - 游戏逻辑
- `qr-generator-simple.html` - 二维码生成器（推荐）
- `qr-generator.html` - 主二维码生成器
- `qr-generator-offline.html` - 离线二维码生成器
- `test.html` - 测试页面

## 注意事项

- 确保所有文件都上传到云平台
- 如果使用Vercel，它会自动处理Node.js项目
- 如果使用Netlify，可能需要配置构建设置 