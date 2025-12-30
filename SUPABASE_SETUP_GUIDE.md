# 🚀 دليل إعداد قاعدة بيانات Supabase - سند | SANAD

## 📋 نظرة عامة

هذا الدليل يشرح كيفية إعداد قاعدة بيانات Supabase الكاملة لتطبيق سند مع بيانات تجريبية.

## 🔗 معلومات الاتصال

```
URL: https://edctjgocqdsyxieosruu.supabase.co
Anon Key: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

## 📁 الملفات المطلوبة

```
supabase_setup/
├── 01_schema.sql          # هيكل قاعدة البيانات
├── 02_test_data.sql       # بيانات تجريبية
├── 03_test_connection.dart # اختبار الاتصال
└── README.md              # دليل الإعداد
```

## 🎯 خطوات الإعداد الكاملة

### الخطوة 1: الوصول إلى لوحة تحكم Supabase

1. افتح المتصفح واذهب إلى: https://supabase.com
2. سجل دخول بحسابك
3. اختر المشروع: `edctjgocqdsyxieosruu`

### الخطوة 2: إنشاء هيكل قاعدة البيانات

1. من القائمة الجانبية، اختر **SQL Editor**
2. اضغط على **New Query**
3. افتح ملف `supabase_setup/01_schema.sql`
4. انسخ المحتوى بالكامل
5. الصق في محرر SQL
6. اضغط **Run** أو `Ctrl+Enter`

**ما سيتم إنشاؤه:**
- ✅ 7 جداول رئيسية
- ✅ Indexes للأداء
- ✅ Triggers للتحديث التلقائي
- ✅ Row Level Security (RLS)
- ✅ Policies للأمان

### الخطوة 3: إنشاء مستخدم تجريبي

1. من القائمة الجانبية، اختر **Authentication**
2. اضغط **Add User**
3. أدخل:
   - Email: `test@sanad.app`
   - Password: `Test123456`
4. اضغط **Create User**
5. **احفظ الـ User ID** (ستحتاجه في الخطوة التالية)

### الخطوة 4: إضافة البيانات التجريبية

1. ارجع إلى **SQL Editor**
2. افتح ملف `supabase_setup/02_test_data.sql`
3. **مهم جداً**: استبدل كل `'YOUR_USER_ID'` بالـ User ID الحقيقي
   
   مثال:
   ```sql
   -- قبل
   VALUES ('YOUR_USER_ID', 'محل الأمانة', ...)
   
   -- بعد
   VALUES ('a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'محل الأمانة', ...)
   ```

4. الصق المحتوى المعدل في محرر SQL
5. اضغط **Run**

**البيانات التجريبية المضافة:**
- ✅ 1 إعداد نشاط تجاري
- ✅ 5 عملاء
- ✅ 8 حسابات متعددة العملات
- ✅ 5 سندات (قبض وصرف)
- ✅ 2 رسائل
- ✅ 1 اشتراك تجريبي

### الخطوة 5: التحقق من البيانات

قم بتشغيل هذا الاستعلام للتحقق:

```sql
SELECT 
    'Customers' as table_name, 
    COUNT(*) as count 
FROM customers 
WHERE user_id = 'YOUR_USER_ID'

UNION ALL

SELECT 'Customer Accounts', COUNT(*) 
FROM customer_accounts 
WHERE user_id = 'YOUR_USER_ID'

UNION ALL

SELECT 'Transactions', COUNT(*) 
FROM transactions 
WHERE user_id = 'YOUR_USER_ID';
```

**النتيجة المتوقعة:**
```
Customers         | 5
Customer Accounts | 8
Transactions      | 5
```

### الخطوة 6: اختبار الاتصال من التطبيق

#### الطريقة 1: من داخل التطبيق

1. شغل التطبيق: `flutter run`
2. اذهب إلى **الإعدادات**
3. اضغط على **اختبار اتصال Supabase**
4. ستظهر نتائج الاختبار

#### الطريقة 2: من سطر الأوامر

```bash
dart supabase_setup/03_test_connection.dart
```

**النتيجة المتوقعة:**
```
🔄 Testing Supabase Connection...

✅ Supabase initialized successfully!

📊 Test 1: Checking customers table...
✅ Customers table accessible
   Found 5 customers

📊 Test 2: Checking customer_accounts table...
✅ Customer accounts table accessible
   Found 8 accounts

...

✅ Connection test completed successfully!
```

## 📊 هيكل قاعدة البيانات

### الجداول الرئيسية

#### 1. business_settings
```sql
- id (UUID)
- user_id (UUID) → auth.users
- business_name (TEXT)
- logo_path (TEXT)
- phone (TEXT)
- default_currency (TEXT)
```

#### 2. customers
```sql
- id (UUID)
- user_id (UUID)
- name (TEXT)
- phone (TEXT)
- address (TEXT)
```

#### 3. customer_accounts
```sql
- id (UUID)
- customer_id (UUID) → customers
- account_name (TEXT)
- currency (TEXT: YER/SAR/USD)
- provider (TEXT)
- balance (DECIMAL)
```

#### 4. transactions
```sql
- id (UUID)
- serial_number (TEXT: RCP-2024-0001)
- transaction_type (TEXT: RECEIPT/PAYMENT)
- customer_id (UUID)
- account_id (UUID)
- amount (DECIMAL)
- currency (TEXT)
- old_balance (DECIMAL)
- new_balance (DECIMAL)
```

#### 5. message_logs
```sql
- id (UUID)
- transaction_id (UUID)
- customer_id (UUID)
- channel (TEXT: WHATSAPP/SMS)
- content (TEXT)
- status (TEXT)
```

#### 6. subscription_status
```sql
- id (UUID)
- user_id (UUID)
- plan_name (TEXT)
- messages_limit (INTEGER)
- used_messages (INTEGER)
```

#### 7. audit_logs
```sql
- id (UUID)
- user_id (UUID)
- table_name (TEXT)
- operation (TEXT)
- old_value (JSONB)
- new_value (JSONB)
```

## 🔐 الأمان (Row Level Security)

كل جدول محمي بـ RLS Policies:

```sql
-- مثال: العملاء
CREATE POLICY "Users can view their own customers"
    ON customers FOR SELECT
    USING (auth.uid() = user_id);
```

**الفوائد:**
- ✅ كل مستخدم يرى بياناته فقط
- ✅ لا يمكن الوصول لبيانات مستخدمين آخرين
- ✅ حماية تلقائية على مستوى قاعدة البيانات

## 🧪 البيانات التجريبية

### العملاء (5)
1. أحمد محمد علي - حسابين (YER + USD)
2. محمد أحمد حسن - حسابين (YER + SAR)
3. علي حسين محمد - حساب واحد (YER)
4. خالد عبدالله صالح - حسابين (YER + USD)
5. عبدالرحمن يحيى - حساب واحد (YER)

### السندات (5)
- 3 سندات قبض (RECEIPT)
- 2 سندات صرف (PAYMENT)
- أرقام تسلسلية: RCP-2024-0001, PYM-2024-0001, ...

### الرسائل (2)
- 1 رسالة واتساب
- 1 رسالة SMS

## ✅ قائمة التحقق

بعد إكمال الإعداد، تأكد من:

- [ ] الجداول السبعة منشأة
- [ ] RLS مفعل على كل الجداول
- [ ] Policies محددة
- [ ] Triggers تعمل
- [ ] Indexes منشأة
- [ ] مستخدم تجريبي منشأ
- [ ] البيانات التجريبية مضافة
- [ ] اختبار الاتصال ناجح

## 🐛 حل المشاكل الشائعة

### المشكلة 1: "permission denied for table"
**الحل:** تأكد من أن RLS مفعل والـ Policies صحيحة

### المشكلة 2: "relation does not exist"
**الحل:** تأكد من تشغيل ملف schema.sql أولاً

### المشكلة 3: "foreign key violation"
**الحل:** تأكد من استبدال YOUR_USER_ID بـ user_id حقيقي

### المشكلة 4: "connection refused"
**الحل:** تحقق من:
- URL صحيح
- Anon Key صحيح
- الإنترنت متصل

## 📞 الدعم

إذا واجهت مشاكل:
1. راجع logs في Supabase Dashboard
2. تحقق من SQL Editor → History
3. استخدم شاشة اختبار الاتصال في التطبيق

---

**تم إنشاء هذا الدليل بواسطة:** فريق سند  
**التاريخ:** 30 ديسمبر 2024  
**الإصدار:** 1.0.0
