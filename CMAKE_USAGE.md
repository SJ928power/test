# CMake 使用指南

## 快速开始

### 1. 构建项目

#### Windows
```batch
# 使用构建脚本
build.bat

# 或手动构建
cmake -S all -B build
cmake --build build --config Release
```

#### Linux/macOS
```bash
# 使用构建脚本
chmod +x build.sh
./build.sh

# 或手动构建
cmake -S all -B build
cmake --build build
```

### 2. 运行测试

```bash
# 进入构建目录
cd build

# 运行所有测试
ctest --output-on-failure

# 或直接运行测试可执行文件
./test/DictionaryTests
# Windows: test\Release\DictionaryTests.exe
```

### 3. 运行示例程序

```bash
# 运行示例
./standalone/Dictionary --example
# Windows: standalone\Release\Dictionary.exe --example

# 交互使用
./standalone/Dictionary --operation insert --key "name" --value "Alice"
./standalone/Dictionary --operation get --key "name"
./standalone/Dictionary --operation list
```

## CMake 命令详解

### 配置阶段

```bash
cmake -S <source_dir> -B <build_dir> [options]
```

- `-S <source_dir>`: 指定源代码目录
- `-B <build_dir>`: 指定构建目录（会创建）
- `options`: 额外的配置选项

#### 常用配置选项

```bash
# 指定构建类型 (Linux/macOS)
cmake -S all -B build -DCMAKE_BUILD_TYPE=Release

# 启用测试覆盖率
cmake -S test -B build/test -DENABLE_TEST_COVERAGE=ON

# 指定安装路径
cmake -S . -B build -DCMAKE_INSTALL_PREFIX=/usr/local
```

### 构建阶段

```bash
cmake --build <build_dir> [options]
```

- `--config <config>`: 指定配置（Windows 多配置生成器需要）
- `-j <n>`: 并行编译（Linux/macOS）
- `--target <target>`: 只构建指定目标

#### 构建示例

```bash
# 构建所有目标
cmake --build build

# 构建 Release 配置 (Windows)
cmake --build build --config Release

# 并行构建 (Linux/macOS)
cmake --build build -j 4

# 只构建测试
cmake --build build --target DictionaryTests

# 只构建示例程序
cmake --build build --target DictionaryStandalone
```

## 构建目标说明

### 1. 构建库 (Dictionary)

```bash
cmake -S . -B build/lib
cmake --build build/lib
```

这会构建 Dictionary 库本身（头文件库，实际上只是配置，不编译）。

### 2. 构建测试 (DictionaryTests)

```bash
cmake -S test -B build/test
cmake --build build/test
```

这会：
- 下载 doctest 测试框架
- 编译测试文件
- 生成测试可执行文件

### 3. 构建示例程序 (DictionaryStandalone)

```bash
cmake -S standalone -B build/standalone
cmake --build build/standalone
```

这会：
- 下载 cxxopts 命令行解析库
- 编译示例程序
- 生成可执行文件 `Dictionary`

### 4. 构建所有 (推荐)

```bash
cmake -S all -B build
cmake --build build
```

这会构建所有子项目（测试、示例、文档）。

## 在 IDE 中使用

### Visual Studio Code

1. 安装 CMake Tools 扩展
2. 打开项目文件夹
3. 选择构建配置（Ctrl+Shift+P -> "CMake: Select a Kit"）
4. 配置项目（Ctrl+Shift+P -> "CMake: Configure"）
5. 构建项目（Ctrl+Shift+P -> "CMake: Build"）

### Visual Studio

1. 打开 `File -> Open -> CMake...`
2. 选择 `ModernCppStarter/CMakeLists.txt`
3. 选择配置（Debug/Release）
4. 构建项目（F7 或 Build -> Build All）

### CLion

1. 打开项目文件夹
2. CLion 会自动检测 CMakeLists.txt
3. 选择构建配置
4. 构建项目（Ctrl+F9）

## 安装和使用

### 安装库

```bash
# 配置安装路径
cmake -S . -B build -DCMAKE_INSTALL_PREFIX=/usr/local

# 构建
cmake --build build

# 安装
cmake --install build
```

### 在其他项目中使用

#### 方法1: find_package

```cmake
# 在你的 CMakeLists.txt 中
find_package(Dictionary REQUIRED)
target_link_libraries(your_target Dictionary::Dictionary)
```

#### 方法2: CPM.cmake

```cmake
# 在你的 CMakeLists.txt 中
include(cmake/CPM.cmake)
CPMAddPackage("gh:your-username/ModernCppStarter@1.0")
target_link_libraries(your_target Dictionary::Dictionary)
```

#### 方法3: 直接包含

```cpp
// 在你的源文件中
#include <dictionary/dictionary.h>

using namespace dictionary;
Dictionary<std::string, int> dict;
dict.insert("key", 42);
```

## 清理构建

```bash
# 删除构建目录
rm -rf build
# Windows: rmdir /s /q build

# 或只清理，保留配置
cmake --build build --target clean
```

## 常用 CMake 变量

### 构建类型

```bash
# Debug 模式（包含调试信息）
cmake -S all -B build -DCMAKE_BUILD_TYPE=Debug

# Release 模式（优化）
cmake -S all -B build -DCMAKE_BUILD_TYPE=Release

# RelWithDebInfo 模式（优化 + 调试信息）
cmake -S all -B build -DCMAKE_BUILD_TYPE=RelWithDebInfo

# MinSizeRel 模式（最小体积）
cmake -S all -B build -DCMAKE_BUILD_TYPE=MinSizeRel
```

### 编译器

```bash
# 指定 C++ 编译器
cmake -S all -B build -DCMAKE_CXX_COMPILER=g++

# 指定 C++ 标准（已经在 CMakeLists.txt 中设置为 17）
cmake -S all -B build -DCMAKE_CXX_STANDARD=17
```

### 生成器

```bash
# 使用 Ninja 生成器（更快）
cmake -S all -B build -G Ninja

# 使用 Visual Studio 生成器（Windows）
cmake -S all -B build -G "Visual Studio 17 2022"

# 使用 Unix Makefiles（Linux/macOS）
cmake -S all -B build -G "Unix Makefiles"
```

## 故障排除

### 问题1: CMake 找不到编译器

**解决方案**:
- Windows: 安装 Visual Studio 或 MinGW
- Linux: `sudo apt-get install build-essential`
- macOS: `xcode-select --install`

### 问题2: 依赖下载失败

**解决方案**:
1. 检查网络连接
2. 配置代理（如果需要）
3. 设置 CPM 缓存目录：
   ```bash
   export CPM_SOURCE_CACHE=$HOME/.cache/CPM
   ```

### 问题3: 编译错误

**解决方案**:
1. 确保使用 C++17 兼容的编译器
2. 检查编译器版本：
   ```bash
   g++ --version  # 需要 7+
   clang++ --version  # 需要 5+
   ```
3. 清理并重新构建：
   ```bash
   rm -rf build
   cmake -S all -B build
   cmake --build build
   ```

### 问题4: 测试失败

**解决方案**:
1. 查看详细输出：
   ```bash
   ctest --output-on-failure -V
   ```
2. 直接运行测试可执行文件查看错误信息
3. 检查测试代码和库代码是否匹配

## 下一步

- 查看 [BUILD.md](BUILD.md) 了解详细的构建选项
- 查看 [CMakeLists_README.md](CMakeLists_README.md) 了解 CMake 配置详情
- 查看 [README.md](README.md) 了解项目概述


