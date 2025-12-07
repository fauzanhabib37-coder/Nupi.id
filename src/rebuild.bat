@echo off
REM Nupi.id - Clean Rebuild Script (Windows)
REM Fixes build errors and rebuilds the application

echo.
echo ========================================
echo  Nupi.id - Clean Rebuild Script
echo ========================================
echo.

REM Step 1: Clean all build artifacts
echo [Step 1] Cleaning build artifacts...
if exist node_modules rmdir /s /q node_modules
if exist dist rmdir /s /q dist
if exist .vite rmdir /s /q .vite
if exist package-lock.json del /f /q package-lock.json
echo [OK] Clean complete
echo.

REM Step 2: Install dependencies
echo [Step 2] Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo [ERROR] NPM install failed!
    exit /b 1
)
echo [OK] Dependencies installed
echo.

REM Step 3: Type check
echo [Step 3] Running TypeScript type check...
call npm run type-check
if %errorlevel% neq 0 (
    echo [WARNING] Type check found issues (continuing...)
) else (
    echo [OK] Type check passed
)
echo.

REM Step 4: Build
echo [Step 4] Building application...
call npm run build
if %errorlevel% neq 0 (
    echo [ERROR] Build failed!
    exit /b 1
)
echo [OK] Build complete
echo.

REM Success
echo ========================================
echo  REBUILD COMPLETE!
echo ========================================
echo.
echo Next steps:
echo 1. Run: npm run preview  (to test build)
echo 2. Run: npm run dev      (to start dev server)
echo 3. Deploy to production!
echo.
pause
