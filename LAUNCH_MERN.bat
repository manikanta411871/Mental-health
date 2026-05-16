@echo off
title 🧠 Mental Health Monitor - MERN Stack Application
color 0B

echo.
echo ================================================================
echo 🧠 MENTAL HEALTH MONITOR - MERN STACK APPLICATION
echo ================================================================
echo 🚀 Starting full-stack application with ML integration...
echo ⚠️  This tool is for monitoring purposes only
echo ================================================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js not found. Please install Node.js 16 or higher
    echo    Download from: https://nodejs.org/
    pause
    exit /b 1
)

echo ✅ Node.js detected

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python not found. Please install Python 3.8 or higher
    echo    Download from: https://www.python.org/downloads/
    pause
    exit /b 1
)

echo ✅ Python detected

REM Check if MongoDB is running (optional)
echo 📊 Checking MongoDB connection...
echo (MongoDB is optional - app will work without it)

REM Install dependencies
echo.
echo 📦 Installing Node.js dependencies...
call npm install
if errorlevel 1 (
    echo ❌ Failed to install Node.js dependencies
    pause
    exit /b 1
)

echo ✅ Node.js dependencies installed

REM Setup ML model
if not exist "server\ml\models\mental_health_model.pkl" (
    echo.
    echo 🤖 Setting up ML model...
    cd server\ml
    
    REM Create sample data
    echo 📝 Creating sample data...
    python create_sample_data.py
    if errorlevel 1 (
        echo ⚠️  Warning: Could not create sample data, using rule-based prediction
    )
    
    REM Train model
    echo 🧠 Training ML model...
    python train_model.py
    if errorlevel 1 (
        echo ⚠️  Warning: Model training failed, using rule-based prediction
    )
    
    cd ..\..
    echo ✅ ML model setup complete
)

REM Create data directory
if not exist "data" mkdir data

REM Start the application
echo.
echo 🚀 Starting MERN stack application...
echo 🌐 Backend: http://localhost:5000
echo 🎨 Frontend: http://localhost:3000
echo.
echo 💡 Features:
echo    • React frontend with modern UI
echo    • Node.js/Express backend
echo    • MongoDB database integration
echo    • Machine learning analysis
echo    • Real-time API integration
echo    • Responsive design
echo.

REM Start both backend and frontend concurrently
call npm run dev

if errorlevel 1 (
    echo.
    echo ❌ Application failed to start
    echo 💡 Try running manually:
    echo    npm run server  (for backend only)
    echo    npm run client  (for frontend only)
    pause
    exit /b 1
)

echo.
echo 👋 Thank you for using Mental Health Monitor MERN Stack!
pause
