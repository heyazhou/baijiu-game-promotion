@echo off
chcp 65001 >nul
title GitHub上传工具
echo.
echo ========================================
echo   GitHub上传工具
echo ========================================
echo.

REM 检查Git是否安装
git --version >nul 2>&1
if errorlevel 1 (
    echo 错误：Git未安装
    echo.
    echo 请先安装Git：
    echo 1. 访问 https://git-scm.com
    echo 2. 下载Windows版本
    echo 3. 安装Git（使用默认设置）
    echo 4. 重新运行此脚本
    echo.
    pause
    exit /b 1
)

echo Git已安装，版本：
git --version
echo.

REM 检查是否已初始化Git仓库
if exist .git (
    echo Git仓库已存在
) else (
    echo 正在初始化Git仓库...
    git init
)

echo.
echo 请输入您的GitHub用户名：
set /p github_username=GitHub用户名: 

echo.
echo 正在添加文件到Git...
git add .

echo.
echo 正在提交文件...
git commit -m "初始提交：白酒游戏促销项目"

echo.
echo 正在添加远程仓库...
git remote remove origin 2>nul
git remote add origin https://github.com/%github_username%/baijiu-game-promotion.git

echo.
echo 正在推送到GitHub...
git branch -M main
git push -u origin main

if errorlevel 1 (
    echo.
    echo 推送失败！可能的原因：
    echo 1. GitHub仓库不存在，请先创建仓库
    echo 2. 用户名输入错误
    echo 3. 网络连接问题
    echo.
    echo 请按照以下步骤创建GitHub仓库：
    echo 1. 访问 https://github.com
    echo 2. 登录您的账号
    echo 3. 点击右上角"+"号，选择"New repository"
    echo 4. 仓库名：baijiu-game-promotion
    echo 5. 选择Public
    echo 6. 不要勾选"Add a README file"
    echo 7. 点击"Create repository"
    echo 8. 重新运行此脚本
) else (
    echo.
    echo ✅ 上传成功！
    echo.
    echo 您的项目地址：
    echo https://github.com/%github_username%/baijiu-game-promotion
    echo.
    echo 接下来您可以：
    echo 1. 启用GitHub Pages（免费部署）
    echo 2. 使用Vercel连接GitHub仓库
    echo 3. 使用Netlify连接GitHub仓库
    echo.
    echo 详细说明请查看：GITHUB_UPLOAD.md
)

echo.
pause 