# 📝 دليل خطوة بخطوة - إعداد قاعدة البيانات

## ⚠️ مهم جداً: اتبع الخطوات بالترتيب!

---

## الخطوة 1️⃣: تشغيل Schema في Supabase

### لماذا هذه الخطوة مهمة؟
يجب إنشاء الجداول في قاعدة البيانات أولاً قبل إدراج أي بيانات.

### كيف؟

1. **افتح لوحة تحكم Supabase**
   ```
   https://edctjgocqdsyxieosruu.supabase.co
   ```

2. **اذهب إلى SQL Editor**
   - من القائمة الجانبية، اضغط على "SQL Editor"
   - أو اذهب مباشرة إلى: https://edctjgocqdsyxieosruu.supabase.co/project/_/sql

3. **افتح ملف Schema**
   - افتح ملف: `supabase_setup/01_schema.sql`
   - انسخ **كل** المحتوى (Ctrl+A ثم Ctrl+C)

4. **الصق في SQL Editor**
   - الصق المحتوى في SQL Editor
   - اضغط **Run** أو اضغط **F5**

5. **انتظر حتى ينتهي التنفيذ**
   - يجب أن ترى رسالة "Success" أو "Query executed successfully"
   - قد يستغرق 10-30 ثانية

### ✅ كيف أتأكد من النجاح؟

بعد تشغيل Schema، تحقق من:
- اذهب إلى **Table Editor** في Supabase
- يجب أن ترى الجداول التالية:
  - ✓ business_settings
  - ✓ customers
  - ✓ customer_accounts
  - ✓ transactions
  - ✓ message_logs
  - ✓ app_settings
  - ✓ subscription_status
  - ✓ audit_logs

---

## الخطوة 2️⃣: تثبيت Python (إذا لم يكن مثبت)

### تحقق من وجود Python:

```bash
python --version
```

إذا ظهرت رسالة خطأ، قم بتثبيت Python:

1. حمّل Python من: https://www.python.org/downloads/
2. اختر Python 3.8 أو أحدث
3. **مهم**: أثناء التثبيت، فعّل خيار "Add Python to PATH"
4. أعد تشغيل Command Prompt بعد التثبيت

---

## الخطوة 3️⃣: تثبيت المكتبات المطلوبة

```bash
cd C:\Users\MOHAMMED_PC\Desktop\mohammed\sanad_app\supabase_setup
pip install -r requirements.txt
```

### إذا واجهت مشكلة:

```bash
# جرب هذا الأمر
python -m pip install -r requirements.txt

# أو ثبت المكتبات يدوياً
pip install supabase==1.0.3
pip install python-dotenv==1.0.0
```

---

## الخطوة 4️⃣: تشغيل سكريبت Python

### الطريقة السهلة (Windows):

```bash
cd C:\Users\MOHAMMED_PC\Desktop\mohammed\sanad_app\supabase_setup
run_test_data.bat
```

### الطريقة اليدوية:

```bash
cd C:\Users\MOHAMMED_PC\Desktop\mohammed\sanad_app\supabase_setup
python generate_test_data.py
```

---

## ✅ النتيجة المتوقعة

إذا نجحت جميع الخطوات، ستظهر:

