@echo off
REM Build script for Dictionary project on Windows

echo === Dictionary Project Build Script ===
echo.

REM Check if build directory exists, create if not
if not exist "build" (
    mkdir build
    echo Created build directory: build
)

REM Build all targets
echo Configuring CMake...
cmake -S all -B build

if %ERRORLEVEL% NEQ 0 (
    echo CMake configuration failed!
    exit /b %ERRORLEVEL%
)

echo.
echo Building project...
cmake --build build --config Release

if %ERRORLEVEL% NEQ 0 (
    echo Build failed!
    exit /b %ERRORLEVEL%
)

echo.
echo === Build completed successfully! ===
echo.
echo Run tests:
echo   cd build && ctest --output-on-failure
echo.
echo Run standalone example:
echo   build\standalone\Release\Dictionary.exe --example
echo.

pause


