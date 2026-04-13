#!/bin/bash
# CI/CD Pipeline Local Test Script
# This script simulates the exact GitHub Actions workflow locally

echo "🚀 Starting CI/CD Pipeline Local Test..."
echo "========================================"

# Test Frontend Pipeline
echo ""
echo "📱 TESTING FRONTEND PIPELINE"
echo "----------------------------"

cd frontend

echo "Step 1: Installing dependencies..."
npm install --legacy-peer-deps
if [ $? -ne 0 ]; then
    echo "❌ Frontend dependency installation failed"
    exit 1
fi

echo "Step 2: Format check..."
npm run format:check
if [ $? -ne 0 ]; then
    echo "❌ Frontend format check failed"
    exit 1
fi

echo "Step 3: Linting..."
npm run lint -- --max-warnings 200
if [ $? -ne 0 ]; then
    echo "❌ Frontend linting failed"
    exit 1
fi

echo "Step 4: Building..."
npm run build
if [ $? -ne 0 ]; then
    echo "❌ Frontend build failed"
    exit 1
fi

echo "✅ Frontend pipeline test PASSED!"

# Test Backend Pipeline
echo ""
echo "🔧 TESTING BACKEND PIPELINE"
echo "---------------------------"

cd ../backend

echo "Step 1: Installing dependencies..."
npm install
if [ $? -ne 0 ]; then
    echo "❌ Backend dependency installation failed"
    exit 1
fi

echo "Step 2: Format check..."
npm run format:check
if [ $? -ne 0 ]; then
    echo "❌ Backend format check failed"
    exit 1
fi

echo "Step 3: Linting..."
npm run lint -- --max-warnings 200
if [ $? -ne 0 ]; then
    echo "❌ Backend linting failed"
    exit 1
fi

echo "Step 4: Building..."
npm run build
if [ $? -ne 0 ]; then
    echo "❌ Backend build failed"
    exit 1
fi

echo "✅ Backend pipeline test PASSED!"

echo ""
echo "🎉 ALL PIPELINE TESTS PASSED!"
echo "============================="
echo "Your CI/CD pipeline is ready for GitHub Actions!"