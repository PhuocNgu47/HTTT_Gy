#!/bin/bash

# Script to start both Frontend and Backend for testing

echo "🚀 Starting XDHTTT Project - Frontend & Backend Integration Test"
echo "================================================================"

# Check if we're in the right directory
if [ ! -d "FE_web" ] || [ ! -d "BE_webb" ]; then
    echo "❌ Error: Please run this script from the project root directory"
    echo "   Expected structure:"
    echo "   ├── FE_web/"
    echo "   ├── BE_webb/"
    echo "   └── start-dev.sh"
    exit 1
fi

# Function to check if port is in use
check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null ; then
        echo "⚠️  Port $1 is already in use"
        return 1
    else
        echo "✅ Port $1 is available"
        return 0
    fi
}

# Check ports
echo "🔍 Checking ports..."
check_port 3000  # Backend
check_port 5173  # Frontend

# Start Backend
echo ""
echo "🔧 Starting Backend (NestJS)..."
cd BE_webb/XDHTTT_Project_Backend

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing Backend dependencies..."
    npm install
fi

# Start backend in background
echo "🚀 Starting Backend on port 3000..."
npm run start:dev > ../../backend.log 2>&1 &
BACKEND_PID=$!

# Wait a bit for backend to start
echo "⏳ Waiting for Backend to start..."
sleep 5

# Check if backend is running
if curl -s http://localhost:3000/api > /dev/null; then
    echo "✅ Backend is running on http://localhost:3000"
else
    echo "❌ Backend failed to start. Check backend.log for details"
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi

# Go back to root and start Frontend
cd ../..

echo ""
echo "🎨 Starting Frontend (React + Vite)..."
cd FE_web

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing Frontend dependencies..."
    npm install
fi

# Start frontend
echo "🚀 Starting Frontend on port 5173..."
npm run dev > ../frontend.log 2>&1 &
FRONTEND_PID=$!

# Wait a bit for frontend to start
echo "⏳ Waiting for Frontend to start..."
sleep 3

echo ""
echo "🎉 Both services are starting!"
echo "================================================================"
echo "📊 Backend API:  http://localhost:3000/api"
echo "🎨 Frontend:     http://localhost:5173"
echo "📚 API Docs:     http://localhost:3000/api (Swagger)"
echo "================================================================"
echo ""
echo "📝 Logs:"
echo "   Backend:  tail -f backend.log"
echo "   Frontend: tail -f frontend.log"
echo ""
echo "🛑 To stop both services:"
echo "   kill $BACKEND_PID $FRONTEND_PID"
echo ""

# Keep script running
echo "Press Ctrl+C to stop both services..."
trap "echo '🛑 Stopping services...'; kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" INT

# Wait for user to stop
wait
