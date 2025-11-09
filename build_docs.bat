@echo off
REM 生成 MkDocs 文档的批处理脚本

echo Installing/updating dependencies...
pip install -r requirements.txt

echo.
echo Building documentation...
mkdocs build

echo.
echo Documentation built successfully!
echo Output directory: site/
echo.
echo To view the documentation, you can:
echo   1. Run: open_docs.bat
echo   2. Or manually open: site\index.html
echo   3. Or use development server: serve_docs.bat
echo.
pause

