@echo off
REM سكريبت Windows لتشغيل إنشاء البيانات التجريبية
REM Windows script to run test data generation

echo ========================================
echo SANAD - Test Data Generator
echo ========================================
echo.

REM التحقق من وجود Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH
    echo Please install Python 3.8 or higher from https://www.python.org/
    pause
    exit /b 1
)

echo [INFO] Python found
echo.

REM التحقق من وجود pip
pip --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] pip is not installed
    pause
    exit /b 1
)

echo [INFO] pip found
echo.

REM تثبيت المكتبات المطلوبة
echo [INFO] Installing required packages...
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Failed to install packages
    pause
    exit /b 1
)

echo.
echo [INFO] Packages installed successfully
echo.

REM تشغيل السكريبت
echo [INFO] Running test data generator...
echo.
python upload_simple.py

if errorlevel 1 (
    echo.
    echo [ERROR] Script failed
    pause
    exit /b 1
)

echo.
echo ========================================
echo [SUCCESS] Test data generated successfully!
echo ========================================
echo.
pause
