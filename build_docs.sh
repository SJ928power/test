#!/bin/bash
# 生成 MkDocs 文档的 shell 脚本

echo "Installing/updating dependencies..."
pip install -r requirements.txt

echo ""
echo "Building documentation..."
mkdocs build

echo ""
echo "Documentation built successfully!"
echo "Output directory: site/"
echo ""
echo "To serve the documentation locally, run:"
echo "  mkdocs serve"
echo ""
echo "To view the documentation, open site/index.html in your browser."



