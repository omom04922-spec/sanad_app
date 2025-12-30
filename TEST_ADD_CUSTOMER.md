# اختبار إضافة عميل - خطوة بخطوة

## الخطوات:

### 1. شغل التطبيق مع عرض الرسائل فقط

في Terminal:
```bash
flutter run 2>&1 | findstr /C:"flutter"
```

أو في PowerShell:
```powershell
flutter run 2>&1 | Select-String "flutter"
```

### 2. افتح صفحة العملاء

من Dashboard → اضغط "عرض العملاء"

يجب أن ترى:
```
I/flutter: 🔄 تحميل قائمة العملاء...
I/flutter: 🌐 تحميل البيانات من Supabase...
I/flutter: ✅ تم جلب X عميل من Supabase
I/flutter: ✅ تم عرض X عميل في الشاشة
```

### 3. اضغط زر "إضافة عميل"

يجب أن ترى:
```
I/flutter: 📝 فتح نموذج إضافة عميل...
```

### 4. املأ البيانات واضغط "إضافة العميل"

يجب أن ترى:
```
I/flutter: 💾 بدء حفظ العميل...
I/flutter: ➕ وضع الإضافة
I/flutter: 
I/flutter: ➕ إضافة عميل جديد: [الاسم]
I/flutter: ✅ تم الحفظ محلياً في الذاكرة
I/flutter: ✅ تم إنشاء حساب افتراضي (YER)
I/flutter: 🌐 جاري الحفظ في Supabase...
I/flutter: ✅ تم حفظ العميل في Supabase بنجاح
I/flutter: 📊 إجمالي العملاء الآن: X
I/flutter: 
I/flutter: ✅ تم الحفظ بنجاح - العودة إلى الشاشة السابقة
```

### 5. العودة لصفحة العملاء

يجب أن ترى:
```
I/flutter: 📥 العودة من نموذج الإضافة - النتيجة: true
I/flutter: 🔄 إعادة تحميل البيانات بعد الإضافة...
I/flutter: 🌐 تحميل البيانات من Supabase...
I/flutter: 📥 جاري جلب البيانات من Supabase...
I/flutter: ✅ تم جلب X عميل من Supabase
I/flutter: 📋 قائمة العملاء:
I/flutter:    - [العميل الجديد] ([الهاتف])
I/flutter: ✅ تم جلب X حساب من Supabase
I/flutter: 
I/flutter: 🔄 تحميل قائمة العملاء...
I/flutter: ✅ تم عرض X عميل في الشاشة
```

## إذا لم تظهر الرسائل:

### السبب المحتمل 1: التطبيق لم يُعاد بناؤه
```bash
flutter clean
flutter pub get
flutter run
```

### السبب المحتمل 2: الكود القديم ما زال يعمل
- أوقف التطبيق تماماً (Ctrl+C في Terminal)
- أعد التشغيل

### السبب المحتمل 3: الرسائل مخفية
في Android Studio:
- اذهب إلى Run → Edit Configurations
- تأكد من أن "Show logcat automatically" مفعل

في VS Code:
- افتح Debug Console (Ctrl+Shift+Y)
- تأكد من اختيار "Flutter (flutter)"

## اختبار بديل: تحقق من Supabase مباشرة

1. اذهب إلى Supabase Dashboard
2. افتح Table Editor
3. اختر جدول `customers`
4. أضف عميل من التطبيق
5. اضغط Refresh في Supabase
6. هل ظهر العميل الجديد؟

إذا ظهر في Supabase لكن لا يظهر في التطبيق:
- المشكلة في عرض البيانات (UI)

إذا لم يظهر في Supabase:
- المشكلة في الحفظ (Repository)

## نسخ كل رسائل Flutter

في Terminal، نفذ:
```bash
flutter run > app_log.txt 2>&1
```

ثم جرب إضافة عميل، وأرسل لي محتوى ملف `app_log.txt`
