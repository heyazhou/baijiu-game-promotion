#!/bin/bash

# 设置颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印标题
echo -e "${BLUE}"
echo "========================================"
echo "   白酒游戏促销 - 远程部署服务器"
echo "========================================"
echo -e "${NC}"

echo -e "${GREEN}🚀 正在启动服务器...${NC}"
echo

# 检查Node.js是否安装
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ 错误：未检测到Node.js${NC}"
    echo "请先安装Node.js: https://nodejs.org/"
    exit 1
fi

# 检查package.json是否存在
if [ ! -f "package.json" ]; then
    echo -e "${RED}❌ 错误：未找到package.json文件${NC}"
    echo "请确保在项目根目录下运行此脚本"
    exit 1
fi

# 检查node_modules是否存在，如果不存在则安装依赖
if [ ! -d "node_modules" ]; then
    echo -e "${YELLOW}📦 正在安装依赖...${NC}"
    npm install
    if [ $? -ne 0 ]; then
        echo -e "${RED}❌ 依赖安装失败${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ 依赖安装完成${NC}"
    echo
fi

# 启动服务器
echo -e "${GREEN}🎮 启动游戏服务器...${NC}"
echo
node deploy.js 