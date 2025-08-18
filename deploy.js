#!/usr/bin/env node

const http = require('http');
const fs = require('fs');
const path = require('path');
const { exec } = require('child_process');
const os = require('os');

// 配置
const config = {
    port: 8080,
    host: '0.0.0.0', // 监听所有网络接口
    publicDir: './',
    indexFile: 'index.html'
};

// 获取本机IP地址
function getLocalIP() {
    const interfaces = os.networkInterfaces();
    for (const name of Object.keys(interfaces)) {
        for (const interface of interfaces[name]) {
            if (interface.family === 'IPv4' && !interface.internal) {
                return interface.address;
            }
        }
    }
    return '127.0.0.1';
}

// 创建HTTP服务器
function createServer() {
    const server = http.createServer((req, res) => {
        let filePath = path.join(config.publicDir, req.url === '/' ? config.indexFile : req.url);
        
        // 安全检查：防止目录遍历
        const resolvedPath = path.resolve(filePath);
        if (!resolvedPath.startsWith(path.resolve(config.publicDir))) {
            res.writeHead(403);
            res.end('Forbidden');
            return;
        }
        
        // 检查文件是否存在
        if (!fs.existsSync(filePath)) {
            filePath = path.join(config.publicDir, '404.html');
            if (!fs.existsSync(filePath)) {
                res.writeHead(404);
                res.end('File not found');
                return;
            }
        }
        
        // 获取文件扩展名
        const ext = path.extname(filePath).toLowerCase();
        
        // 设置MIME类型
        const mimeTypes = {
            '.html': 'text/html',
            '.js': 'text/javascript',
            '.css': 'text/css',
            '.json': 'application/json',
            '.png': 'image/png',
            '.jpg': 'image/jpg',
            '.gif': 'image/gif',
            '.svg': 'image/svg+xml',
            '.wav': 'audio/wav',
            '.mp4': 'video/mp4',
            '.woff': 'application/font-woff',
            '.ttf': 'application/font-ttf',
            '.eot': 'application/vnd.ms-fontobject',
            '.otf': 'application/font-otf',
            '.wasm': 'application/wasm'
        };
        
        const contentType = mimeTypes[ext] || 'application/octet-stream';
        
        // 读取文件
        fs.readFile(filePath, (err, content) => {
            if (err) {
                res.writeHead(500);
                res.end('Server Error');
                return;
            }
            
            res.writeHead(200, { 'Content-Type': contentType });
            res.end(content);
        });
    });
    
    return server;
}

// 启动服务器
function startServer() {
    const server = createServer();
    const localIP = getLocalIP();
    
    server.listen(config.port, config.host, () => {
        console.log('\n🚀 白酒游戏促销服务器启动成功！');
        console.log('='.repeat(50));
        console.log(`📱 本地访问: http://localhost:${config.port}`);
        console.log(`🌐 局域网访问: http://${localIP}:${config.port}`);
        console.log(`📋 二维码生成器: http://${localIP}:${config.port}/qr-generator.html`);
        console.log('='.repeat(50));
        console.log('💡 提示：');
        console.log('   - 确保手机和电脑在同一局域网内');
        console.log('   - 如果无法访问，请检查防火墙设置');
        console.log('   - 按 Ctrl+C 停止服务器');
        console.log('='.repeat(50));
    });
    
    // 优雅关闭
    process.on('SIGINT', () => {
        console.log('\n🛑 正在关闭服务器...');
        server.close(() => {
            console.log('✅ 服务器已关闭');
            process.exit(0);
        });
    });
}

// 检查依赖
function checkDependencies() {
    const packageJson = path.join(__dirname, 'package.json');
    if (!fs.existsSync(packageJson)) {
        console.log('❌ 未找到 package.json 文件');
        console.log('请确保在项目根目录下运行此脚本');
        process.exit(1);
    }
    
    const nodeModules = path.join(__dirname, 'node_modules');
    if (!fs.existsSync(nodeModules)) {
        console.log('📦 正在安装依赖...');
        exec('npm install', (error, stdout, stderr) => {
            if (error) {
                console.error('❌ 依赖安装失败:', error);
                process.exit(1);
            }
            console.log('✅ 依赖安装完成');
            startServer();
        });
        return;
    }
    
    startServer();
}

// 主函数
function main() {
    console.log('🏗️  白酒游戏促销 - 远程部署版本');
    console.log('正在启动服务器...');
    
    checkDependencies();
}

// 运行
if (require.main === module) {
    main();
}

module.exports = { createServer, startServer, getLocalIP }; 