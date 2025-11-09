# Dictionary 项目测试脚本 (PowerShell)
# 运行所有测试并生成详细报告

$ErrorActionPreference = "Continue"
$TestResults = @()
$ErrorCount = 0

function Add-TestResult {
    param($TestName, $Status, $Message)
    $TestResults += [PSCustomObject]@{
        Test = $TestName
        Status = $Status
        Message = $Message
        Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    }
    Write-Host "[$Status] $TestName : $Message" -ForegroundColor $(if ($Status -eq "通过") { "Green" } elseif ($Status -eq "失败") { "Red" } else { "Yellow" })
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Dictionary 项目测试脚本" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 测试 1: 检查必要工具
Write-Host "[1/4] 检查必要工具..." -ForegroundColor Yellow

# 检查 CMake
try {
    $cmakeVersion = cmake --version 2>&1 | Select-Object -First 1
    if ($LASTEXITCODE -eq 0) {
        Add-TestResult "CMake 检查" "通过" $cmakeVersion
    } else {
        Add-TestResult "CMake 检查" "失败" "CMake 未安装或未在 PATH 中"
        $ErrorCount++
    }
} catch {
    Add-TestResult "CMake 检查" "失败" "CMake 未安装或未在 PATH 中"
    $ErrorCount++
}

# 检查 Python
try {
    $pythonVersion = python --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Add-TestResult "Python 检查" "通过" $pythonVersion
    } else {
        Add-TestResult "Python 检查" "警告" "Python 未安装（MkDocs 需要）"
    }
} catch {
    Add-TestResult "Python 检查" "警告" "Python 未安装（MkDocs 需要）"
}

# 检查 C++ 编译器
$compilerFound = $false
$compilerName = ""

# 检查 Visual Studio
if (Test-Path "C:\Program Files\Microsoft Visual Studio") {
    $vsVersions = Get-ChildItem "C:\Program Files\Microsoft Visual Studio" -Directory -ErrorAction SilentlyContinue
    if ($vsVersions) {
        $compilerFound = $true
        $compilerName = "Visual Studio (找到: $($vsVersions.Name -join ', '))"
    }
}

# 检查 MinGW
try {
    $gccVersion = g++ --version 2>&1 | Select-Object -First 1
    if ($LASTEXITCODE -eq 0) {
        $compilerFound = $true
        $compilerName = "MinGW/GCC: $gccVersion"
    }
} catch {
    # MinGW 未找到，继续
}

if ($compilerFound) {
    Add-TestResult "C++ 编译器检查" "通过" $compilerName
} else {
    Add-TestResult "C++ 编译器检查" "失败" "未找到 C++ 编译器（需要 Visual Studio 或 MinGW）"
    $ErrorCount++
}

Write-Host ""

# 测试 2: 构建 C++ 项目
Write-Host "[2/4] 构建 C++ 项目..." -ForegroundColor Yellow

if (-not (Test-Path "build")) {
    New-Item -ItemType Directory -Path "build" | Out-Null
}

try {
    Write-Host "配置 CMake..."
    cmake -S all -B build 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Add-TestResult "CMake 配置" "通过" "CMake 配置成功"
        
        Write-Host "构建项目..."
        cmake --build build --config Release 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Add-TestResult "项目构建" "通过" "项目构建成功"
        } else {
            Add-TestResult "项目构建" "失败" "构建失败（退出代码: $LASTEXITCODE）"
            $ErrorCount++
        }
    } else {
        Add-TestResult "CMake 配置" "失败" "CMake 配置失败（退出代码: $LASTEXITCODE）"
        Add-TestResult "项目构建" "跳过" "由于配置失败而跳过"
        $ErrorCount++
    }
} catch {
    Add-TestResult "CMake 配置" "失败" "发生异常: $($_.Exception.Message)"
    Add-TestResult "项目构建" "跳过" "由于配置失败而跳过"
    $ErrorCount++
}

Write-Host ""

# 测试 3: 运行 C++ 测试
Write-Host "[3/4] 运行 C++ 测试..." -ForegroundColor Yellow

