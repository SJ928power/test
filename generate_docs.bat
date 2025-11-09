@echo off
REM Dictionary 项目文档生成脚本
REM 此脚本用于生成项目文档

echo ========================================
echo Dictionary 项目文档生成工具
echo ========================================
echo.

REM 检查 Doxygen 是否安装
where doxygen >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [错误] 未找到 Doxygen
    echo.
    echo 请安装 Doxygen:
    echo   1. 从 https://www.doxygen.nl/download.html 下载
    echo   2. 或使用 Chocolatey: choco install doxygen
    echo   3. 或使用 vcpkg: vcpkg install doxygen
    echo.
    pause
    exit /b 1
)

REM 检查 Python 是否安装
where python >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [错误] 未找到 Python
    echo.
    echo 请安装 Python:
    echo   1. 从 https://www.python.org/downloads/ 下载
    echo   2. 或使用 Microsoft Store 安装
    echo.
    pause
    exit /b 1
)

REM 检查 CMake 是否安装
where cmake >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [错误] 未找到 CMake
    echo.
    echo 请安装 CMake:
    echo   1. 从 https://cmake.org/download/ 下载
    echo   2. 或使用 Chocolatey: choco install cmake
    echo.
    pause
    exit /b 1
)

echo [信息] 所有依赖已找到
echo.

REM 创建构建目录
if not exist build\doc mkdir build\doc

echo [信息] 配置 CMake...
cmake -S documentation -B build\doc
if %ERRORLEVEL% NEQ 0 (
    echo [错误] CMake 配置失败
    echo.
    echo 可能的原因:
    echo   1. 缺少 C++ 编译器 (Visual Studio 或 MinGW)
    echo   2. CMake 版本过低
    echo.
    pause
    exit /b 1
)

echo.
echo [信息] 生成文档...
cmake --build build\doc --target GenerateDocs
if %ERRORLEVEL% NEQ 0 (
    echo [错误] 文档生成失败
    pause
    exit /b 1
)

echo.
echo ========================================
echo 文档生成成功！
echo ========================================
echo.
echo 文档位置: build\doc\doxygen\html\index.html
echo.
echo 正在打开文档...
start build\doc\doxygen\html\index.html

pause



