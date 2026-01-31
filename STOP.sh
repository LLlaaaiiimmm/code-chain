#!/bin/bash

# CodeChain - Stop Script
# This script stops MongoDB, Backend, and Frontend services

echo "=========================================="
echo "Stopping CodeChain Services"
echo "=========================================="

# Stop Frontend (Node/Yarn processes)
echo "Stopping Frontend..."
pkill -f "yarn start" 2>/dev/null || true
pkill -f "craco start" 2>/dev/null || true
pkill -f "react-scripts start" 2>/dev/null || true
echo "  ✓ Frontend stopped"

# Stop Backend (uvicorn)
echo "Stopping Backend..."
pkill -f "uvicorn server:app" 2>/dev/null || true
echo "  ✓ Backend stopped"

# Stop MongoDB
echo "Stopping MongoDB..."
pkill -f "mongod --dbpath" 2>/dev/null || true
echo "  ✓ MongoDB stopped"

echo ""
echo "All services stopped successfully!"
echo "=========================================="
