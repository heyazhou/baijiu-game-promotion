# 🔧 Git推送问题修复指南

## 🚨 当前问题
```
error: src refspec main does not match any
error: failed to push some refs to 'https://github.com/heyazhou/baijiu-game-promotion.git'
```

## 🎯 问题原因
这个错误通常是因为：
1. 还没有创建main分支
2. 还没有进行第一次提交
3. Git配置问题

## 🔧 解决方案

### 方案一：手动修复（推荐）

在项目目录中运行以下命令：

```bash
# 1. 检查当前状态
git status

# 2. 检查当前分支
git branch

# 3. 创建并切换到main分支
git checkout -b main

# 4. 添加所有文件
git add .

# 5. 提交文件
git commit -m "初始提交：白酒游戏促销项目"

# 6. 推送到GitHub
git push -u origin main
```

### 方案二：使用修复脚本

运行我创建的修复脚本：
```bash
fix-git-push.bat
```

### 方案三：重新初始化

如果上述方法都不行，重新初始化：

```bash
# 1. 删除.git文件夹
rm -rf .git

# 2. 重新初始化
git init

# 3. 添加文件
git add .

# 4. 提交
git commit -m "初始提交：白酒游戏促销项目"

# 5. 添加远程仓库
git remote add origin https://github.com/heyazhou/baijiu-game-promotion.git

# 6. 创建main分支并推送
git branch -M main
git push -u origin main
```

## 🚀 推送成功后的步骤

1. **验证上传**：
   - 访问 https://github.com/heyazhou/baijiu-game-promotion
   - 确认所有文件都已上传

2. **启用GitHub Pages**：
   - 进入仓库设置
   - 找到"Pages"
   - Source选择"Deploy from a branch"
   - Branch选择"main"
   - 保存

3. **获得公网地址**：
   - 等待几分钟后获得：`https://heyazhou.github.io/baijiu-game-promotion`

## 📱 手机访问

部署完成后：
1. 访问您的GitHub Pages地址
2. 使用二维码生成器
3. 生成手机访问二维码
4. 手机扫描开始游戏

## 🔧 常见问题

### 如果Git命令无法识别
- 重新安装Git
- 重启命令提示符
- 检查PATH环境变量

### 如果推送仍然失败
- 检查GitHub仓库是否存在
- 确认用户名和仓库名正确
- 检查网络连接

### 如果GitHub Pages无法访问
- 等待几分钟（部署需要时间）
- 检查仓库设置
- 查看部署日志

---

**修复成功后，您就可以免费部署到公网了！🎉** 