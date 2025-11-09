#!/bin/bash
# 打开生成的静态网页

if [ ! -f "site/index.html" ]; then
    echo "Error: Documentation not found!"
    echo ""
    echo "Please build the documentation first by running:"
    echo "  ./build_docs.sh"
    echo ""
    exit 1
fi

echo "Opening documentation in default browser..."
echo ""
echo "Documentation location: $(pwd)/site/index.html"
echo ""

# 在默认浏览器中打开
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    open "site/index.html"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    xdg-open "site/index.html"
else
    echo "Please open site/index.html manually in your browser."
fi

echo "Documentation opened in your default browser."



