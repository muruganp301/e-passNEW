#!/bin/bash
# E-Pass Management System - Quick Start Script

echo "======================================"
echo "E-Pass Management System - Setup"
echo "======================================"
echo ""

# Check Node.js installation
echo "1. Checking Node.js installation..."
if ! command -v node &> /dev/null; then
    echo "   ❌ Node.js not found. Please install Node.js from https://nodejs.org/"
    exit 1
else
    echo "   ✅ Node.js found: $(node --version)"
fi

echo ""

# Check npm installation
echo "2. Checking npm installation..."
if ! command -v npm &> /dev/null; then
    echo "   ❌ npm not found."
    exit 1
else
    echo "   ✅ npm found: $(npm --version)"
fi

echo ""

# Install dependencies
echo "3. Installing dependencies..."
npm install
if [ $? -eq 0 ]; then
    echo "   ✅ Dependencies installed"
else
    echo "   ❌ Failed to install dependencies"
    exit 1
fi

echo ""

# Check if database directory exists
echo "4. Creating database directory..."
mkdir -p database
echo "   ✅ Database directory ready"

echo ""

# Start server
echo "5. Starting server..."
echo "======================================"
echo "✅ Setup complete!"
echo "======================================"
echo ""
echo "Starting E-Pass Management System..."
echo "Server will run on: http://localhost:3000"
echo ""
echo "Default Admin Credentials:"
echo "  Username: admin"
echo "  Password: admin123"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

npm start
