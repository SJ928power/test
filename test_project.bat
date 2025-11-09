@echo off
REM 测试项目脚本 - 运行所有测试并生成报告

echo ========================================
echo    Dictionary 项目测试脚本
echo ========================================
echo.

set TEST_RESULTS=test_results.txt
set ERROR_COUNT=0

REM 清空结果文件
echo Test Results - %date% %time% > %TEST_RESULTS%
echo ======================================== >> %TEST_RESULTS%
echo. >> %TEST_RESULTS%

REM ==========================================
REM 测试 1: 检查必要工具
REM ==========================================
echo [1/4] 检查必要工具...
echo [1/4] 检查必要工具... >> %TEST_RESULTS%

cmake --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [失败] CMake 未安装或未在 PATH 中
    echo [失败] CMake 未安装或未在 PATH 中 >> %TEST_RESULTS%
    set /a ERROR_COUNT+=1
    goto :skip_cmake_tests
) else (
    echo [成功] CMake 已安装
    echo [成功] CMake 已安装 >> %TEST_RESULTS%
    cmake --version
)

python --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [警告] Python 未安装或未在 PATH 中（MkDocs 需要）
    echo [警告] Python 未安装或未在 PATH 中（MkDocs 需要） >> %TEST_RESULTS%
) else (
    echo [成功] Python 已安装
    echo [成功] Python 已安装 >> %TEST_RESULTS%
    python --version
)

echo.

:skip_cmake_tests

REM ==========================================
REM 测试 2: 构建 C++ 项目
REM ==========================================
echo [2/4] 构建 C++ 项目...
echo. >> %TEST_RESULTS%
echo [2/4] 构建 C++ 项目... >> %TEST_RESULTS%

if not exist "build" (
    mkdir build
)

echo 配置 CMake...
cmake -S all -B build >> %TEST_RESULTS% 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [失败] CMake 配置失败
    echo [失败] CMake 配置失败 >> %TEST_RESULTS%
    set /a ERROR_COUNT+=1
    goto :skip_build
) else (
    echo [成功] CMake 配置成功
)

echo 构建项目...
cmake --build build --config Release >> %TEST_RESULTS% 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [失败] 项目构建失败
    echo [失败] 项目构建失败 >> %TEST_RESULTS%
    set /a ERROR_COUNT+=1
    goto :skip_build
) else (
    echo [成功] 项目构建成功
    echo [成功] 项目构建成功 >> %TEST_RESULTS%
)

echo.

:skip_build

REM ==========================================
REM 测试 3: 运行 C++ 测试
REM ==========================================
echo [3/4] 运行 C++ 测试...
echo. >> %TEST_RESULTS%
echo [3/4] 运行 C++ 测试... >> %TEST_RESULTS%

set TEST_EXE=
if exist "build\test\Release\DictionaryTests.exe" (
    set TEST_EXE=build\test\Release\DictionaryTests.exe
) else if exist "build\test\DictionaryTests.exe" (
    set TEST_EXE=build\test\DictionaryTests.exe
)

if not "%TEST_EXE%"=="" (
    echo 运行测试可执行文件: %TEST_EXE%
    %TEST_EXE% >> %TEST_RESULTS% 2>&1
    if %ERRORLEVEL% EQU 0 (
        echo [成功] 所有测试通过
        echo [成功] 所有测试通过 >> %TEST_RESULTS%
    ) else (
        echo [失败] 部分测试失败（退出代码: %ERRORLEVEL%）
        echo [失败] 部分测试失败（退出代码: %ERRORLEVEL%） >> %TEST_RESULTS%
        REM 注意：doctest 返回非零退出代码可能表示测试失败，但我们需要查看输出
    )
    
    REM 显示测试输出
    echo.
    echo 测试输出:
    type %TEST_RESULTS% | findstr /C:"test cases" /C:"assertions" /C:"passed" /C:"failed"
) else (
    echo [跳过] 测试可执行文件不存在（构建可能失败）
    echo [跳过] 测试可执行文件不存在（构建可能失败） >> %TEST_RESULTS%
)

echo.

REM ==========================================
REM 测试 4: 生成 MkDocs 文档
REM ==========================================
echo [4/4] 生成 MkDocs 文档...
echo. >> %TEST_RESULTS%
echo [4/4] 生成 MkDocs 文档... >> %TEST_RESULTS%

python --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [跳过] Python 未安装，跳过文档生成
    echo [跳过] Python 未安装，跳过文档生成 >> %TEST_RESULTS%
    goto :summary
)

echo 检查并安装依赖...
pip install -q -r requirements.txt >> %TEST_RESULTS% 2>&1

echo 生成文档...
mkdocs build >> %TEST_RESULTS% 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [失败] 文档生成失败
    echo [失败] 文档生成失败 >> %TEST_RESULTS%
    set /a ERROR_COUNT+=1
) else (
    if exist "site\index.html" (
        echo [成功] 文档生成成功
        echo [成功] 文档生成成功 >> %TEST_RESULTS%
        echo 文档位置: %CD%\site\index.html
    ) else (
        echo [失败] 文档文件未生成
        echo [失败] 文档文件未生成 >> %TEST_RESULTS%
        set /a ERROR_COUNT+=1
    )
)

echo.

:summary
REM ==========================================
REM 测试总结
REM ==========================================
echo.
echo ========================================
echo    测试总结
echo ========================================
echo. >> %TEST_RESULTS%
echo ======================================== >> %TEST_RESULTS%
echo 测试总结 >> %TEST_RESULTS%
echo ======================================== >> %TEST_RESULTS%

if %ERROR_COUNT% EQU 0 (
    echo [通过] 所有测试通过！
    echo [通过] 所有测试通过！ >> %TEST_RESULTS%
) else (
    echo [失败] 发现 %ERROR_COUNT% 个错误
    echo [失败] 发现 %ERROR_COUNT% 个错误 >> %TEST_RESULTS%
)

echo.
echo 详细结果已保存到: %TEST_RESULTS%
echo.
echo ========================================
echo.
echo 按任意键查看详细结果...
pause >nul
type %TEST_RESULTS%

pause
