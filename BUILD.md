# Dictionary 项目构建指南

## 构建要求

- CMake 3.14 或更高版本
- C++17 兼容的编译器（如 GCC 7+, Clang 5+, MSVC 2017+）
- 网络连接（首次构建时需要下载依赖）

## 快速开始

### Windows

```batch
# 使用提供的构建脚本
build.bat

# 或手动构建
cmake -S all -B build
cmake --build build --config Release
```

### Linux/macOS

```bash
# 使用提供的构建脚本
chmod +x build.sh
./build.sh

# 或手动构建
cmake -S all -B build
cmake --build build
```

## 构建选项

### 构建所有目标（推荐）

这会构建测试、示例程序和文档：

```bash
cmake -S all -B build
cmake --build build
```

### 仅构建测试

```bash
cmake -S test -B build/test
cmake --build build/test
```

### 仅构建示例程序

```bash
cmake -S standalone -B build/standalone
cmake --build build/standalone
```

### 仅构建库

```bash
cmake -S . -B build/lib
cmake --build build/lib
```

## 运行测试

```bash
# 方法1: 使用 CTest
cd build
ctest --output-on-failure

# 方法2: 直接运行测试可执行文件
./build/test/DictionaryTests
# Windows: build\test\Release\DictionaryTests.exe
```

### 启用测试覆盖率

```bash
cmake -S test -B build/test -DENABLE_TEST_COVERAGE=ON
cmake --build build/test
cd build/test
ctest
```

## 运行示例程序

```bash
# 运行示例用法
./build/standalone/Dictionary --example
# Windows: build\standalone\Release\Dictionary.exe --example

# 交互式使用
./build/standalone/Dictionary --operation insert --key "name" --value "Alice"
./build/standalone/Dictionary --operation get --key "name"
./build/standalone/Dictionary --operation list
./build/standalone/Dictionary --operation remove --key "name"
./build/standalone/Dictionary --operation clear
```

## 安装

```bash
cmake -S . -B build -DCMAKE_INSTALL_PREFIX=/usr/local
cmake --build build
cmake --install build
```

## 在其他项目中使用

### 使用 find_package

安装后，可以在其他项目中使用：

```cmake
find_package(Dictionary REQUIRED)
target_link_libraries(your_target Dictionary::Dictionary)
```

### 使用 CPM.cmake

```cmake
include(cmake/CPM.cmake)
CPMAddPackage("gh:your-username/ModernCppStarter@1.0")
target_link_libraries(your_target Dictionary::Dictionary)
```

### 直接包含头文件

由于 Dictionary 是头文件库，也可以直接包含：

```cpp
#include <dictionary/dictionary.h>

using namespace dictionary;
Dictionary<std::string, int> dict;
```

## 清理构建

```bash
# 删除构建目录
rm -rf build
# Windows: rmdir /s /q build
```

## 故障排除

### CMake 找不到编译器

确保已安装 C++ 编译器并在 PATH 中：
- Windows: 安装 Visual Studio 或 MinGW
- Linux: `sudo apt-get install build-essential` (Ubuntu/Debian)
- macOS: `xcode-select --install`

### 网络问题导致依赖下载失败

首次构建时会下载依赖。如果网络有问题：
1. 检查网络连接
2. 配置代理（如果使用）
3. 使用本地缓存：设置 `CPM_SOURCE_CACHE` 环境变量

### 编译错误

确保使用 C++17 兼容的编译器版本。检查编译器版本：
- GCC: `gcc --version` (需要 7+)
- Clang: `clang --version` (需要 5+)
- MSVC: 查看 Visual Studio 版本 (需要 2017+)

## 开发模式

在开发时，推荐使用 `all` 目录构建，这样 IDE 可以看到完整的项目结构：

```bash
cmake -S all -B build
cmake --build build
```

然后可以在 IDE 中打开 `build` 目录来浏览项目。


