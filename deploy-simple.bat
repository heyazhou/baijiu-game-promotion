@echo off
chcp 65001 >nul
title 白酒游戏促销 - 快速部署

echo.
echo ========================================
echo   白酒游戏促销 - 快速部署工具
echo ========================================
echo.

echo 正在检查依赖...
node --version >nul 2>&1
if errorlevel 1 (
    echo 错误：Node.js 未安装
    echo 请先安装 Node.js: https://nodejs.org/
    pause
    exit /b 1
)

npm --version >nul 2>&1
if errorlevel 1 (
    echo 错误：npm 未安装
    pause
    exit /b 1
)

echo 依赖检查完成！
echo.
echo 请选择部署方式：
echo.
echo 1. 本地测试（推荐）
echo 2. Vercel云部署（免费）
echo 3. Docker部署
echo 4. 查看部署指南
echo 5. 退出
echo.

set /p choice=请输入选项 (1-5): 

if "%choice%"=="1" goto local
if "%choice%"=="2" goto vercel
if "%choice%"=="3" goto docker
if "%choice%"=="4" goto guide
if "%choice%"=="5" goto exit
echo 无效选项
goto end

:local
echo.
echo 正在启动本地服务器...
npm install
npm run serve
goto end

:vercel
echo.
echo 正在部署到Vercel...
npm install -g vercel
vercel --prod
goto end

:docker
echo.
echo 正在使用Docker部署...
docker build -t baijiu-game .
docker run -p 8080:8080 baijiu-game
goto end

:guide
echo.
echo 部署指南：
echo.
echo 1. 本地测试：适合开发和测试
echo 2. Vercel部署：免费云平台，自动HTTPS
echo 3. Docker部署：容器化部署
echo.
echo 详细指南请查看 CLOUD_DEPLOYMENT.md
echo.
pause
goto end

:exit
echo 退出部署工具
goto end

:end
pause 