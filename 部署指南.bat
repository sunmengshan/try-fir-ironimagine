@echo off
echo ========================================
echo 轧钢计算器 - GitHub 部署指南
echo ========================================
echo.
echo 由于您系统中没有安装 Git 和 GitHub CLI，
echo 请使用以下方法部署到 GitHub Pages：
echo.
echo ========================================
echo 方法一：通过 GitHub 网站手动上传（最简单）
echo ========================================
echo.
echo 步骤：
echo 1. 访问 https://github.com/new
echo 2. 创建新仓库（例如：zhagang-calculator）
echo 3. 点击 "Upload files" 按钮
echo 4. 上传以下文件：
echo    - index.html（必需）
echo    - README.md（可选）
echo 5. 提交更改
echo.
echo 6. 进入仓库 Settings -> Pages
echo 7. Source 选择 "Deploy from a branch"
echo 8. Branch 选择 "main"，文件夹选择 "/ (root)"
echo 9. 点击 Save
echo.
echo 10. 等待1-2分钟后访问：
echo     https://[你的GitHub用户名].github.io/zhagang-calculator/
echo.
echo ========================================
echo 方法二：安装 GitHub CLI 后使用命令
echo ========================================
echo.
echo 安装 GitHub CLI：
echo winget install --id GitHub.cli -e --accept-source-agreements --accept-package-agreements
echo.
echo 然后运行：
echo gh auth login
echo gh repo create zhagang-calculator --public --source=. --remote=origin --push
echo gh api repos/:owner/:repo/pages -f source[branch]=main
echo.
echo ========================================
echo 如果要连接到 Cloudflare Pages：
echo ========================================
echo.
echo 1. 先将代码上传到 GitHub（使用方法一或方法二）
echo 2. 访问 https://dash.cloudflare.com/
echo 3. 进入 Workers & Pages -> Create application -> Pages
echo 4. 选择 "Connect to Git"
echo 5. 选择你的 GitHub 仓库
echo 6. 配置并部署
echo.
echo ========================================
echo 当前文件列表：
echo ========================================
echo.
dir /b
echo.
echo ========================================
echo 按任意键打开 GitHub 新建仓库页面...
echo ========================================
pause > nul
start https://github.com/new
