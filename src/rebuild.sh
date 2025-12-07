#!/bin/bash

# 🛠️ Nupi.id - Clean Rebuild Script
# Fixes build errors and rebuilds the application

echo "🚀 Nupi.id - Clean Rebuild Script"
echo "=================================="
echo ""

# Step 1: Clean all build artifacts
echo "📦 Step 1: Cleaning build artifacts..."
rm -rf node_modules
rm -rf dist
rm -rf .vite
rm -f package-lock.json
echo "✅ Clean complete"
echo ""

# Step 2: Install dependencies
echo "📥 Step 2: Installing dependencies..."
npm install
if [ $? -ne 0 ]; then
    echo "❌ NPM install failed!"
    exit 1
fi
echo "✅ Dependencies installed"
echo ""

# Step 3: Type check
echo "🔍 Step 3: Running TypeScript type check..."
npm run type-check
if [ $? -ne 0 ]; then
    echo "⚠️  Type check found issues (continuing...)"
else
    echo "✅ Type check passed"
fi
echo ""

# Step 4: Build
echo "🏗️  Step 4: Building application..."
npm run build
if [ $? -ne 0 ]; then
    echo "❌ Build failed!"
    exit 1
fi
echo "✅ Build complete"
echo ""

# Success
echo "=================================="
echo "✨ REBUILD COMPLETE!"
echo "=================================="
echo ""
echo "Next steps:"
echo "1. Run: npm run preview  (to test build)"
echo "2. Run: npm run dev      (to start dev server)"
echo "3. Deploy to production!"
echo ""
