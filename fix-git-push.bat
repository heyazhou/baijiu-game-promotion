@echo off
chcp 65001 >nul
title Git推送修复工具
echo.
echo ========================================
echo   Git推送修复工具
echo ========================================
echo.

REM 检查Git是否安装
git --version >nul 2>&1
if errorlevel 1 (
    echo 错误：Git未安装或未添加到PATH
    echo.
    echo 请确保Git已正确安装：
    echo 1. 重新安装Git
    echo 2. 重启命令提示符
    echo 3. 或者使用完整路径运行Git
    echo.
    pause
    exit /b 1
)

echo Git已安装，正在修复推送问题...
echo.

REM 检查当前分支
echo 当前分支信息：
git branch -a
echo.

REM 创建并切换到main分支
echo 正在创建main分支...
git checkout -b main
echo.

REM 添加所有文件
echo 正在添加文件...
git add .
echo.

REM 提交文件
echo 正在提交文件...
git commit -m "初始提交：白酒游戏促销项目"
echo.

REM 推送到远程仓库
echo 正在推送到GitHub...
git push -u origin main
echo.

if errorlevel 1 (
    echo.
    echo 推送失败！尝试其他方法...
    echo.
    echo 方法1：强制推送（如果仓库为空）
    git push -u origin main --force
    echo.
    echo 方法2：使用master分支
    git checkout -b master
    git push -u origin master
) else (
    echo.
    echo ✅ 推送成功！
    echo.
    echo 您的项目地址：
    echo https://github.com/heyazhou/baijiu-game-promotion
    echo.
    echo 接下来您可以：
    echo 1. 启用GitHub Pages（免费部署）
    echo 2. 使用Vercel连接GitHub仓库
    echo 3. 使用Netlify连接GitHub仓库
)

echo.
pause 