```
============================================================
🚀 بدء إنشاء البيانات التجريبية ورفعها إلى Supabase
============================================================

🔌 الاتصال بـ Supabase...
   ✓ تم الاتصال بنجاح

🔍 التحقق من وجود الجداول...
   ✓ الجدول business_settings موجود
   ✓ الجدول customers موجود
   ✓ الجدول customer_accounts موجود
   ✓ الجدول transactions موجود
   ✓ الجدول message_logs موجود
   ✓ الجدول app_settings موجود
   ✓ الجدول subscription_status موجود
   ✓ جميع الجداول موجودة

🗑️  حذف البيانات القديمة...
   ✓ تم حذف بيانات جدول message_logs
   ✓ تم حذف بيانات جدول transactions
   ✓ تم حذف بيانات جدول customer_accounts
   ✓ تم حذف بيانات جدول customers
   ✓ تم حذف بيانات جدول business_settings
   ✓ تم حذف بيانات جدول app_settings
   ✓ تم حذف بيانات جدول subscription_status

📊 إدراج إعدادات العمل...
   ✓ تم إدراج إعدادات العمل

⚙️  إدراج إعدادات التطبيق...
   ✓ تم إدراج إعدادات التطبيق

💳 إدراج حالة الاشتراك...
   ✓ تم إدراج حالة الاشتراك (Premium - 100 رسالة)

👥 إدراج العملاء...
   ✓ تم إدراج 5 عملاء

💰 إدراج حسابات العملاء...
   ✓ تم إدراج 8 حساب

📝 إدراج المعاملات...
   ✓ تم إدراج 5 معاملات

💬 إدراج سجل الرسائل...
   ✓ تم إدراج 2 رسائل

============================================================
✅ تم إنشاء ورفع جميع البيانات التجريبية بنجاح!
============================================================

📊 ملخص البيانات:
   • 5 عملاء
   • 8 حسابات
   • 5 معاملات
   • 2 رسائل
   • 1 إعدادات عمل
   • 1 إعدادات تطبيق
   • 1 حالة اشتراك
```

---

## ❌ الأخطاء الشائعة وحلولها

### خطأ: "Could not find the table"

**السبب**: لم يتم تشغيل Schema (الخطوة 1)

**الحل**: 
1. ارجع للخطوة 1
2. شغل ملف `01_schema.sql` في Supabase SQL Editor
3. تأكد من ظهور رسالة "Success"
4. ثم شغل السكريبت مرة أخرى

---

### خطأ: "Python is not recognized"

**السبب**: Python غير مثبت أو غير مضاف إلى PATH

**الحل**:
1. أعد تثبيت Python
2. فعّل خيار "Add Python to PATH" أثناء التثبيت
3. أعد تشغيل Command Prompt

---

### خطأ: "pip is not recognized"

**الحل**:
```bash
python -m pip install --upgrade pip
```

---

### خطأ: "Unable to connect to Supabase"

**السبب**: مشكلة في الاتصال أو بيانات الاتصال خاطئة

**الحل**:
1. تحقق من اتصال الإنترنت
2. تأكد من صحة SUPABASE_URL في ملف `generate_test_data.py`
3. تأكد من صحة SUPABASE_KEY (يجب أن يكون service_role)

---

### خطأ: "Permission denied" أو "RLS policy"

**السبب**: استخدام anon key بدلاً من service_role key

**الحل**:
1. افتح ملف `generate_test_data.py`
2. تأكد من أن SUPABASE_KEY هو service_role key:
   ```python
   SUPABASE_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVkY3RqZ29jcWRzeXhpZW9zcnV1Iiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc2NjkxMzgwNiwiZXhwIjoyMDgyNDg5ODA2fQ.8DkwglSD6uQcz4lxfffUno9b4G2Uvxm2Mz5hMw_QgG0"
   ```

---

## 🔄 إعادة تشغيل السكريبت

يمكنك تشغيل السكريبت عدة مرات بأمان:
- سيحذف البيانات القديمة تلقائياً
- سيدرج بيانات جديدة
- لن يؤثر على Schema أو الجداول

---

## 📞 المساعدة

إذا واجهت أي مشكلة أخرى:
1. تأكد من اتباع الخطوات بالترتيب
2. راجع رسائل الخطأ بعناية
3. تحقق من ملف `PYTHON_SETUP_README.md` للمزيد من التفاصيل

---

**ملاحظة**: يجب تشغيل الخطوة 1 (Schema) مرة واحدة فقط. بعد ذلك يمكنك تشغيل السكريبت (الخطوة 4) عدة مرات.
