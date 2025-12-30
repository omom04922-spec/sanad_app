#!/bin/bash
# سكريبت Linux/Mac لتشغيل إنشاء البيانات التجريبية
# Linux/Mac script to run test data generation

echo "========================================"
echo "SANAD - Test Data Generator"
echo "========================================"
echo ""

# التحقق من وجود Python
if ! command -v python3 &> /dev/null; then
    echo "[ERROR] Python 3 is not installed"
    echo "Please install Python 3.8 or higher"
    exit 1
fi

echo "[INFO] Python found: $(python3 --version)"
echo ""

# التحقق من وجود pip
if ! command -v pip3 &> /dev/null; then
    echo "[ERROR] pip3 is not installed"
    exit 1
fi

echo "[INFO] pip found: $(pip3 --version)"
echo ""

# تثبيت المكتبات المطلوبة
echo "[INFO] Installing required packages..."
pip3 install -r requirements.txt

if [ $? -ne 0 ]; then
    echo "[ERROR] Failed to install packages"
    exit 1
fi

echo ""
echo "[INFO] Packages installed successfully"
echo ""

# تشغيل السكريبت
echo "[INFO] Running test data generator..."
echo ""
python3 generate_test_data.py

if [ $? -ne 0 ]; then
    echo ""
    echo "[ERROR] Script failed"
    exit 1
fi

echo ""
echo "========================================"
echo "[SUCCESS] Test data generated successfully!"
echo "========================================"
echo ""
