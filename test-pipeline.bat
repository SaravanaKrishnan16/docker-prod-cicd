@echo off
REM CI/CD Pipeline Local Test Script for Windows
REM This script simulates the exact GitHub Actions workflow locally

echo 🚀 Starting CI/CD Pipeline Local Test...
echo ========================================

REM Test Frontend Pipeline
echo.
echo 📱 TESTING FRONTEND PIPELINE
echo ----------------------------

cd frontend

echo Step 1: Installing dependencies...
call npm install --legacy-peer-deps
if %errorlevel% neq 0 (
    echo ❌ Frontend dependency installation failed
    exit /b 1
)

echo Step 2: Format check...
call npm run format:check
if %errorlevel% neq 0 (
    echo ❌ Frontend format check failed
    exit /b 1
)

echo Step 3: Linting...
call npm run lint -- --max-warnings 200
if %errorlevel% neq 0 (
    echo ❌ Frontend linting failed
    exit /b 1
)

echo Step 4: Building...
call npm run build
if %errorlevel% neq 0 (
    echo ❌ Frontend build failed
    exit /b 1
)

echo ✅ Frontend pipeline test PASSED!

REM Test Backend Pipeline
echo.
echo 🔧 TESTING BACKEND PIPELINE
echo ---------------------------

cd ..\backend

echo Step 1: Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ❌ Backend dependency installation failed
    exit /b 1
)

echo Step 2: Format check...
call npm run format:check
if %errorlevel% neq 0 (
    echo ❌ Backend format check failed
    exit /b 1
)

echo Step 3: Linting...
call npm run lint -- --max-warnings 200
if %errorlevel% neq 0 (
    echo ❌ Backend linting failed
    exit /b 1
)

echo Step 4: Building...
call npm run build
if %errorlevel% neq 0 (
    echo ❌ Backend build failed
    exit /b 1
)

echo ✅ Backend pipeline test PASSED!

echo.
echo 🎉 ALL PIPELINE TESTS PASSED!
echo =============================
echo Your CI/CD pipeline is ready for GitHub Actions!

cd ..