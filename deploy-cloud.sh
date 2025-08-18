#!/bin/bash

# 白酒游戏促销 - 云部署脚本
# 支持多种云平台快速部署

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_message() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}================================${NC}"
    echo -e "${BLUE}  白酒游戏促销 - 云部署工具${NC}"
    echo -e "${BLUE}================================${NC}"
}

# 检查依赖
check_dependencies() {
    print_message "检查系统依赖..."
    
    # 检查Node.js
    if ! command -v node &> /dev/null; then
        print_error "Node.js 未安装，请先安装 Node.js"
        exit 1
    fi
    
    # 检查npm
    if ! command -v npm &> /dev/null; then
        print_error "npm 未安装，请先安装 npm"
        exit 1
    fi
    
    print_message "依赖检查完成"
}

# 安装项目依赖
install_dependencies() {
    print_message "安装项目依赖..."
    npm install
    print_message "依赖安装完成"
}

# 本地测试
test_local() {
    print_message "启动本地测试服务器..."
    npm run serve &
    local_pid=$!
    
    sleep 3
    
    if curl -s http://localhost:8080 > /dev/null; then
        print_message "本地测试成功！访问地址: http://localhost:8080"
    else
        print_error "本地测试失败"
        kill $local_pid 2>/dev/null || true
        exit 1
    fi
    
    read -p "按回车键停止本地服务器..."
    kill $local_pid 2>/dev/null || true
}

# Docker部署
deploy_docker() {
    print_message "开始Docker部署..."
    
    # 检查Docker
    if ! command -v docker &> /dev/null; then
        print_error "Docker 未安装，请先安装 Docker"
        exit 1
    fi
    
    # 构建镜像
    print_message "构建Docker镜像..."
    docker build -t baijiu-game .
    
    # 运行容器
    print_message "启动Docker容器..."
    docker run -d -p 8080:8080 --name baijiu-game baijiu-game
    
    print_message "Docker部署完成！访问地址: http://localhost:8080"
    print_message "停止容器: docker stop baijiu-game"
    print_message "查看日志: docker logs baijiu-game"
}

# PM2部署
deploy_pm2() {
    print_message "开始PM2部署..."
    
    # 检查PM2
    if ! command -v pm2 &> /dev/null; then
        print_message "安装PM2..."
        npm install -g pm2
    fi
    
    # 启动应用
    pm2 start deploy.js --name "baijiu-game"
    
    # 设置开机自启
    pm2 startup
    pm2 save
    
    print_message "PM2部署完成！"
    print_message "查看状态: pm2 status"
    print_message "查看日志: pm2 logs baijiu-game"
    print_message "重启应用: pm2 restart baijiu-game"
}

# Vercel部署
deploy_vercel() {
    print_message "开始Vercel部署..."
    
    # 检查Vercel CLI
    if ! command -v vercel &> /dev/null; then
        print_message "安装Vercel CLI..."
        npm install -g vercel
    fi
    
    # 部署到Vercel
    vercel --prod
    
    print_message "Vercel部署完成！"
    print_message "请查看上面的部署URL"
}

# 显示部署选项
show_menu() {
    print_header
    echo
    echo "请选择部署方式："
    echo "1) 本地测试"
    echo "2) Docker部署"
    echo "3) PM2部署（生产环境）"
    echo "4) Vercel部署（免费云平台）"
    echo "5) 查看部署指南"
    echo "6) 退出"
    echo
}

# 显示部署指南
show_guide() {
    print_header
    echo
    echo "📋 部署指南："
    echo
    echo "🌐 云平台部署（推荐）："
    echo "   - Vercel: 免费，自动HTTPS，全球CDN"
    echo "   - Netlify: 免费额度大，支持自定义域名"
    echo "   - 阿里云/腾讯云: 完全控制，高性能"
    echo
    echo "🐳 Docker部署："
    echo "   - 环境一致，易于扩展"
    echo "   - 支持多种云平台"
    echo
    echo "📦 PM2部署："
    echo "   - 生产环境推荐"
    echo "   - 进程管理，自动重启"
    echo
    echo "📱 手机访问："
    echo "   - 部署完成后使用二维码生成器"
    echo "   - 生成访问链接供手机扫描"
    echo
    echo "📖 详细指南请查看: CLOUD_DEPLOYMENT.md"
    echo
}

# 主函数
main() {
    check_dependencies
    install_dependencies
    
    while true; do
        show_menu
        read -p "请输入选项 (1-6): " choice
        
        case $choice in
            1)
                test_local
                ;;
            2)
                deploy_docker
                ;;
            3)
                deploy_pm2
                ;;
            4)
                deploy_vercel
                ;;
            5)
                show_guide
                ;;
            6)
                print_message "退出部署工具"
                exit 0
                ;;
            *)
                print_error "无效选项，请重新选择"
                ;;
        esac
        
        echo
        read -p "按回车键继续..."
        clear
    done
}

# 运行主函数
main "$@" 