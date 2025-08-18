# 📤 GitHub上传指南

## 🎯 目标
将白酒游戏促销项目上传到GitHub，然后可以：
1. 使用GitHub Pages免费部署
2. 通过Vercel/Netlify连接GitHub仓库部署
3. 分享代码给其他人

## 📋 步骤概览

### 第一步：安装Git
1. 访问 [git-scm.com](https://git-scm.com)
2. 下载Windows版本
3. 安装Git（使用默认设置即可）

### 第二步：创建GitHub仓库
1. 访问 [github.com](https://github.com)
2. 登录您的账号
3. 点击右上角"+"号，选择"New repository"
4. 填写仓库信息：
   - Repository name: `baijiu-game-promotion`
   - Description: `白酒游戏促销手机web应用`
   - 选择"Public"（公开）
   - 不要勾选"Add a README file"
5. 点击"Create repository"

### 第三步：上传项目文件
安装Git后，在项目目录中运行以下命令：

```bash
# 初始化Git仓库
git init

# 添加所有文件
git add .

# 提交文件
git commit -m "初始提交：白酒游戏促销项目"

# 添加远程仓库（替换YOUR_USERNAME为您的GitHub用户名）
git remote add origin https://github.com/YOUR_USERNAME/baijiu-game-promotion.git

# 推送到GitHub
git branch -M main
git push -u origin main
```

## 🚀 快速上传脚本

我已经为您创建了自动上传脚本：

### Windows用户
运行 `upload-github.bat`

### Linux/Mac用户
运行 `./upload-github.sh`

## 📱 部署选项

上传到GitHub后，您可以选择：

### 选项1：GitHub Pages（免费）
1. 进入GitHub仓库
2. 点击"Settings"
3. 找到"Pages"
4. Source选择"Deploy from a branch"
5. Branch选择"main"
6. 保存后获得：`https://YOUR_USERNAME.github.io/baijiu-game-promotion`

### 选项2：Vercel（推荐）
1. 访问 [vercel.com](https://vercel.com)
2. 登录GitHub账号
3. 点击"New Project"
4. 选择您的GitHub仓库
5. 自动部署

### 选项3：Netlify
1. 访问 [netlify.com](https://netlify.com)
2. 登录GitHub账号
3. 点击"New site from Git"
4. 选择您的GitHub仓库
5. 自动部署

## 🔧 故障排除

### 如果Git安装失败
- 确保以管理员身份运行安装程序
- 检查网络连接

### 如果GitHub上传失败
- 检查GitHub用户名是否正确
- 确保仓库已创建
- 检查网络连接

### 如果部署失败
- 检查仓库设置
- 查看部署日志
- 确保所有文件都已上传

## 📞 需要帮助？

如果遇到问题：
1. 检查错误信息
2. 查看GitHub文档
3. 确保所有步骤都正确执行

---

**上传成功后，您就可以通过GitHub Pages免费访问您的项目了！🎉** 