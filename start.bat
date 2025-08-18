@echo off
chcp 65001 >nul
title 白酒游戏促销 - 远程部署服务器

echo.
echo ========================================
echo   白酒游戏促销 - 远程部署服务器
echo ========================================
echo.

echo 🚀 正在启动服务器...
echo.

REM 检查Node.js是否安装
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误：未检测到Node.js
    echo 请先安装Node.js: https://nodejs.org/
    pause
    exit /b 1
)

REM 检查package.json是否存在
if not exist "package.json" (
    echo ❌ 错误：未找到package.json文件
    echo 请确保在项目根目录下运行此脚本
    pause
    exit /b 1
)

REM 检查node_modules是否存在，如果不存在则安装依赖
if not exist "node_modules" (
    echo 📦 正在安装依赖...
    npm install
    if errorlevel 1 (
        echo ❌ 依赖安装失败
        pause
        exit /b 1
    )
    echo ✅ 依赖安装完成
    echo.
)

REM 启动服务器
echo 🎮 启动游戏服务器...
echo.
node deploy.js

pause 