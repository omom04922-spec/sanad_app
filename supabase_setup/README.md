# إعداد قاعدة بيانات Supabase لتطبيق سند

## 📋 الملفات

1. **01_schema.sql** - هيكل قاعدة البيانات الكامل
2. **02_test_data.sql** - بيانات تجريبية (SQL)
3. **03_test_connection.dart** - اختبار الاتصال
4. **generate_test_data.py** - سكريبت Python لإنشاء بيانات تجريبية ورفعها تلقائياً ⭐ جديد
5. **requirements.txt** - مكتبات Python المطلوبة
6. **run_test_data.bat** - سكريبت تشغيل تلقائي (Windows)
7. **run_test_data.sh** - سكريبت تشغيل تلقائي (Linux/Mac)
8. **PYTHON_SETUP_README.md** - دليل استخدام سكريبت Python

## 🚀 خطوات الإعداد

### 1. إنشاء الجداول

1. افتح لوحة تحكم Supabase: https://edctjgocqdsyxieosruu.supabase.co
2. اذهب إلى **SQL Editor**
3. انسخ محتوى ملف `01_schema.sql`
4. الصق في المحرر واضغط **Run**

### 2. إضافة البيانات التجريبية

#### الطريقة الأولى: باستخدام Python (موصى بها) ⭐

```bash
# Windows
cd supabase_setup
run_test_data.bat

# Linux/Mac
cd supabase_setup
chmod +x run_test_data.sh
./run_test_data.sh
```

أو يدوياً:
```bash
pip install -r requirements.txt
python generate_test_data.py
```

#### الطريقة الثانية: باستخدام SQL

1. سجل دخول أو أنشئ مستخدم جديد
2. احصل على `user_id` من جدول `auth.users`
3. افتح ملف `02_test_data.sql`
4. استبدل `'YOUR_USER_ID'` بـ user_id الحقيقي
5. الصق في SQL Editor واضغط **Run**

### 3. اختبار الاتصال

```bash
dart supabase_setup/03_test_connection.dart
```

## 📊 الجداول المنشأة

- `business_settings` - إعدادات النشاط
- `customers` - العملاء (5 عملاء تجريبيين)
- `customer_accounts` - الحسابات (8 حسابات متعددة العملات)
- `transactions` - السندات (5 سندات تجريبية)
- `message_logs` - سجل الرسائل (2 رسالة)
- `app_settings` - إعدادات التطبيق
- `subscription_status` - حالة الاشتراك
- `audit_logs` - سجل التدقيق

## 🎯 البيانات التجريبية (من Python Script)

### العملاء
1. أحمد محمد علي (صنعاء) - YER: 50,000 | USD: 200
2. محمد أحمد حسن (عدن) - YER: 75,000
3. علي حسن محمد (تعز) - USD: -150 (مدين)
4. خالد عبدالله صالح (الرياض) - SAR: 5,000 | USD: 1,000
5. عبدالرحمن محمد أحمد (حضرموت) - YER: 120,000 | SAR: 2,500

### المعاملات
- RCP-2024-0001: قبض 10,000 YER من أحمد
- RCP-2024-0002: قبض 25,000 YER من محمد
- PYM-2024-0001: دفع 100 USD لعلي
- RCP-2024-0003: قبض 2,000 SAR من خالد
- RCP-2024-0004: قبض 50,000 YER من عبدالرحمن

## 🔐 الأمان

- Row Level Security (RLS) مفعل
- كل مستخدم يرى بياناته فقط
- Policies محددة لكل جدول

## ✅ التحقق

بعد التنفيذ، تحقق من:
- [ ] الجداول منشأة
- [ ] البيانات التجريبية موجودة
- [ ] RLS مفعل
- [ ] الاتصال من التطبيق يعمل
