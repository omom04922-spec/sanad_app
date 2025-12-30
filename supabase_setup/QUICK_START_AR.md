# 🚀 دليل البدء السريع - إنشاء البيانات التجريبية

## الطريقة السهلة (3 خطوات فقط!)

### الخطوة 1️⃣: تثبيت Python

إذا لم يكن Python مثبت على جهازك:
- قم بتحميله من: https://www.python.org/downloads/
- اختر Python 3.8 أو أحدث
- **مهم**: أثناء التثبيت، فعّل خيار "Add Python to PATH"

### الخطوة 2️⃣: تشغيل ملف Schema

1. افتح لوحة تحكم Supabase: https://edctjgocqdsyxieosruu.supabase.co
2. اذهب إلى **SQL Editor**
3. افتح ملف `01_schema.sql` من مجلد `supabase_setup`
4. انسخ كل المحتوى والصقه في SQL Editor
5. اضغط **Run** أو **F5**

### الخطوة 3️⃣: تشغيل سكريبت Python

#### على Windows:
```bash
# افتح Command Prompt أو PowerShell
cd C:\Users\MOHAMMED_PC\Desktop\mohammed\sanad_app\supabase_setup
run_test_data.bat
```

#### على Linux/Mac:
```bash
cd ~/path/to/sanad_app/supabase_setup
chmod +x run_test_data.sh
./run_test_data.sh
```

## ✅ النتيجة المتوقعة

بعد تشغيل السكريبت، ستظهر رسالة:

```
========================================
✅ تم إنشاء ورفع جميع البيانات التجريبية بنجاح!
========================================

📊 ملخص البيانات:
   • 5 عملاء
   • 8 حسابات
   • 5 معاملات
   • 2 رسائل
   • 1 إعدادات عمل
   • 1 إعدادات تطبيق
   • 1 حالة اشتراك
```

## 🎯 التحقق من البيانات

### من لوحة تحكم Supabase:
1. افتح https://edctjgocqdsyxieosruu.supabase.co
2. اذهب إلى **Table Editor**
3. افتح جدول `customers` - يجب أن ترى 5 عملاء
4. افتح جدول `transactions` - يجب أن ترى 5 معاملات

### من التطبيق:
1. شغل التطبيق على الهاتف: `flutter run`
2. افتح شاشة العملاء
3. يجب أن ترى قائمة بـ 5 عملاء مع أرصدتهم

## ❓ حل المشاكل الشائعة

### مشكلة: "Python is not recognized"
**الحل**: أعد تثبيت Python وتأكد من تفعيل "Add to PATH"

### مشكلة: "pip is not recognized"
**الحل**: 
```bash
python -m pip install --upgrade pip
```

### مشكلة: "Unable to connect to Supabase"
**الحل**: تحقق من:
- اتصال الإنترنت
- بيانات الاتصال في ملف `generate_test_data.py`

### مشكلة: "Permission denied"
**الحل**: تأكد من استخدام `service_role` key في السكريبت

### مشكلة: "Table does not exist"
**الحل**: شغل ملف `01_schema.sql` أولاً في Supabase SQL Editor

## 📞 المساعدة

إذا واجهت أي مشكلة:
1. راجع ملف `PYTHON_SETUP_README.md` للتفاصيل الكاملة
2. تحقق من أن جميع الخطوات تمت بالترتيب
3. تأكد من تشغيل Schema قبل السكريبت

## 🔄 إعادة تشغيل السكريبت

يمكنك تشغيل السكريبت عدة مرات بأمان:
- سيحذف البيانات القديمة تلقائياً
- سيدرج بيانات جديدة
- لن يؤثر على Schema أو الجداول

---

**ملاحظة**: السكريبت يستخدم معرف مستخدم تجريبي. إذا أردت استخدام مستخدم حقيقي، عدّل `TEST_USER_ID` في ملف `generate_test_data.py`.
