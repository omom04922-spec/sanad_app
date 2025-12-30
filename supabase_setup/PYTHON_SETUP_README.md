# دليل استخدام سكريبت Python لإنشاء البيانات التجريبية
# Python Script Guide for Test Data Generation

## المتطلبات | Requirements

- Python 3.8 أو أحدث | Python 3.8 or higher
- pip (مدير حزم Python)

## خطوات التثبيت | Installation Steps

### 1. تثبيت المكتبات المطلوبة | Install Required Libraries

```bash
pip install -r requirements.txt
```

أو يمكنك تثبيتها يدوياً:

```bash
pip install supabase==2.3.4
pip install python-dotenv==1.0.0
```

### 2. التحقق من بيانات الاتصال | Verify Connection Details

تأكد من أن بيانات الاتصال في ملف `generate_test_data.py` صحيحة:

```python
SUPABASE_URL = "https://edctjgocqdsyxieosruu.supabase.co"
SUPABASE_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."  # service_role key
```

⚠️ **مهم**: يجب استخدام `service_role` key وليس `anon` key لأن السكريبت يحتاج صلاحيات كاملة.

### 3. تشغيل السكريبت | Run the Script

```bash
cd supabase_setup
python generate_test_data.py
```

أو على Windows:

```bash
cd supabase_setup
python.exe generate_test_data.py
```

## ماذا يفعل السكريبت؟ | What Does the Script Do?

السكريبت يقوم بالخطوات التالية:

1. **الاتصال بـ Supabase** - يتصل بقاعدة البيانات
2. **حذف البيانات القديمة** - ينظف الجداول من البيانات السابقة
3. **إدراج بيانات جديدة**:
   - ✅ إعدادات العمل (business_settings)
   - ✅ إعدادات التطبيق (app_settings)
   - ✅ حالة الاشتراك (subscription_status)
   - ✅ 5 عملاء (customers)
   - ✅ 8 حسابات متعددة العملات (customer_accounts)
   - ✅ 5 معاملات (transactions)
   - ✅ 2 رسائل (message_logs)

## البيانات التجريبية | Test Data

### العملاء | Customers

1. **أحمد محمد علي** - صنعاء
   - حساب YER: 50,000 ريال
   - حساب USD: 200 دولار

2. **محمد أحمد حسن** - عدن
   - حساب YER: 75,000 ريال

3. **علي حسن محمد** - تعز
   - حساب USD: -150 دولار (مدين)

4. **خالد عبدالله صالح** - الرياض
   - حساب SAR: 5,000 ريال سعودي
   - حساب USD: 1,000 دولار

5. **عبدالرحمن محمد أحمد** - حضرموت
   - حساب YER: 120,000 ريال
   - حساب SAR: 2,500 ريال سعودي

### المعاملات | Transactions

- **RCP-2024-0001**: قبض 10,000 YER من أحمد
- **RCP-2024-0002**: قبض 25,000 YER من محمد
- **PYM-2024-0001**: دفع 100 USD لعلي
- **RCP-2024-0003**: قبض 2,000 SAR من خالد
- **RCP-2024-0004**: قبض 50,000 YER من عبدالرحمن

### الرسائل | Messages

- رسالة واتساب لأحمد (تم التسليم)
- رسالة SMS لمحمد (تم التسليم)

## استكشاف الأخطاء | Troubleshooting

### خطأ: "Unable to connect to Supabase"

تحقق من:
- اتصال الإنترنت
- صحة SUPABASE_URL
- صحة SUPABASE_KEY (يجب أن يكون service_role)

### خطأ: "Permission denied"

تأكد من:
- استخدام `service_role` key وليس `anon` key
- تفعيل Row Level Security (RLS) في Supabase
- وجود المستخدم التجريبي في جدول auth.users

### خطأ: "Table does not exist"

يجب تشغيل ملف Schema أولاً:
```bash
# في لوحة تحكم Supabase SQL Editor
# قم بتشغيل محتوى ملف: 01_schema.sql
```

## ملاحظات مهمة | Important Notes

1. **معرف المستخدم التجريبي**: السكريبت يستخدم `TEST_USER_ID = "00000000-0000-0000-0000-000000000001"`
   - يجب إنشاء هذا المستخدم في Supabase أولاً أو تغيير المعرف إلى معرف مستخدم حقيقي

2. **حذف البيانات**: السكريبت يحذف جميع البيانات الموجودة قبل الإدراج

3. **الأمان**: لا تشارك `service_role` key في أي مكان عام

## التحقق من النجاح | Verify Success

بعد تشغيل السكريبت، يمكنك التحقق من البيانات في:

1. **لوحة تحكم Supabase**:
   - افتح https://edctjgocqdsyxieosruu.supabase.co
   - اذهب إلى Table Editor
   - تحقق من الجداول

2. **من التطبيق**:
   - شغل التطبيق على الهاتف
   - افتح شاشة العملاء
   - يجب أن ترى 5 عملاء

## الدعم | Support

إذا واجهت أي مشاكل، تحقق من:
- ملف `01_schema.sql` تم تشغيله بنجاح
- بيانات الاتصال صحيحة
- Python وجميع المكتبات مثبتة بشكل صحيح
