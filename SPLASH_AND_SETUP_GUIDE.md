# دليل شاشة البداية والإعداد الأولي

## ✅ الميزات المطبقة

### 1. شاشة البداية (Splash Screen)
- ✅ عرض شعار التطبيق مع أنيميشن جميل
- ✅ Fade In و Scale Animation
- ✅ عرض اسم التطبيق بالعربي والإنجليزي
- ✅ مؤشر تحميل
- ✅ التحقق التلقائي من حالة الإعداد

### 2. منطق التوجيه الذكي
- ✅ إذا كانت الإعدادات مكتملة → Dashboard
- ✅ إذا كانت الإعدادات غير مكتملة → Business Setup
- ✅ استخدام SharedPreferences للتخزين المحلي

### 3. شاشة إعداد الأعمال (Business Setup)
- ✅ نموذج لإدخال معلومات المحل/الشركة
- ✅ حفظ الإعدادات في SharedPreferences
- ✅ رسائل نجاح/فشل واضحة
- ✅ الانتقال التلقائي إلى Dashboard بعد الحفظ

## 🎬 سير العمل

### المرة الأولى (First Launch)
```
1. Splash Screen (2.5 ثانية)
   ↓
2. التحقق من الإعدادات
   ↓
3. لا توجد إعدادات
   ↓
4. Business Setup Screen
   ↓
5. المستخدم يدخل البيانات
   ↓
6. حفظ في SharedPreferences
   ↓
7. Dashboard
```

### المرات التالية (Subsequent Launches)
```
1. Splash Screen (2.5 ثانية)
   ↓
2. التحقق من الإعدادات
   ↓
3. الإعدادات موجودة ✓
   ↓
4. Dashboard مباشرة
```

## 📱 التجربة البصرية

### Splash Screen
- **الخلفية**: Gradient أزرق جميل
- **الشعار**: 160x160 بكسل مع ظل وحواف دائرية
- **الأنيميشن**: 
  - Fade In من 0 إلى 1
  - Scale من 0.5 إلى 1.0
  - مدة: 1.5 ثانية
- **المدة الكلية**: 2.5 ثانية

### Business Setup
- **الحقول المطلوبة**:
  - اسم المحل/الشركة *
  - رقم الهاتف *
  - العملة الافتراضية (YER/SAR/USD)
- **الحقول الاختيارية**:
  - شعار المحل (قريباً)

## 🔧 البيانات المحفوظة

في SharedPreferences:
```dart
{
  'business_name': 'اسم المحل',
  'business_phone': '777123456',
  'default_currency': 'YER',
  'business_setup_complete': true
}
```

## 🧪 كيفية الاختبار

### 1. اختبار المرة الأولى
```bash
# احذف بيانات التطبيق
flutter run --clear-cache

# أو من الجهاز
Settings → Apps → SANAD → Clear Data
```

ثم شغل التطبيق:
```bash
flutter run
```

يجب أن ترى:
1. Splash Screen مع الشعار
2. Business Setup Screen
3. بعد إدخال البيانات → Dashboard

### 2. اختبار المرات التالية
```bash
# أعد تشغيل التطبيق
flutter run
```

يجب أن ترى:
1. Splash Screen مع الشعار
2. Dashboard مباشرة (بدون Business Setup)

### 3. مراقبة Terminal
```
I/flutter: ⚙️ الإعدادات غير مكتملة - الانتقال إلى إعداد الأعمال
```
أو
```
I/flutter: ✅ الإعدادات مكتملة - الانتقال إلى Dashboard
```

## 🎨 تخصيص الشعار

### استخدام شعارك الخاص

1. **ضع ملف الشعار**:
   ```
   sanad_app/
   └── Logo.jpg  (أو Logo.png)
   ```

2. **تأكد من التسجيل في pubspec.yaml**:
   ```yaml
   flutter:
     assets:
       - Logo.jpg
   ```

3. **أعد تشغيل التطبيق**:
   ```bash
   flutter run
   ```

### إذا لم يكن لديك شعار
- سيظهر أيقونة افتراضية (📄 receipt icon)
- يمكنك إضافة الشعار لاحقاً

## 🔄 إعادة تعيين الإعدادات

### من الكود
```dart
final prefs = await SharedPreferences.getInstance();
await prefs.clear();
// أو
await prefs.remove('business_setup_complete');
```

### من الجهاز
```
Settings → Apps → SANAD → Storage → Clear Data
```

## 📋 الحقول المطلوبة في Business Setup

| الحقل | نوع | مطلوب | الافتراضي |
|------|-----|-------|-----------|
| اسم المحل | نص | ✅ نعم | - |
| رقم الهاتف | رقم | ✅ نعم | - |
| العملة | قائمة | ✅ نعم | YER |
| الشعار | صورة | ❌ لا | - |

## 🚀 الخطوات التالية

### قريباً
1. ⏳ رفع الشعار إلى Supabase Storage
2. ⏳ حفظ إعدادات الأعمال في Supabase
3. ⏳ إضافة Image Picker للشعار
4. ⏳ صفحة تعديل الإعدادات من Settings

### مستقبلاً
1. ⏳ مزامنة الإعدادات بين الأجهزة
2. ⏳ نسخ احتياطي للإعدادات
3. ⏳ دعم عدة أعمال (Multi-tenant)

## 🐛 استكشاف الأخطاء

### المشكلة: التطبيق يذهب إلى Business Setup دائماً

**السبب**: البيانات لم تُحفظ بشكل صحيح

**الحل**:
1. تحقق من Terminal للرسائل
2. تأكد من عدم وجود أخطاء في الحفظ
3. جرب مسح البيانات وإعادة الإدخال

### المشكلة: الشعار لا يظهر

**السبب**: الملف غير موجود أو غير مسجل

**الحل**:
1. تأكد من وجود `Logo.jpg` في المجلد الرئيسي
2. تأكد من التسجيل في `pubspec.yaml`
3. نفذ `flutter clean && flutter pub get`

### المشكلة: الأنيميشن بطيئة

**السبب**: الجهاز بطيء أو وضع Debug

**الحل**:
1. جرب على جهاز أسرع
2. استخدم Release mode:
   ```bash
   flutter run --release
   ```

## 📁 الملفات المعدلة

- `lib/presentation/screens/splash/splash_screen.dart` - شاشة البداية
- `lib/presentation/screens/business_setup/business_setup_screen.dart` - شاشة الإعداد
- `pubspec.yaml` - التبعيات (shared_preferences موجود مسبقاً)

## 💡 نصائح

1. **الشعار**: استخدم صورة مربعة (1:1) بدقة عالية (512x512 أو أكثر)
2. **الأنيميشن**: يمكن تعديل المدة في `splash_screen.dart`
3. **الإعدادات**: يمكن إضافة حقول إضافية في `business_setup_screen.dart`
4. **التخزين**: حالياً SharedPreferences، لاحقاً سيتم الحفظ في Supabase أيضاً
