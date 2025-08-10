#!/bin/bash

echo "🚀 Starting Tony + Co Catering Website Preview..."
echo "=" * 50

# Check if Python 3 is available
if command -v python3 &> /dev/null; then
    echo "✅ Using Python 3 web server (recommended for preview)"
    python3 serve.py
elif command -v python &> /dev/null; then
    echo "✅ Using Python web server"
    python serve.py
elif command -v docker-compose &> /dev/null || docker compose version &> /dev/null 2>&1; then
    echo "✅ Using Docker container"
    ./deploy.sh
else
    echo "❌ No suitable web server found."
    echo ""
    echo "Please install one of the following:"
    echo "  • Python 3 (recommended): https://python.org"
    echo "  • Docker: https://docker.com"
    echo ""
    echo "Then run this script again."
    exit 1
fi
