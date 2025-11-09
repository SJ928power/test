# MkDocs Material 文档生成指南

本项目使用 [MkDocs Material](https://squidfunk.github.io/mkdocs-material/) 来生成美观的文档网站。

## 安装依赖

首先，安装所需的 Python 包：

```bash
pip install -r requirements.txt
```

## 生成静态网页

### Windows

运行以下命令生成静态网页：

```bash
build_docs.bat
```

生成的静态网页将位于 `site/` 目录中。

### Linux/macOS

运行以下命令生成静态网页：

```bash
chmod +x build_docs.sh
./build_docs.sh
```

或者直接运行：

```bash
mkdocs build
```

## 本地预览文档

在生成静态网页之前，您可以在本地启动开发服务器预览文档：

### Windows

```bash
serve_docs.bat
```

### Linux/macOS

```bash
chmod +x serve_docs.sh
./serve_docs.sh
```

或者直接运行：

```bash
mkdocs serve
```

然后在浏览器中打开 http://127.0.0.1:8000 查看文档。

## 查看生成的文档

生成静态网页后，有几种方式可以查看文档：

### 方法 1: 使用脚本打开（推荐）

**Windows:**
```bash
open_docs.bat
```

**Linux/macOS:**
```bash
chmod +x open_docs.sh
./open_docs.sh
```

### 方法 2: 手动打开

直接在浏览器中打开 `site/index.html` 文件：
- Windows: 双击 `site\index.html` 文件
- Linux: 使用文件管理器打开 `site/index.html`
- macOS: 双击 `site/index.html` 文件

### 方法 3: 使用本地服务器（推荐用于开发）

使用 Python 内置的 HTTP 服务器：

**Python 3:**
```bash
cd site
python -m http.server 8000
```

然后在浏览器中打开 http://localhost:8000

**Python 2:**
```bash
cd site
python -m SimpleHTTPServer 8000
```

### 方法 4: 使用 MkDocs 开发服务器（实时预览）

在生成静态网页之前，可以使用开发服务器实时预览：

**Windows:**
```bash
serve_docs.bat
```

**Linux/macOS:**
```bash
chmod +x serve_docs.sh
./serve_docs.sh
```

然后在浏览器中打开 http://127.0.0.1:8000

**注意:** 开发服务器支持实时重载，修改文档后会自动刷新页面。

## 文档结构

- `docs/` - 文档源文件目录
  - `index.md` - 首页
  - `getting-started.md` - 快速开始指南
  - `api/` - API 文档
    - `overview.md` - API 概览
    - `dictionary.md` - Dictionary 类详细文档
  - `examples/` - 使用示例
    - `basic-usage.md` - 基本使用示例
    - `advanced-usage.md` - 高级使用示例
  - `development/` - 开发指南
    - `build.md` - 构建项目
    - `testing.md` - 运行测试
  - `about.md` - 关于项目

## 自定义配置

编辑 `mkdocs.yml` 文件可以自定义文档网站的配置，包括：

- 网站名称和描述
- 主题颜色和样式
- 导航菜单
- 插件和扩展
- 等等

## 部署文档

生成的 `site/` 目录包含所有静态文件，可以部署到任何静态网站托管服务，例如：

- GitHub Pages
- Netlify
- Vercel
- 等等

### 部署到 GitHub Pages

1. 在 GitHub 仓库设置中启用 GitHub Pages
2. 选择 `site/` 目录作为源目录
3. 每次运行 `mkdocs build` 后，将 `site/` 目录推送到 GitHub

或者使用 GitHub Actions 自动构建和部署：

```yaml
name: Deploy Docs
on:
  push:
    branches:
      - main
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.x'
      - run: pip install -r requirements.txt
      - run: mkdocs build
      - uses: peaceiris/actions-gh-pages@v3
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./site
```

## 更多信息

- [MkDocs 官方文档](https://www.mkdocs.org/)
- [MkDocs Material 文档](/)https://squidfunk.github.io/mkdocs-material

