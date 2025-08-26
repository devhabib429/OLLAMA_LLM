#!/bin/bash

# Ollama Docker Deployment Setup Script
echo "🚀 Setting up Ollama with Web UI..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    echo "📖 Guide: https://docs.docker.com/engine/install/"
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose."
    echo "📖 Guide: https://docs.docker.com/compose/install/"
    exit 1
fi

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file from .env.example..."
    cp .env.example .env
    echo "✅ .env file created. Edit it if you need custom configuration."
fi

# Start the containers
echo "🐳 Starting Ollama and Web UI containers..."
docker-compose up -d

# Wait for containers to initialize
echo "⏳ Waiting for services to start..."
sleep 10

# Check if containers are running
if docker ps | grep -q "ollama"; then
    echo "✅ Ollama container is running"
else
    echo "❌ Ollama container failed to start"
fi

if docker ps | grep -q "ollama-webui"; then
    echo "✅ Web UI container is running"
else
    echo "❌ Web UI container failed to start"
fi

echo ""
echo "🎉 Deployment completed successfully!"
echo ""
echo "🌐 Access points:"
echo "   - Web UI: http://localhost:3001"
echo "   - Ollama API: http://localhost:11434"
echo ""
echo "⚡ Quick commands:"
echo "   - View logs: docker-compose logs"
echo "   - Stop: docker-compose down"
echo "   - Restart: docker-compose restart"
echo ""
echo "📖 Check README.md for more information and API examples"
