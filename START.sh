#!/bin/bash

# CodeChain - Startup Script
# This script starts MongoDB, Backend (FastAPI), and Frontend (React)

set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MONGODB_DATA_DIR="/tmp/mongodb/data"
BACKEND_DIR="$PROJECT_ROOT/backend"
FRONTEND_DIR="$PROJECT_ROOT/frontend"

echo "=========================================="
echo "Starting CodeChain Development Environment"
echo "=========================================="

# Function to check if a port is in use
check_port() {
    lsof -i :$1 >/dev/null 2>&1
}

# 1. Start MongoDB
echo ""
echo "1. Starting MongoDB..."
if check_port 27017; then
    echo "   ✓ MongoDB is already running on port 27017"
else
    mkdir -p "$MONGODB_DATA_DIR"
    mongod --dbpath "$MONGODB_DATA_DIR" --bind_ip 127.0.0.1 --port 27017 > /tmp/mongodb.log 2>&1 &
    echo "   ✓ MongoDB started on port 27017"
    sleep 2
fi

# 2. Start Backend
echo ""
echo "2. Starting Backend (FastAPI)..."
if check_port 8000; then
    echo "   ✓ Backend is already running on port 8000"
else
    cd "$BACKEND_DIR"
    if [ ! -d "venv" ]; then
        echo "   Creating Python virtual environment..."
        python3 -m venv venv
        source venv/bin/activate
        echo "   Installing Python dependencies..."
        pip install -r requirements.txt
    else
        source venv/bin/activate
    fi
    
    uvicorn server:app --host 0.0.0.0 --port 8000 > /tmp/backend.log 2>&1 &
    echo "   ✓ Backend started on port 8000"
    sleep 3
fi

# 3. Start Frontend
echo ""
echo "3. Starting Frontend (React)..."
if check_port 3000; then
    echo "   ✓ Frontend is already running on port 3000"
else
    cd "$FRONTEND_DIR"
    if [ ! -d "node_modules" ]; then
        echo "   Installing Node.js dependencies..."
        yarn install
    fi
    
    yarn start > /tmp/frontend.log 2>&1 &
    echo "   ✓ Frontend is starting on port 3000..."
    echo "   ⏳ Webpack compilation in progress (check /tmp/frontend.log for details)..."
fi

echo ""
echo "=========================================="
echo "CodeChain Services Status"
echo "=========================================="
echo "✓ MongoDB:  http://localhost:27017"
echo "✓ Backend:  http://localhost:8000"
echo "✓ Frontend: http://localhost:3000"
echo ""
echo "API Documentation: http://localhost:8000/docs"
echo ""
echo "Logs:"
echo "  MongoDB:  /tmp/mongodb.log"
echo "  Backend:  /tmp/backend.log"
echo "  Frontend: /tmp/frontend.log"
echo ""
echo "To view logs in real-time:"
echo "  tail -f /tmp/backend.log"
echo "  tail -f /tmp/frontend.log"
echo ""
echo "To stop all services, run: ./STOP.sh"
echo "=========================================="
