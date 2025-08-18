# 🚀 快速上传到GitHub

## 📋 当前状态
- ✅ 项目文件已准备完成
- ❌ Git未安装
- ❌ 需要创建GitHub仓库

## 🎯 上传步骤

### 第一步：安装Git
1. **下载Git**：访问 [git-scm.com](https://git-scm.com)
2. **安装Git**：下载Windows版本，使用默认设置安装
3. **验证安装**：重新打开命令提示符，运行 `git --version`

### 第二步：创建GitHub仓库
1. **访问GitHub**：打开 [github.com](https://github.com)
2. **登录账号**：使用您的GitHub账号登录
3. **创建仓库**：
   - 点击右上角"+"号
   - 选择"New repository"
   - 仓库名：`baijiu-game-promotion`
   - 描述：`白酒游戏促销手机web应用`
   - 选择"Public"（公开）
   - **不要勾选**"Add a README file"
   - 点击"Create repository"

### 第三步：上传项目
安装Git后，运行以下命令：

```bash
# 在项目目录中运行
git init
git add .
git commit -m "初始提交：白酒游戏促销项目"
git remote add origin https://github.com/YOUR_USERNAME/baijiu-game-promotion.git
git branch -M main
git push -u origin main
```

**或者直接运行自动脚本**：
```bash
upload-github.bat
```

## 🌐 部署选项

上传成功后，您可以选择：

### 选项1：GitHub Pages（免费）
1. 进入GitHub仓库
2. 点击"Settings" → "Pages"
3. Source选择"Deploy from a branch"
4. Branch选择"main"
5. 保存后获得：`https://YOUR_USERNAME.github.io/baijiu-game-promotion`

### 选项2：Vercel（推荐）
1. 访问 [vercel.com](https://vercel.com)
2. 登录GitHub账号
3. 点击"New Project"
4. 选择您的GitHub仓库
5. 自动部署

## 📱 手机访问
部署完成后：
1. 访问您的公网地址
2. 使用二维码生成器
3. 生成手机访问二维码
4. 手机扫描开始游戏

## 🔧 常见问题

### Git安装失败
- 以管理员身份运行安装程序
- 检查网络连接

### GitHub上传失败
- 确保仓库已创建
- 检查用户名是否正确
- 检查网络连接

### 部署失败
- 查看GitHub Pages设置
- 检查仓库权限

---

**上传成功后，您就可以免费部署到公网了！🎉** 