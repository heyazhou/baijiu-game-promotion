@echo off
chcp 65001 >nul
title Vercel云部署工具
echo.
echo ========================================
echo   Vercel云部署工具
echo ========================================
echo.
echo 正在准备部署...
echo.

REM 检查Vercel CLI
vercel --version >nul 2>&1
if errorlevel 1 (
    echo 正在安装Vercel CLI...
    npm install -g vercel
)

echo.
echo 开始部署到Vercel...
echo.
echo 请按照提示操作：
echo 1. 如果询问是否设置项目，选择 Yes
echo 2. 选择您的账号范围
echo 3. 如果询问是否链接到现有项目，选择 No
echo 4. 项目名称建议使用: baijiu-game-promotion
echo 5. 框架选择: Other
echo 6. 输出目录: . (当前目录)
echo.

vercel --prod

echo.
echo 部署完成！
echo.
echo 如果部署成功，您将获得一个公网地址
echo 请记录该地址，然后：
echo 1. 访问该地址
echo 2. 使用二维码生成器
echo 3. 生成手机访问二维码
echo.
pause 