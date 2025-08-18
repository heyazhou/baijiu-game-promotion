@echo off
chcp 65001 >nul
title 完整Git设置和推送工具
echo.
echo ========================================
echo   完整Git设置和推送工具
echo ========================================
echo.

REM 检查Git是否安装
git --version >nul 2>&1
if errorlevel 1 (
    echo 错误：Git未安装或未添加到PATH
    echo.
    echo 请先安装Git：
    echo 1. 访问 https://git-scm.com
    echo 2. 下载Windows版本
    echo 3. 安装Git（使用默认设置）
    echo 4. 重启命令提示符
    echo 5. 重新运行此脚本
    echo.
    pause
    exit /b 1
)

echo Git已安装，开始配置...
echo.

REM 配置Git用户信息
echo 正在配置Git用户信息...
git config --global user.name "heyazhou"
git config --global user.email "heyazhou@example.com"
echo.

REM 检查当前状态
echo 检查Git状态：
git status
echo.

REM 检查远程仓库
echo 检查远程仓库：
git remote -v
echo.

REM 如果没有远程仓库，添加它
if errorlevel 1 (
    echo 正在添加远程仓库...
    git remote add origin https://github.com/heyazhou/baijiu-game-promotion.git
) else (
    echo 远程仓库已存在
)

echo.

REM 添加所有文件
echo 正在添加所有文件...
git add .
echo.

REM 提交文件
echo 正在提交文件...
git commit -m "初始提交：白酒游戏促销项目"
echo.

REM 创建main分支
echo 正在创建main分支...
git branch -M main
echo.

REM 推送到GitHub
echo 正在推送到GitHub...
git push -u origin main
echo.

if errorlevel 1 (
    echo.
    echo 推送失败！尝试强制推送...
    git push -u origin main --force
    echo.
    
    if errorlevel 1 (
        echo.
        echo 推送仍然失败！请检查：
        echo 1. GitHub仓库是否存在
        echo 2. 网络连接是否正常
        echo 3. 用户名和仓库名是否正确
        echo.
        echo 请访问：https://github.com/heyazhou/baijiu-game-promotion
        echo 确认仓库已创建
    ) else (
        echo.
        echo ✅ 强制推送成功！
    )
) else (
    echo.
    echo ✅ 推送成功！
)

echo.
echo 您的项目地址：
echo https://github.com/heyazhou/baijiu-game-promotion
echo.
echo 接下来您可以：
echo 1. 启用GitHub Pages（免费部署）
echo 2. 使用Vercel连接GitHub仓库
echo 3. 使用Netlify连接GitHub仓库
echo.
echo 详细说明请查看：GITHUB_UPLOAD.md
echo.
pause 