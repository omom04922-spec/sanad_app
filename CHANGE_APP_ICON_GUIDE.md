# دليل تغيير أيقونة التطبيق واسمه

## ✅ تم تغيير اسم التطبيق

تم تغيير اسم التطبيق من "sanad_app" إلى **"سند"** في:
- ✅ `android/app/src/main/AndroidManifest.xml`

## 📱 تغيير أيقونة التطبيق

### الطريقة 1: استخدام flutter_launcher_icons (موصى بها)

#### الخطوة 1: إضافة الحزمة

أضف في `pubspec.yaml`:

```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/app_icon.png"
  adaptive_icon_background: "#2C7BE5"
  adaptive_icon_foreground: "assets/icon/app_icon_foreground.png"
```

#### الخطوة 2: تحضير الأيقونة

1. **أنشئ مجلد الأيقونات**:
   ```
   sanad_app/
   └── assets/
       └── icon/
           ├── app_icon.png (1024x1024 بكسل)
           └── app_icon_foreground.png (اختياري)
   ```

2. **متطلبات الأيقونة**:
   - الحجم: 1024x1024 بكسل
   - الصيغة: PNG
   - خلفية شفافة (للأيقونة الأمامية)

#### الخطوة 3: توليد الأيقونات

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

#### الخطوة 4: إعادة البناء

```bash
flutter clean
flutter run
```

---

### الطريقة 2: يدوياً (للتحكم الكامل)

#### Android

1. **أنشئ الأيقونات بأحجام مختلفة**:
   - `mipmap-mdpi`: 48x48
   - `mipmap-hdpi`: 72x72
   - `mipmap-xhdpi`: 96x96
   - `mipmap-xxhdpi`: 144x144
   - `mipmap-xxxhdpi`: 192x192

2. **ضع الأيقونات في**:
   ```
   android/app/src/main/res/
   ├── mipmap-mdpi/ic_launcher.png
   ├── mipmap-hdpi/ic_launcher.png
   ├── mipmap-xhdpi/ic_launcher.png
   ├── mipmap-xxhdpi/ic_launcher.png
   └── mipmap-xxxhdpi/ic_launcher.png
   ```

3. **تأكد من AndroidManifest.xml**:
   ```xml
   android:icon="@mipmap/ic_launcher"
   ```

#### iOS

1. **افتح Xcode**:
   ```bash
   open ios/Runner.xcworkspace
   ```

2. **في Xcode**:
   - اذهب إلى `Runner` → `Assets.xcassets` → `AppIcon`
   - اسحب الأيقونات بالأحجام المطلوبة

---

### الطريقة 3: استخدام أدوات أونلاين

#### 1. App Icon Generator
- اذهب إلى: https://www.appicon.co/
- ارفع أيقونتك (1024x1024)
- حمّل الملفات المولدة
- استبدل الملفات في المجلدات المذكورة أعلاه

#### 2. Icon Kitchen (Android)
- اذهب إلى: https://icon.kitchen/
- صمم أيقونتك
- حمّل وضعها في `android/app/src/main/res/`

---

## 🎨 تصميم أيقونة مناسبة لـ "سند"

### أفكار للتصميم:

1. **أيقونة فاتورة/سند**:
   - 📄 رمز فاتورة
   - 🧾 رمز إيصال
   - 📋 رمز مستند

2. **الألوان المقترحة**:
   - الأزرق: `#2C7BE5` (اللون الأساسي للتطبيق)
   - الأخضر: للدلالة على المال
   - البرتقالي: للدلالة على التنبيهات

3. **العناصر**:
   - خط عربي جميل لكلمة "سند"
   - أيقونة فاتورة في الخلفية
   - تدرج لوني جذاب

---

## 🛠️ استخدام شعار Logo.jpg الموجود

إذا كنت تريد استخدام `Logo.jpg` كأيقونة:

### الخطوة 1: تحويل الصورة

```bash
# إذا كانت الصورة كبيرة، قم بتصغيرها إلى 1024x1024
# يمكنك استخدام أي برنامج تحرير صور
```

### الخطوة 2: نسخها إلى مجلد assets

```
sanad_app/
└── assets/
    └── icon/
        └── app_icon.png  (نسخة من Logo.jpg بحجم 1024x1024)
```

### الخطوة 3: استخدام flutter_launcher_icons

اتبع الطريقة 1 أعلاه.

---

## 📋 الخطوات السريعة (الموصى بها)

### 1. أضف flutter_launcher_icons

في `pubspec.yaml`:

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  flutter_launcher_icons: ^0.13.1  # أضف هذا السطر

# أضف في النهاية
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "Logo.jpg"  # استخدم الشعار الموجود
  adaptive_icon_background: "#2C7BE5"
```

### 2. نفذ الأوامر

```bash
flutter pub get
flutter pub run flutter_launcher_icons
flutter clean
flutter run
```

---

## ✅ التحقق من التغييرات

### Android

1. **أثناء التطوير**:
   ```bash
   flutter run
   ```
   - افتح قائمة التطبيقات
   - يجب أن ترى اسم "سند" والأيقونة الجديدة

2. **بعد البناء**:
   ```bash
   flutter build apk
   ```
   - ثبت الـ APK على الجهاز
   - تحقق من الأيقونة والاسم

### iOS

```bash
flutter build ios
```

---

## 🐛 استكشاف الأخطاء

### المشكلة: الأيقونة لا تتغير

**الحل**:
```bash
# امسح الكاش
flutter clean

# أعد تثبيت التطبيق
flutter run --clear-cache

# أو احذف التطبيق من الجهاز وأعد التثبيت
```

### المشكلة: الاسم لا يتغير

**الحل**:
1. تأكد من تغيير `android:label` في AndroidManifest.xml
2. نفذ `flutter clean`
3. أعد تشغيل التطبيق

### المشكلة: الأيقونة مشوهة

**الحل**:
- تأكد من أن الصورة مربعة (1:1)
- استخدم صورة بدقة عالية (1024x1024 على الأقل)
- تأكد من أن الصيغة PNG

---

## 📁 الملفات المعدلة

- ✅ `android/app/src/main/AndroidManifest.xml` - تم تغيير الاسم إلى "سند"
- ⏳ `pubspec.yaml` - أضف flutter_launcher_icons
- ⏳ `assets/icon/app_icon.png` - ضع الأيقونة هنا

---

## 🎯 الخطوات التالية

1. ✅ تم تغيير اسم التطبيق إلى "سند"
2. ⏳ أضف flutter_launcher_icons في pubspec.yaml
3. ⏳ ضع أيقونة التطبيق في assets/icon/
4. ⏳ نفذ flutter pub run flutter_launcher_icons
5. ⏳ أعد بناء التطبيق

---

## 💡 نصيحة

إذا لم يكن لديك أيقونة مصممة بعد، يمكنك:
1. استخدام Logo.jpg الموجود مؤقتاً
2. تصميم أيقونة احترافية لاحقاً باستخدام:
   - Figma
   - Adobe Illustrator
   - Canva
   - أو توظيف مصمم

الأيقونة مهمة جداً لأنها أول ما يراه المستخدم!
