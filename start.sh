#!/bin/bash

# TechNova University - Startup Script

echo "=========================================="
echo "  TECHNOVA UNIVERSITY"
echo "  Student Management System"
echo "=========================================="
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is not installed"
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "Error: Node.js is not installed"
    exit 1
fi

echo "Starting backend server..."
cd backend
python3 run.py &
BACKEND_PID=$!
cd ..

echo "Backend started with PID: $BACKEND_PID"
echo "Backend URL: http://localhost:5000"
echo ""

# Wait for backend to start
echo "Waiting for backend to initialize..."
sleep 3

echo "Starting frontend server..."
npm run dev &
FRONTEND_PID=$!

echo "Frontend started with PID: $FRONTEND_PID"
echo "Frontend URL: http://localhost:5173"
echo ""
echo "=========================================="
echo "  SERVERS ARE RUNNING!"
echo "=========================================="
echo ""
echo "Press Ctrl+C to stop all servers"
echo ""

# Function to cleanup on exit
cleanup() {
    echo ""
    echo "Stopping servers..."
    kill $BACKEND_PID 2>/dev/null
    kill $FRONTEND_PID 2>/dev/null
    echo "Servers stopped."
    exit 0
}

# Set trap to cleanup on SIGINT (Ctrl+C)
trap cleanup SIGINT

# Wait for both processes
wait
