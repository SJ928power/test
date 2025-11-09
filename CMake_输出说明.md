# Dictionary 项目 - CMake 构建输出说明

## 📁 已创建的 CMake 相关文件

### 1. 构建脚本

#### `build.sh` (Linux/macOS)
- 自动构建脚本
- 使用方法: `chmod +x build.sh && ./build.sh`

#### `build.bat` (Windows)
- Windows 自动构建脚本
- 使用方法: 双击运行或 `build.bat`

### 2. 文档文件

#### `BUILD.md`
- 详细的构建指南
- 包含所有构建选项和说明
- 故障排除指南

#### `CMAKE_USAGE.md`
- CMake 使用指南
- 常用命令和选项
- IDE 集成说明

#### `CMakeLists_README.md`
- CMake 配置文件详细说明
- 每个 CMakeLists.txt 的解析
- 依赖管理说明

#### `CMake_Summary.txt`
- 快速参考卡片
- 关键信息总结

### 3. CMake 配置文件

#### `CMakeLists.txt` (主配置)
- 项目主配置文件
- 定义 Dictionary 库
- 配置为 INTERFACE 库（头文件库）

#### `all/CMakeLists.txt`
- 构建所有子项目的配置
- 包含测试、示例、文档

#### `test/CMakeLists.txt`
- 测试项目配置
- 使用 doctest 框架
- 支持代码覆盖率

#### `standalone/CMakeLists.txt`
- 示例程序配置
- 使用 cxxopts 解析命令行

## 🚀 快速开始

### Windows 用户

```batch
# 方法1: 使用构建脚本
build.bat

# 方法2: 手动构建
cmake -S all -B build
cmake --build build --config Release

# 运行测试
cd build
ctest --output-on-failure

# 运行示例
standalone\Release\Dictionary.exe --example
```

### Linux/macOS 用户

```bash
# 方法1: 使用构建脚本
chmod +x build.sh
./build.sh

# 方法2: 手动构建
cmake -S all -B build
cmake --build build

# 运行测试
cd build
ctest --output-on-failure

# 运行示例
./standalone/Dictionary --example
```

## 📋 CMake 命令参考

### 配置项目

```bash
# 构建所有目标（推荐）
cmake -S all -B build

# 仅构建库
cmake -S . -B build/lib

# 仅构建测试
cmake -S test -B build/test

# 仅构建示例
cmake -S standalone -B build/standalone
```

### 构建项目

```bash
# 构建所有目标
cmake --build build

# 构建指定配置 (Windows)
cmake --build build --config Release

# 并行构建 (Linux/macOS)
cmake --build build -j 4

# 构建指定目标
cmake --build build --target DictionaryTests
```

### 运行测试

```bash
# 使用 CTest
cd build
ctest --output-on-failure

# 直接运行
./build/test/DictionaryTests
```

### 运行示例

```bash
# 运行示例用法
./build/standalone/Dictionary --example

# 交互式使用
./build/standalone/Dictionary --operation insert --key "name" --value "Alice"
./build/standalone/Dictionary --operation get --key "name"
./build/standalone/Dictionary --operation list
```

## 🔧 构建选项

### 构建类型

```bash
# Debug 模式
cmake -S all -B build -DCMAKE_BUILD_TYPE=Debug

# Release 模式
cmake -S all -B build -DCMAKE_BUILD_TYPE=Release
```

### 测试覆盖率

```bash
cmake -S test -B build/test -DENABLE_TEST_COVERAGE=ON
cmake --build build/test
```

### 安装路径

```bash
cmake -S . -B build -DCMAKE_INSTALL_PREFIX=/usr/local
cmake --build build
cmake --install build
```

## 📦 项目结构

```
ModernCppStarter/
├── CMakeLists.txt              # 主库配置
├── build.sh                    # Linux/macOS 构建脚本
├── build.bat                   # Windows 构建脚本
├── BUILD.md                    # 构建指南
├── CMAKE_USAGE.md              # CMake 使用指南
├── CMakeLists_README.md        # CMake 配置说明
├── CMake_Summary.txt           # 快速参考
├── all/
│   └── CMakeLists.txt          # 构建所有子项目
├── test/
│   ├── CMakeLists.txt          # 测试配置
│   └── source/
│       └── dictionary.cpp      # 测试代码
├── standalone/
│   ├── CMakeLists.txt          # 示例配置
│   └── source/
│       └── main.cpp            # 示例代码
└── include/
    └── dictionary/
        └── dictionary.h        # 字典类头文件
```

## 🎯 主要目标

| 目标名称 | 类型 | 说明 |
|---------|------|------|
| `Dictionary::Dictionary` | INTERFACE Library | 主库目标 |
| `DictionaryTests` | Executable | 测试可执行文件 |
| `DictionaryStandalone` | Executable | 示例程序（输出名: Dictionary） |

## 📚 依赖项

| 依赖 | 版本 | 用途 |
|------|------|------|
| PackageProject.cmake | 1.8.0 | 创建可安装的包 |
| doctest | 2.4.9 | 测试框架 |
| cxxopts | 3.0.0 | 命令行参数解析 |
| Format.cmake | 1.7.3 | 代码格式化 |

## 💡 在其他项目中使用

### 方法1: find_package

```cmake
find_package(Dictionary REQUIRED)
target_link_libraries(your_target Dictionary::Dictionary)
```

### 方法2: CPM.cmake

```cmake
include(cmake/CPM.cmake)
CPMAddPackage("gh:your-username/ModernCppStarter@1.0")
target_link_libraries(your_target Dictionary::Dictionary)
```

### 方法3: 直接包含

```cpp
#include <dictionary/dictionary.h>

using namespace dictionary;
Dictionary<std::string, int> dict;
```

## ❓ 常见问题

### Q: 为什么使用 INTERFACE 库？
A: Dictionary 是头文件库（模板库），所有代码都在头文件中，不需要编译。

### Q: 如何添加新的头文件？
A: 将头文件放在 `include/dictionary/` 目录下，CMake 会自动检测。

### Q: 构建失败怎么办？
A: 
1. 确保 CMake 版本 >= 3.14
2. 确保编译器支持 C++17
3. 检查网络连接（首次构建需要下载依赖）
4. 清理构建目录后重新构建

### Q: 如何在 IDE 中使用？
A: 
- **VS Code**: 安装 CMake Tools 扩展
- **Visual Studio**: 直接打开 CMakeLists.txt
- **CLion**: 自动检测 CMakeLists.txt

## 📖 更多信息

- 详细构建指南: [BUILD.md](BUILD.md)
- CMake 使用指南: [CMAKE_USAGE.md](CMAKE_USAGE.md)
- CMake 配置说明: [CMakeLists_README.md](CMakeLists_README.md)
- 快速参考: [CMake_Summary.txt](CMake_Summary.txt)

## ✅ 验证构建

构建成功后，你应该看到：

1. **构建目录**: `build/` 目录被创建
2. **测试可执行文件**: `build/test/DictionaryTests` (或 `build/test/Release/DictionaryTests.exe`)
3. **示例程序**: `build/standalone/Dictionary` (或 `build/standalone/Release/Dictionary.exe`)

运行测试验证一切正常：

```bash
cd build
ctest --output-on-failure
```

所有测试应该通过！✅


