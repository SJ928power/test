@echo off
REM 打开生成的静态网页

if not exist "site\index.html" (
    echo Error: Documentation not found!
    echo.
    echo Please build the documentation first by running:
    echo   build_docs.bat
    echo.
    pause
    exit /b 1
)

echo Opening documentation in default browser...
echo.
echo Documentation location: %CD%\site\index.html
echo.

REM 在默认浏览器中打开
start "" "site\index.html"

echo Documentation opened in your default browser.
pause



