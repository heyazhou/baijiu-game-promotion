@echo off
chcp 65001 >nul
title 白酒游戏促销 - 云部署工具

echo.
echo ========================================
echo   白酒游戏促销 - 云部署工具
echo ========================================
echo.

:menu
echo 请选择部署方式：
echo 1) 本地测试
echo 2) Docker部署
echo 3) PM2部署（生产环境）
echo 4) Vercel部署（免费云平台）
echo 5) 查看部署指南
echo 6) 退出
echo.

set /p choice=请输入选项 (1-6): 

if "%choice%"=="1" goto local_test
if "%choice%"=="2" goto docker_deploy
if "%choice%"=="3" goto pm2_deploy
if "%choice%"=="4" goto vercel_deploy
if "%choice%"=="5" goto show_guide
if "%choice%"=="6" goto exit
echo 无效选项，请重新选择
goto menu

:check_dependencies
echo [INFO] 检查系统依赖...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js 未安装，请先安装 Node.js
    pause
    exit /b 1
)

npm --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] npm 未安装，请先安装 npm
    pause
    exit /b 1
)

echo [INFO] 依赖检查完成
echo [INFO] 安装项目依赖...
npm install
echo [INFO] 依赖安装完成
goto :eof

:local_test
call :check_dependencies
echo [INFO] 启动本地测试服务器...
start /b npm run serve
timeout /t 3 /nobreak >nul

curl -s http://localhost:8080 >nul 2>&1
if errorlevel 1 (
    echo [ERROR] 本地测试失败
    pause
    goto menu
) else (
    echo [INFO] 本地测试成功！访问地址: http://localhost:8080
)

echo 按任意键停止本地服务器...
pause >nul
taskkill /f /im node.exe >nul 2>&1
goto menu

:docker_deploy
echo [INFO] 开始Docker部署...

docker --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker 未安装，请先安装 Docker
    pause
    goto menu
)

echo [INFO] 构建Docker镜像...
docker build -t baijiu-game .

echo [INFO] 启动Docker容器...
docker run -d -p 8080:8080 --name baijiu-game baijiu-game

echo [INFO] Docker部署完成！访问地址: http://localhost:8080
echo [INFO] 停止容器: docker stop baijiu-game
echo [INFO] 查看日志: docker logs baijiu-game
pause
goto menu

:pm2_deploy
echo [INFO] 开始PM2部署...

pm2 --version >nul 2>&1
if errorlevel 1 (
    echo [INFO] 安装PM2...
    npm install -g pm2
)

call :check_dependencies

echo [INFO] 启动应用...
pm2 start deploy.js --name "baijiu-game"

echo [INFO] 设置开机自启...
pm2 startup
pm2 save

echo [INFO] PM2部署完成！
echo [INFO] 查看状态: pm2 status
echo [INFO] 查看日志: pm2 logs baijiu-game
echo [INFO] 重启应用: pm2 restart baijiu-game
pause
goto menu

:vercel_deploy
echo [INFO] 开始Vercel部署...

vercel --version >nul 2>&1
if errorlevel 1 (
    echo [INFO] 安装Vercel CLI...
    npm install -g vercel
)

call :check_dependencies

echo [INFO] 部署到Vercel...
vercel --prod

echo [INFO] Vercel部署完成！
echo [INFO] 请查看上面的部署URL
pause
goto menu

:show_guide
echo.
echo ========================================
echo   白酒游戏促销 - 云部署工具
echo ========================================
echo.
echo 部署指南：
echo.
echo 云平台部署（推荐）：
echo    - Vercel: 免费，自动HTTPS，全球CDN
echo    - Netlify: 免费额度大，支持自定义域名
echo    - 阿里云/腾讯云: 完全控制，高性能
echo.
echo Docker部署：
echo    - 环境一致，易于扩展
echo    - 支持多种云平台
echo.
echo PM2部署：
echo    - 生产环境推荐
echo    - 进程管理，自动重启
echo.
echo 手机访问：
echo    - 部署完成后使用二维码生成器
echo    - 生成访问链接供手机扫描
echo.
echo 详细指南请查看: CLOUD_DEPLOYMENT.md
echo.
pause
goto menu

:exit
echo [INFO] 退出部署工具
exit /b 0 