#!/bin/bash

# Tony + Co Catering Website Deployment Script
echo "🚀 Deploying Tony + Co Catering Website..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not available. Please install Docker Compose."
    exit 1
fi

# Stop any existing container
echo "🛑 Stopping existing containers..."
docker-compose down 2>/dev/null || true

# Build and start the container
echo "🔨 Building and starting the website container..."
docker-compose up -d --build

# Check if container is running
if [ $? -eq 0 ]; then
    echo "✅ Website is now running!"
    echo ""
    echo "🌐 Local URL: http://localhost:8080"
    echo "📱 Mobile testing: http://[YOUR-IP]:8080"
    echo ""
    echo "To stop the container, run: docker-compose down"
    echo "To view logs, run: docker-compose logs -f"
    echo ""
    echo "🎉 Your client can now preview the website!"
else
    echo "❌ Failed to start the container. Check the logs for more information."
    docker-compose logs
    exit 1
fi
