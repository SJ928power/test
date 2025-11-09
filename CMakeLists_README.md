# CMake 配置文件说明

## 项目结构

```
ModernCppStarter/
├── CMakeLists.txt              # 主库配置文件
├── all/
│   └── CMakeLists.txt          # 构建所有子项目的配置
├── test/
│   └── CMakeLists.txt          # 测试项目配置
├── standalone/
│   └── CMakeLists.txt          # 示例程序配置
└── documentation/
    └── CMakeLists.txt          # 文档配置
```

## 主 CMakeLists.txt

### 项目定义

```cmake
project(
  Dictionary
  VERSION 1.0
  LANGUAGES CXX
)
```

- 项目名称: `Dictionary`
- 版本: `1.0`
- 语言: C++

### 库类型

Dictionary 是一个**头文件库（Header-only Library）**，使用 `INTERFACE` 库类型：

```cmake
add_library(${PROJECT_NAME} INTERFACE)
```

这意味着：
- 不需要编译源文件
- 所有代码都在头文件中
- 使用该库的项目会直接包含头文件

### 包含目录

```cmake
target_include_directories(
  ${PROJECT_NAME} INTERFACE 
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}-${PROJECT_VERSION}>
)
```

- 构建时: 使用 `include/` 目录
- 安装后: 使用 `include/Dictionary-1.0/` 目录

### C++ 标准

```cmake
set_target_properties(${PROJECT_NAME} PROPERTIES CXX_STANDARD 17)
```

要求 C++17 标准。

## test/CMakeLists.txt

### 测试框架

使用 [doctest](https://github.com/doctest/doctest) 作为测试框架：

```cmake
CPMAddPackage("gh:doctest/doctest@2.4.9")
```

### 测试配置

```cmake
target_link_libraries(${PROJECT_NAME} doctest::doctest Dictionary::Dictionary)
```

测试可执行文件链接到：
- `doctest::doctest` - 测试框架
- `Dictionary::Dictionary` - 被测试的库

### 测试覆盖率

可以通过选项启用：

```cmake
cmake -S test -B build/test -DENABLE_TEST_COVERAGE=ON
```

## standalone/CMakeLists.txt

### 命令行参数解析

使用 [cxxopts](https://github.com/jarro2783/cxxopts) 解析命令行参数：

```cmake
CPMAddPackage(
  GITHUB_REPOSITORY jarro2783/cxxopts
  VERSION 3.0.0
)
```

### 可执行文件

```cmake
add_executable(${PROJECT_NAME} ${sources})
set_target_properties(${PROJECT_NAME} PROPERTIES 
  CXX_STANDARD 17 
  OUTPUT_NAME "Dictionary"
)
```

输出名称为 `Dictionary`。

## all/CMakeLists.txt

这个配置文件用于在开发时构建所有子项目：

```cmake
add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/../standalone ${CMAKE_BINARY_DIR}/standalone)
add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/../test ${CMAKE_BINARY_DIR}/test)
add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/../documentation ${CMAKE_BINARY_DIR}/documentation)
```

优点：
- IDE 可以看到完整的项目结构
- 避免重复构建库
- 方便开发调试

## 依赖管理

### CPM.cmake

项目使用 [CPM.cmake](https://github.com/cpm-cmake/CPM.cmake) 管理依赖：

```cmake
include(cmake/CPM.cmake)
```

### 依赖列表

- **PackageProject.cmake**: 用于创建可安装的目标
- **doctest**: 测试框架（仅在测试中使用）
- **cxxopts**: 命令行参数解析（仅在示例程序中使用）
- **Format.cmake**: 代码格式化工具（仅在测试中使用）

### 依赖下载

首次构建时会自动下载依赖到：
- Linux/macOS: `~/.cache/CPM`
- Windows: `%LOCALAPPDATA%\CPM`

可以通过环境变量 `CPM_SOURCE_CACHE` 自定义缓存目录。

## 安装配置

### PackageProject.cmake

使用 PackageProject.cmake 创建可安装的包：

```cmake
packageProject(
  NAME ${PROJECT_NAME}
  VERSION ${PROJECT_VERSION}
  NAMESPACE ${PROJECT_NAME}
  BINARY_DIR ${PROJECT_BINARY_DIR}
  INCLUDE_DIR ${PROJECT_SOURCE_DIR}/include
  INCLUDE_DESTINATION include/${PROJECT_NAME}-${PROJECT_VERSION}
  VERSION_HEADER "${VERSION_HEADER_LOCATION}"
  COMPATIBILITY SameMajorVersion
)
```

### 安装后使用

安装后，其他项目可以通过 `find_package` 使用：

```cmake
find_package(Dictionary REQUIRED)
target_link_libraries(your_target Dictionary::Dictionary)
```

## 编译选项

### MSVC 标准符合性

```cmake
target_compile_options(${PROJECT_NAME} INTERFACE 
  "$<$<COMPILE_LANG_AND_ID:CXX,MSVC>:/permissive->"
)
```

在 MSVC 上强制标准符合性。

### 编译器警告

在测试项目中启用严格警告：

```cmake
if(CMAKE_CXX_COMPILER_ID MATCHES "Clang" OR CMAKE_CXX_COMPILER_ID MATCHES "GNU")
  target_compile_options(Dictionary INTERFACE -Wall -Wpedantic -Wextra -Werror)
elseif(MSVC)
  target_compile_options(Dictionary INTERFACE /W4 /WX)
endif()
```

## 构建类型

### Debug

```bash
cmake -S all -B build -DCMAKE_BUILD_TYPE=Debug
cmake --build build
```

### Release

```bash
cmake -S all -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

### Windows (多配置)

```bash
cmake -S all -B build
cmake --build build --config Release  # 或 Debug
```

## 常见问题

### 为什么使用 INTERFACE 库？

Dictionary 是模板库，所有代码都在头文件中，不需要编译。使用 INTERFACE 库是 CMake 推荐的方式。

### 为什么分开多个 CMakeLists.txt？

这是 ModernCppStarter 的设计模式：
- **主库**: 只包含库本身，可以被其他项目依赖
- **测试**: 独立的测试项目
- **示例**: 独立的示例程序
- **all**: 开发时构建所有内容

这样的好处是：
- 库可以独立使用
- 测试和示例不会影响库的用户
- 更清晰的依赖关系

### 如何添加新的源文件？

Dictionary 是头文件库，只需在 `include/dictionary/` 目录下添加头文件即可。CMake 会自动检测：

```cmake
file(GLOB_RECURSE headers CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/include/*.h")
```

**注意**: 使用 `GLOB` 被认为是不良实践，因为 CMake 可能无法自动检测新文件。如果添加新文件后构建有问题，需要重新运行 CMake。


