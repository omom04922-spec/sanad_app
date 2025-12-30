<div align="center">

# 📱 سند | SANAD

### تطبيق محاسبي ذكي لإدارة سندات القبض والصرف

[![Flutter](https://img.shields.io/badge/Flutter-3.10.4+-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.10.4+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Supabase](https://img.shields.io/badge/Supabase-Backend-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)](https://supabase.com)
[![License](https://img.shields.io/badge/License-Private-red?style=for-the-badge)](LICENSE)

<img src="Logo.jpg" alt="SANAD Logo" width="200"/>

**تطبيق محاسبي احترافي مصمم خصيصاً للسوق اليمني**

[المميزات](#-المميزات-الرئيسية) • [التثبيت](#-التثبيت-والإعداد) • [الاستخدام](#-الشاشات-الرئيسية) • [التقنيات](#️-التقنيات-المستخدمة)

</div>

---

## 🌟 المميزات الرئيسية

<table>
<tr>
<td width="50%">

### 🔌 العمل بدون إنترنت
يعمل التطبيق بشكل كامل بدون اتصال بالإنترنت مع حفظ كامل للبيانات على الجهاز

### 🔄 المزامنة التلقائية
مزامنة ذكية للبيانات مع السحابة عند توفر الشبكة لمنع فقدان البيانات

### 💱 دعم العملات المتعددة
إدارة حسابات العملاء بثلاث عملات:
- 🇾🇪 الريال اليمني (YER)
- 🇸🇦 الريال السعودي (SAR)
- 🇺🇸 الدولار الأمريكي (USD)

### 📲 إشعارات تلقائية
إرسال رسائل واتساب أو SMS تلقائياً للعملاء عند إنشاء السندات

</td>
<td width="50%">

### 🔢 ترقيم ذكي
نظام ترقيم احترافي للسندات:
- `RCP-2024-0001` (سند قبض)
- `PAY-2024-0001` (سند صرف)

### ⏮️ التراجع السريع
إمكانية التراجع عن أي عملية خلال دقيقة واحدة من إنشائها

### 🔐 أمان عالي
- تشفير قاعدة البيانات المحلية
- توقيع HMAC للبيانات
- Row Level Security في Supabase
- بصمة الجهاز للحماية

### 📊 تقارير مفصلة
كشوف حسابات تفصيلية لكل عميل مع إحصائيات شاملة

</td>
</tr>
</table>

---

## 🛠️ التقنيات المستخدمة

<div align="center">

| التقنية | الاستخدام | الإصدار |
|---------|-----------|---------|
| ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white) | إطار العمل الأساسي | 3.10.4+ |
| ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white) | لغة البرمجة | 3.10.4+ |
| ![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=flat&logo=supabase&logoColor=white) | الخلفية السحابية | 2.0.0+ |
| ![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat&logo=sqlite&logoColor=white) | قاعدة البيانات المحلية | Drift 2.15.0+ |
| ![Riverpod](https://img.shields.io/badge/Riverpod-00A8E8?style=flat) | إدارة الحالة | قيد التطوير |

</div>

### 🏗️ المعمارية

```
Offline-First Architecture with Background Sync
├── Local SQLite Database (Encrypted)
├── Supabase Cloud Backend
├── Automatic Sync Queue
└── Conflict Resolution (Newest Wins)
```

---

## 📦 التثبيت والإعداد

### المتطلبات الأساسية

```bash
✅ Flutter SDK 3.10.4 أو أحدث
✅ Android Studio أو VS Code
✅ محاكي Android/iOS أو جهاز فعلي
✅ Git
```

### خطوات التثبيت

```bash
# 1. استنساخ المشروع
git clone https://github.com/mohmmedalhajj/sanad_app.git
cd sanad_app

# 2. تثبيت المكتبات
flutter pub get

# 3. تشغيل التطبيق
flutter run
```

### إعداد Supabase (اختياري)

1. أنشئ مشروع جديد على [Supabase](https://supabase.com)
2. نفذ السكريبتات في مجلد `supabase_setup/`
3. حدّث بيانات الاتصال في `lib/core/constants/app_constants.dart`

```dart
static const supabaseUrl = 'YOUR_SUPABASE_URL';
static const supabaseAnonKey = 'YOUR_ANON_KEY';
```

---

## 🏗️ هيكل المشروع

```
sanad_app/
├── 📱 lib/
│   ├── main.dart                           # نقطة البداية
│   ├── 🎯 core/
│   │   ├── constants/                      # الثوابت والإعدادات
│   │   ├── theme/                          # الثيمات (فاتح/داكن)
│   │   └── utils/                          # الأدوات المساعدة
│   ├── 💾 data/
│   │   ├── local/
│   │   │   ├── database/                   # SQLite/Drift
│   │   │   └── models/                     # نماذج البيانات المحلية
│   │   ├── remote/
│   │   │   └── supabase/                   # اتصال Supabase
│   │   └── repositories/                   # طبقة البيانات
│   ├── 🎨 presentation/
│   │   ├── screens/
│   │   │   ├── splash/                     # شاشة البداية
│   │   │   ├── business_setup/             # إعداد النشاط التجاري
│   │   │   ├── dashboard/                  # لوحة القيادة
│   │   │   ├── customers/                  # إدارة العملاء
│   │   │   ├── transaction/                # السندات
│   │   │   ├── messages/                   # سجل الرسائل
│   │   │   └── settings/                   # الإعدادات
│   │   └── widgets/                        # مكونات قابلة لإعادة الاستخدام
│   └── 🔧 services/
│       ├── sync/                           # خدمة المزامنة
│       └── messaging/                      # خدمة الرسائل
├── 🤖 android/                             # كود Android
├── 🍎 ios/                                 # كود iOS
├── 🗄️ supabase_setup/                      # سكريبتات قاعدة البيانات
└── 📄 test/                                # الاختبارات
```

---

## 📱 الشاشات الرئيسية

### المزيد من الشاشات

| الشاشة | الوصف |
|--------|-------|
| 🚀 **شاشة البداية** | عرض شعار التطبيق وتحميل البيانات الأولية |
| 📊 **لوحة القيادة** | إحصائيات المديونيات والتحصيل اليومي وعدد السندات |
| 👥 **إدارة العملاء** | قائمة العملاء وإضافة/تعديل عميل وحسابات متعددة العملات |
| 📝 **إنشاء السندات** | سند قبض/صرف مع اختيار العميل والحساب وإرسال إشعار تلقائي |
| 💬 **سجل الرسائل** | عرض جميع الرسائل المرسلة للعملاء مع حالة التسليم |
| ⚙️ **الإعدادات** | معلومات النشاط، المظهر، الاشتراك، المزامنة |
| 🏢 **إعداد النشاط** | إدخال معلومات النشاط التجاري عند أول تشغيل |

---

## � نظام اللمزامنة الذكي

### آلية العمل

1. **الحفظ المحلي أولاً**: جميع العمليات تُحفظ في SQLite فوراً
2. **قائمة الانتظار**: العمليات غير المتزامنة تُضاف إلى `sync_queue`
3. **المزامنة التلقائية**: تحدث تلقائياً عند توفر الإنترنت
4. **حل التعارضات**: الأحدث يفوز (Newest Timestamp Wins)
5. **التحقق من السلامة**: SHA256 hashing لضمان سلامة البيانات

---

## � الأ"مان والحماية

<table>
<tr>
<td width="50%">

### 🔒 الأمان المحلي
- ✅ تشفير قاعدة البيانات SQLite
- ✅ تشفير البيانات الحساسة
- ✅ بصمة الجهاز للحماية
- ✅ SHA256 للتحقق من السلامة

</td>
<td width="50%">

### ☁️ الأمان السحابي
- ✅ Row Level Security (RLS)
- ✅ توقيع HMAC للبيانات
- ✅ مصادقة آمنة
- ✅ Webhook Signature Verification

</td>
</tr>
</table>

---

## 📊 قاعدة البيانات

### الجداول المحلية (SQLite)

| الجدول | الوصف | الحقول الرئيسية |
|--------|-------|-----------------|
| 🏢 `business_settings` | معلومات النشاط التجاري | name, phone, logo, default_currency |
| 👤 `customers` | بيانات العملاء | id, name, phone, address, notes |
| 💰 `customer_accounts` | الحسابات متعددة العملات | customer_id, currency, balance |
| 📝 `transactions` | سندات القبض والصرف | type, amount, customer_id, account_id |
| 💬 `message_logs` | سجل الرسائل المرسلة | customer_id, message, status, sent_at |
| 🔄 `sync_queue` | قائمة انتظار المزامنة | operation, table_name, record_id, status |
| ⚙️ `app_settings` | إعدادات التطبيق | theme_mode, language, notifications |
| 📦 `subscription_status` | حالة الاشتراك | plan, messages_limit, messages_used |

### الجداول السحابية (Supabase)

نفس الجداول المحلية مع إضافة:
- `updated_at`: وقت آخر تحديث
- `deleted`: علامة الحذف الناعم
- `user_id`: معرف المستخدم (RLS)

---

## 🎨 الثيمات والمظهر

التطبيق يدعم ثلاثة أوضاع:
- ☀️ **الوضع الفاتح**: ألوان فاتحة مريحة للعين
- 🌙 **الوضع الداكن**: ألوان داكنة لتقليل إجهاد العين
- 🔄 **تلقائي**: يتبع إعدادات النظام

### الألوان الرئيسية

```dart
Primary Color:   #2C7BE5  // أزرق احترافي
Secondary Color: #00D97E  // أخضر للنجاح
Error Color:     #E63757  // أحمر للأخطاء
Warning Color:   #F6C343  // أصفر للتحذيرات
```

---

## 📝 الأوامر المفيدة

### التطوير

```bash
# تشغيل التطبيق في وضع التطوير
flutter run

# تشغيل مع Hot Reload
flutter run --hot

# تشغيل على جهاز محدد
flutter run -d <device-id>
```

### البناء

```bash
# بناء APK للأندرويد
flutter build apk --release

# بناء App Bundle (للنشر على Google Play)
flutter build appbundle --release

# بناء لـ iOS
flutter build ios --release
```

### الصيانة

```bash
# تحليل الكود
flutter analyze

# تشغيل الاختبارات
flutter test

# تنظيف المشروع
flutter clean

# تحديث المكتبات
flutter pub upgrade
```

---

## 🚀 الخطط المستقبلية

### المرحلة 1 (قيد التطوير)
- [x] شاشة البداية والإعداد الأولي
- [x] إدارة العملاء والحسابات
- [x] إنشاء سندات القبض والصرف
- [x] المزامنة مع Supabase
- [ ] إكمال تكامل SQLite
- [ ] نظام الإشعارات (WhatsApp/SMS)

### المرحلة 2 (مخطط لها)
- [ ] التقارير المالية المفصلة
- [ ] تصدير البيانات (PDF, Excel)
- [ ] نظام الفواتير الكاملة
- [ ] دعم اللغة الإنجليزية
- [ ] نظام النسخ الاحتياطي

### المرحلة 3 (مستقبلية)
- [ ] تكامل مع بوابات الدفع
- [ ] تطبيق ويب
- [ ] API للتكامل مع أنظمة أخرى
- [ ] تطبيق سطح المكتب
- [ ] تحليلات متقدمة بالذكاء الاصطناعي

---

## 🤝 المساهمة

هذا المشروع خاص حالياً. للاستفسارات حول المساهمة، يرجى التواصل مع فريق التطوير.

---

## 📞 الدعم والتواصل

- � ‍**البريد الإلكتروني**: support@sanad-app.com
- 💬 **واتساب**: [رقم الدعم]
- 🌐 **الموقع**: [قيد الإنشاء]
- 📱 **تليجرام**: [قناة التحديثات]

---

## 📄 الترخيص

```
Copyright © 2024 SANAD Team. All rights reserved.

هذا المشروع خاص ومحمي بحقوق الملكية الفكرية.
لا يُسمح بنسخه أو توزيعه أو تعديله بدون إذن كتابي مسبق.
```

---

## 🙏 شكر وتقدير

تم تطوير هذا التطبيق باستخدام:
- [Flutter](https://flutter.dev) - إطار العمل الرائع
- [Supabase](https://supabase.com) - البنية التحتية السحابية
- [Drift](https://drift.simonbinder.eu) - قاعدة البيانات المحلية

---

<div align="center">

**صُنع بـ ❤️ في اليمن**

[![GitHub](https://img.shields.io/badge/GitHub-mohmmedalhajj-181717?style=for-the-badge&logo=github)](https://github.com/mohmmedalhajj)

**نسخة التطبيق**: 1.0.0 (قيد التطوير)

</div>
