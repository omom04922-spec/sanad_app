# حل مشكلة عدم جلب البيانات من Supabase

## المشكلة

التطبيق لا يجلب البيانات من Supabase رغم وجودها، والسبب هو **Row Level Security (RLS)**.

## السبب

جميع الجداول في Supabase تحتوي على سياسات RLS تتطلب:
- `user_id` في كل صف
- المستخدم يجب أن يكون مسجل دخول (Authenticated)

لكن التطبيق حالياً لا يستخدم نظام تسجيل دخول.

## الحل (للتطوير والاختبار)

### الخطوة 1: تعطيل RLS

اذهب إلى Supabase Dashboard:

1. افتح مشروعك في Supabase
2. اذهب إلى **SQL Editor**
3. انسخ محتوى الملف `supabase_setup/02_disable_rls_for_testing.sql`
4. الصق الكود واضغط **Run**

أو يمكنك تنفيذ هذه الأوامر:

```sql
-- تعطيل RLS
ALTER TABLE customers DISABLE ROW LEVEL SECURITY;
ALTER TABLE customer_accounts DISABLE ROW LEVEL SECURITY;

-- جعل user_id اختياري
ALTER TABLE customers ALTER COLUMN user_id DROP NOT NULL;
ALTER TABLE customer_accounts ALTER COLUMN user_id DROP NOT NULL;
```

### الخطوة 2: إضافة بيانات تجريبية

في **SQL Editor**:

1. انسخ محتوى الملف `supabase_setup/03_insert_test_data.sql`
2. الصق الكود واضغط **Run**

سيتم إضافة:
- 5 عملاء تجريبيين
- 9 حسابات بعملات مختلفة

### الخطوة 3: إعادة تشغيل التطبيق

```bash
flutter run
```

الآن يجب أن ترى في Terminal:

```
📊 عدد العملاء في قاعدة البيانات: 5
💰 عدد الحسابات في قاعدة البيانات: 9

📥 جاري جلب البيانات من Supabase...
✅ تم جلب 5 عميل من Supabase
📋 قائمة العملاء:
   - أحمد محمد علي (777123456)
   - محمد أحمد حسن (777234567)
   - علي حسين محمد (777345678)
   - خالد عبدالله صالح (777456789)
   - سعيد محمد أحمد (777567890)
   
✅ تم جلب 9 حساب من Supabase
💰 قائمة الحسابات:
   - حساب ريال يمني (YER) - أحمد محمد علي - رصيد: 50000.0
   - حساب دولار (USD) - أحمد محمد علي - رصيد: 200.0
   ...
```

## التحقق من البيانات في Supabase

### طريقة 1: Table Editor

1. اذهب إلى **Table Editor**
2. اختر جدول `customers`
3. يجب أن ترى 5 عملاء

### طريقة 2: SQL Query

في **SQL Editor**:

```sql
-- عرض العملاء
SELECT * FROM customers WHERE deleted = false;

-- عرض الحسابات
SELECT * FROM customer_accounts WHERE deleted = false;

-- عرض إحصائيات
SELECT 
    c.name,
    COUNT(ca.id) as accounts,
    SUM(ca.balance) as total
FROM customers c
LEFT JOIN customer_accounts ca ON c.id = ca.customer_id
WHERE c.deleted = false AND ca.deleted = false
GROUP BY c.name;
```

## ⚠️ تحذير مهم

هذا الحل **للتطوير فقط**!

في الإنتاج يجب:
1. تفعيل RLS مرة أخرى
2. إضافة نظام Authentication
3. ربط كل صف بـ `user_id`

## الخطوات التالية (للإنتاج)

1. **إضافة Authentication**:
   ```dart
   // تسجيل دخول
   await SupabaseService.client.auth.signInWithPassword(
     email: email,
     password: password,
   );
   ```

2. **إضافة user_id عند الحفظ**:
   ```dart
   final userId = SupabaseService.client.auth.currentUser?.id;
   
   await SupabaseService.client.from('customers').insert({
     'user_id': userId,
     'name': name,
     // ...
   });
   ```

3. **إعادة تفعيل RLS**:
   ```sql
   ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
   ALTER TABLE customer_accounts ENABLE ROW LEVEL SECURITY;
   ```

## استكشاف الأخطاء

### الخطأ: "new row violates row-level security policy"

**السبب**: RLS مفعل ولا يوجد user_id

**الحل**: نفذ الخطوة 1 (تعطيل RLS)

### الخطأ: "null value in column user_id"

**السبب**: الحقل user_id مطلوب (NOT NULL)

**الحل**: نفذ الأمر:
```sql
ALTER TABLE customers ALTER COLUMN user_id DROP NOT NULL;
```

### لا تظهر البيانات في التطبيق

**الحل**:
1. تأكد من تنفيذ الخطوة 1 و 2
2. أعد تشغيل التطبيق
3. راقب Terminal للرسائل
4. تحقق من الاتصال بالإنترنت

## الملفات المرتبطة

- `supabase_setup/02_disable_rls_for_testing.sql` - تعطيل RLS
- `supabase_setup/03_insert_test_data.sql` - بيانات تجريبية
- `lib/data/repositories/customers_repository_hybrid.dart` - Repository
- `SUPABASE_CONNECTION_TEST.md` - دليل اختبار الاتصال
