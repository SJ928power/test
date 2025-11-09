# Dictionary 项目文档生成指南

## 概述

本项目的文档使用 Doxygen + m.css 自动生成。文档包含完整的 API 参考和使用示例。

## 前置要求

生成文档需要以下工具：

1. **Doxygen** (>= 1.8.13)
   - Windows: 从 [Doxygen 官网](https://www.doxygen.nl/download.html) 下载安装
   - 或使用 Chocolatey: `choco install doxygen`
   - 或使用 vcpkg: `vcpkg install doxygen`

2. **Python** (>= 3.6)
   - Windows: 从 [Python 官网](https://www.python.org/downloads/) 下载安装
   - 或使用 Microsoft Store 安装

3. **CMake** (>= 3.14)
   - 通常已包含在开发环境中

4. **C++ 编译器**
   - Visual Studio (Windows)
   - 或 MinGW-w64
   - 或 Clang

## 生成文档

### 方法 1: 使用 CMake（推荐）

```bash
# 配置文档构建
cmake -S documentation -B build/doc

# 生成文档
cmake --build build/doc --target GenerateDocs

# 查看文档
# Windows
start build/doc/doxygen/html/index.html
# Linux/Mac
open build/doc/doxygen/html/index.html
```

### 方法 2: 手动生成

如果 CMake 配置有问题，可以手动生成：

```bash
# 1. 进入文档目录
cd documentation

# 2. 配置 Doxyfile（需要先运行一次 CMake 来生成配置）
cmake -S . -B ../build/doc

# 3. 运行 Doxygen 生成 XML
doxygen ../build/doc/Doxyfile

# 4. 使用 m.css 的 Python 脚本生成 HTML
python ../build/doc/m.css/documentation/doxygen.py ../build/doc/conf.py
```

## 文档结构

生成的文档包含以下部分：

- **About**: 项目介绍、特性、快速开始和使用示例
- **Namespaces**: `dictionary` 命名空间文档
- **Classes**: `Dictionary` 类的完整 API 文档
- **Files**: 头文件列表

## 文档内容

### 主要页面

- **About Page**: 项目概述、特性介绍、快速开始示例
- **Dictionary Class**: 完整的类 API 文档，包括：
  - 构造函数和析构函数
  - 插入和更新操作
  - 查询和获取操作
  - 删除和清空操作
  - 迭代器支持
  - 比较运算符

### 代码示例

文档中包含多个代码示例，展示如何使用 Dictionary 类：

```cpp
#include <dictionary/dictionary.h>

using namespace dictionary;

Dictionary<std::string, int> dict;
dict.insert("one", 1);
dict.insert("two", 2);

int value = dict.get("one");
bool exists = dict.contains("two");
```

## 本地开发

在开发过程中，可以：

1. 修改源代码中的 Doxygen 注释
2. 更新 `documentation/pages/about.dox` 中的项目介绍
3. 重新生成文档查看更改

## 部署

文档可以部署到：

- **GitHub Pages**: 使用 GitHub Actions 自动部署
- **其他静态网站托管**: 将 `build/doc/doxygen/html` 目录上传

## 故障排除

### 问题: CMake 找不到编译器

**解决方案**: 确保已安装 Visual Studio 或 MinGW，并在 PowerShell 中运行：
```powershell
# 对于 Visual Studio
& "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

# 或使用 Developer Command Prompt
```

### 问题: Doxygen 未找到

**解决方案**: 
1. 确保 Doxygen 已安装并在 PATH 中
2. 或使用完整路径调用 Doxygen

### 问题: Python 未找到

**解决方案**:
1. 安装 Python 并确保在 PATH 中
2. 或使用 `py` 命令（Windows）代替 `python`

### 问题: m.css 相关错误

**解决方案**: 
1. 确保 CMake 成功下载了 m.css
2. 检查 `build/doc/m.css` 目录是否存在
3. 重新运行 CMake 配置

## 更多信息

- [Doxygen 官方文档](https://www.doxygen.nl/manual/index.html)
- [m.css 文档](https://mcss.mosra.cz/)
- [项目 README](README.md)

