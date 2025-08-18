# 🔧 手动Git操作步骤

## 🚨 当前问题
1. Git命令无法识别
2. 需要配置用户信息
3. 推送失败

## 🎯 解决方案

### 第一步：确保Git已安装
1. 访问 [git-scm.com](https://git-scm.com)
2. 下载Windows版本
3. 安装Git（使用默认设置）
4. **重启命令提示符**

### 第二步：配置Git用户信息
安装Git后，运行以下命令：

```bash
# 配置用户名
git config --global user.name "heyazhou"

# 配置邮箱
git config --global user.email "heyazhou@example.com"
```

### 第三步：推送代码
```bash
# 检查状态
git status

# 添加所有文件
git add .

# 提交文件
git commit -m "初始提交：白酒游戏促销项目"

# 创建main分支
git branch -M main

# 推送到GitHub
git push -u origin main
```

## 🚀 或者使用自动脚本

运行我创建的自动脚本：
```bash
complete-git-setup.bat
```

## 📋 推送成功后的步骤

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

## 🔧 常见问题

### 如果Git命令仍然无法识别
- 重新安装Git
- 重启命令提示符
- 检查PATH环境变量

### 如果推送失败
- 确保GitHub仓库已创建
- 检查网络连接
- 确认用户名和仓库名正确

### 如果GitHub Pages无法访问
- 等待几分钟（部署需要时间）
- 检查仓库设置
- 查看部署日志

## 📱 最终目标

推送成功后，您就可以：
- 免费部署到公网
- 使用二维码生成器
- 手机扫描二维码访问游戏

---

**按照这些步骤操作，您就可以成功上传到GitHub了！🎉** 