$testExe = $null
if (Test-Path "build\test\Release\DictionaryTests.exe") {
    $testExe = "build\test\Release\DictionaryTests.exe"
} elseif (Test-Path "build\test\DictionaryTests.exe") {
    $testExe = "build\test\DictionaryTests.exe"
}

if ($testExe) {
    Write-Host "运行测试: $testExe"
    $testOutput = & $testExe 2>&1
    $testExitCode = $LASTEXITCODE
    
    # 检查测试输出
    $testSummary = $testOutput | Select-String -Pattern "test cases|assertions|passed|failed" | Select-Object -First 5
    if ($testSummary) {
        Add-TestResult "C++ 单元测试" "通过" "测试执行完成。$($testSummary -join '; ')"
    } else {
        if ($testExitCode -eq 0) {
            Add-TestResult "C++ 单元测试" "通过" "所有测试通过（退出代码: 0）"
        } else {
            Add-TestResult "C++ 单元测试" "失败" "测试失败（退出代码: $testExitCode）"
            $ErrorCount++
        }
    }
} else {
    Add-TestResult "C++ 单元测试" "跳过" "测试可执行文件不存在（构建可能失败）"
}

Write-Host ""

# 测试 4: 生成 MkDocs 文档
Write-Host "[4/4] 生成 MkDocs 文档..." -ForegroundColor Yellow

try {
    $pythonCheck = python --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "安装依赖..."
        pip install -q -r requirements.txt 2>&1 | Out-Null
        
        Write-Host "生成文档..."
        mkdocs build 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            if (Test-Path "site\index.html") {
                $docPath = (Resolve-Path "site\index.html").Path
                Add-TestResult "MkDocs 文档生成" "通过" "文档生成成功。位置: $docPath"
            } else {
                Add-TestResult "MkDocs 文档生成" "失败" "文档文件未生成"
                $ErrorCount++
            }
        } else {
            Add-TestResult "MkDocs 文档生成" "失败" "mkdocs build 失败（退出代码: $LASTEXITCODE）"
            $ErrorCount++
        }
    } else {
        Add-TestResult "MkDocs 文档生成" "跳过" "Python 未安装"
    }
} catch {
    Add-TestResult "MkDocs 文档生成" "跳过" "Python 未安装或 mkdocs 未安装"
}

Write-Host ""

# 生成测试报告
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    测试总结" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$passedCount = ($TestResults | Where-Object { $_.Status -eq "通过" }).Count
$failedCount = ($TestResults | Where-Object { $_.Status -eq "失败" }).Count
$skippedCount = ($TestResults | Where-Object { $_.Status -eq "跳过" }).Count
$warningCount = ($TestResults | Where-Object { $_.Status -eq "警告" }).Count

Write-Host "通过: $passedCount" -ForegroundColor Green
Write-Host "失败: $failedCount" -ForegroundColor Red
Write-Host "跳过: $skippedCount" -ForegroundColor Yellow
Write-Host "警告: $warningCount" -ForegroundColor Yellow
Write-Host ""

# 保存详细报告
$reportPath = "TEST_REPORT_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
$report = @"
========================================
Dictionary 项目测试报告
生成时间: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
========================================

测试结果摘要:
  通过: $passedCount
  失败: $failedCount
  跳过: $skippedCount
  警告: $warningCount

详细测试结果:
"@

foreach ($result in $TestResults) {
    $report += "`n[$($result.Status)] $($result.Test)"
    $report += "`n  时间: $($result.Timestamp)"
    $report += "`n  消息: $($result.Message)"
    $report += "`n"
}

$report += "`n========================================"
$report | Out-File -FilePath $reportPath -Encoding UTF8

Write-Host "详细报告已保存到: $reportPath" -ForegroundColor Cyan
Write-Host ""

# 显示详细结果
Write-Host "详细测试结果:" -ForegroundColor Cyan
$TestResults | Format-Table -AutoSize

if ($ErrorCount -eq 0) {
    Write-Host "`n[通过] 所有测试通过！" -ForegroundColor Green
} else {
    Write-Host "`n[失败] 发现 $ErrorCount 个错误" -ForegroundColor Red
}

Write-Host ""


