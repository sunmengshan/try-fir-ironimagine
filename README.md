# 轧钢生产流程模拟计算器

这是一个用于计算轧钢生产时间和废品率的在线工具。

## 部署到 GitHub Pages 的步骤

### 方法一：通过 GitHub 网站上传（推荐，无需安装工具）

1. **创建 GitHub 仓库**
   - 访问 https://github.com/new
   - 仓库名称：`zhagang-calculator`
   - 设置为 Public 或 Private 都可以
   - 勾选 "Add a README file"
   - 点击 "Create repository"

2. **上传文件**
   - 在仓库页面，点击 "Upload files"
   - 将 `rolling-calculator.html` 文件拖拽到上传区域
   - 文件名必须改为 `index.html`（GitHub Pages 的默认入口文件）
   - 在底部提交信息中输入：添加轧钢计算器
   - 点击 "Commit changes"

3. **启用 GitHub Pages**
   - 进入仓库的 Settings（设置）
   - 在左侧菜单找到 "Pages"
   - 在 "Build and deployment" > "Source" 下，选择 "Deploy from a branch"
   - Branch 选择 "main"，文件夹选择 "/ (root)"
   - 点击 "Save"

4. **访问网站**
   - 等待约1-2分钟
   - 访问：`https://[你的用户名].github.io/zhagang-calculator/`
   - 例如：`https://zhangsan.github.io/zhagang-calculator/`

### 方法二：使用 GitHub CLI（需要安装 gh 命令）

如果你已安装 GitHub CLI：

```bash
# 1. 登录 GitHub
gh auth login

# 2. 初始化 Git 仓库
git init
git add rolling-calculator.html
git commit -m "Initial commit - 添加轧钢计算器"
git branch -M main

# 3. 在 GitHub 创建仓库并推送
gh repo create zhagang-calculator --public --source=. --remote=origin --push

# 4. 启用 GitHub Pages
gh api -X POST -H "Accept: application/vnd.github.v3+json" /repos/$(gh repo view --json owner,name -q '.owner.login + "/" + .name')/pages -f source[branch]=main
```

### 方法三：连接到 Cloudflare Pages（推荐用于自定义域名）

如果你想使用 `zhagang2026129-demo.pages.dev` 这个域名：

1. **先按照方法一或方法二将代码上传到 GitHub**

2. **连接到 Cloudflare Pages**
   - 登录 Cloudflare 控制台：https://dash.cloudflare.com/
   - 进入 "Workers & Pages" > "Create application" > "Pages"
   - 选择 "Connect to Git"
   - 选择刚才创建的 GitHub 仓库
   - 配置构建设置：
     - 构建命令：留空（因为是静态文件）
     - 构建输出目录：`/`
   - 点击 "Save and Deploy"

3. **访问网站**
   - 部署完成后，Cloudflare 会分配一个域名
   - 你可以在设置中添加自定义域名 `zhagang2026129-demo.pages.dev`

## 技术栈

- 纯 HTML/CSS/JavaScript
- Chart.js (用于图表可视化)
- 无后端，纯前端计算

## 使用说明

1. 输入钢坯尺寸（长、宽、厚）
2. 输入成品规格（目标厚度、宽度、长度）
3. 输入总产量/重量
4. 选择材质类型
5. 调整设备参数（轧制速度、咬入速度、道次间隙时间）
6. 实时查看生产时间、废品率等预测结果

## 功能特点

- 实时计算，无需点击计算按钮
- 可视化图表展示
- 多种材质支持（普碳钢、不锈钢、合金钢）
- 详细的生产参数调整
- 响应式设计，支持移动端
