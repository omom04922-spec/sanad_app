# دليل رفع المشروع إلى GitHub

## ✅ ما تم إنجازه

- ✅ تم تهيئة Git في المشروع (`git init`)
- ✅ تم إضافة جميع الملفات (`git add .`)
- ✅ تم عمل Commit أولي (`git commit`)
- ✅ تم تغيير اسم الفرع إلى `main`

## 🔴 المشكلة الحالية

المستودع `https://github.com/omom04922-spec/SANAD-add.git` غير موجود على GitHub.

## 📝 الحل: إنشاء المستودع على GitHub

### الطريقة 1: من موقع GitHub (موصى بها)

#### الخطوة 1: إنشاء المستودع

1. اذهب إلى: https://github.com/new
2. أو اذهب إلى: https://github.com/omom04922-spec
3. اضغط على زر **"New"** أو **"+"** → **"New repository"**

#### الخطوة 2: إعدادات المستودع

املأ المعلومات التالية:

```
Repository name: SANAD-add
Description: تطبيق سند - نظام محاسبي ذكي لإدارة سندات القبض والصرف
Visibility: 
  ○ Public (عام - يمكن للجميع رؤيته)
  ● Private (خاص - فقط أنت ومن تدعوهم)

⚠️ لا تختر:
  ☐ Add a README file
  ☐ Add .gitignore
  ☐ Choose a license
```

#### الخطوة 3: إنشاء المستودع

اضغط **"Create repository"**

#### الخطوة 4: رفع المشروع

بعد إنشاء المستودع، ستظهر لك تعليمات. استخدم هذه الأوامر:

```bash
# تأكد من أنك في مجلد المشروع
cd C:\Users\MOHAMMED_PC\Desktop\mohammed\sanad_app

# ربط المستودع المحلي بـ GitHub
git remote add origin https://github.com/omom04922-spec/SANAD-add.git

# رفع الملفات
git push -u origin main
```

---

### الطريقة 2: إذا كان المستودع موجود بالفعل

إذا كنت متأكداً أن المستودع موجود:

```bash
# احذف الـ remote القديم
git remote remove origin

# أضف الـ remote الصحيح
git remote add origin https://github.com/omom04922-spec/SANAD-add.git

# تحقق من الـ remote
git remote -v

# ارفع الملفات
git push -u origin main
```

---

## 🔐 إذا طُلب منك تسجيل الدخول

### Windows

سيظهر لك نافذة تسجيل دخول GitHub تلقائياً.

أو استخدم Personal Access Token:

1. اذهب إلى: https://github.com/settings/tokens
2. اضغط **"Generate new token"** → **"Generate new token (classic)"**
3. اختر الصلاحيات:
   - ✅ repo (كل الصلاحيات)
4. اضغط **"Generate token"**
5. انسخ الـ Token (ستراه مرة واحدة فقط!)

ثم استخدمه بدلاً من كلمة المرور:

```bash
git push -u origin main
# Username: omom04922-spec
# Password: [الصق الـ Token هنا]
```

---

## 📋 الأوامر الكاملة (نسخ ولصق)

```bash
# 1. تأكد من المسار
cd C:\Users\MOHAMMED_PC\Desktop\mohammed\sanad_app

# 2. تحقق من حالة Git
git status

# 3. تحقق من الـ remote
git remote -v

# 4. إذا لم يكن هناك remote، أضفه
git remote add origin https://github.com/omom04922-spec/SANAD-add.git

# 5. ارفع الملفات
git push -u origin main
```

---

## ✅ التحقق من النجاح

بعد الرفع بنجاح، يجب أن ترى:

```
Enumerating objects: 136, done.
Counting objects: 100% (136/136), done.
Delta compression using up to 8 threads
Compressing objects: 100% (130/130), done.
Writing objects: 100% (136/136), 1.23 MiB | 2.45 MiB/s, done.
Total 136 (delta 45), reused 0 (delta 0), pack-reused 0
remote: Resolving deltas: 100% (45/45), done.
To https://github.com/omom04922-spec/SANAD-add.git
 * [new branch]      main -> main
Branch 'main' set up to track remote branch 'main' from 'origin'.
```

ثم اذهب إلى:
https://github.com/omom04922-spec/SANAD-add

يجب أن ترى جميع ملفات المشروع!

---

## 🔄 التحديثات المستقبلية

بعد رفع المشروع لأول مرة، للتحديثات المستقبلية:

```bash
# 1. إضافة التغييرات
git add .

# 2. عمل Commit
git commit -m "وصف التغييرات"

# 3. رفع التحديثات
git push
```

---

## 📁 ما تم رفعه

تم رفع 136 ملف تشمل:

### الكود الأساسي
- ✅ جميع ملفات Dart في `lib/`
- ✅ ملفات Android في `android/`
- ✅ ملفات iOS في `ios/`
- ✅ ملفات الاختبار في `test/`

### الإعدادات
- ✅ `pubspec.yaml` - التبعيات
- ✅ `analysis_options.yaml` - قواعد الكود
- ✅ `.gitignore` - الملفات المستبعدة

### التوثيق
- ✅ `README.md` - الوثائق الرئيسية
- ✅ جميع ملفات الـ MD الأخرى
- ✅ ملفات Supabase Setup

### الأصول
- ✅ `Logo.jpg` - شعار التطبيق

---

## 🚫 ما لم يتم رفعه (محمي بـ .gitignore)

- ❌ `build/` - ملفات البناء
- ❌ `.dart_tool/` - أدوات Dart
- ❌ `*.iml` - ملفات IDE
- ❌ `.gradle/` - ملفات Gradle المؤقتة
- ❌ `local.properties` - إعدادات محلية

---

## 💡 نصائح

### 1. حماية المعلومات الحساسة

⚠️ **مهم جداً**: تأكد من عدم رفع:
- مفاتيح API
- كلمات المرور
- بيانات اعتماد Supabase

حالياً، مفاتيح Supabase موجودة في:
```
lib/core/constants/app_constants.dart
```

**للإنتاج**: انقل هذه المفاتيح إلى متغيرات بيئة.

### 2. استخدام Branches

للميزات الجديدة:
```bash
# إنشاء فرع جديد
git checkout -b feature/new-feature

# العمل على الميزة...

# رفع الفرع
git push -u origin feature/new-feature
```

### 3. Pull Requests

للعمل الجماعي، استخدم Pull Requests بدلاً من Push مباشر إلى `main`.

---

## 🆘 حل المشاكل الشائعة

### المشكلة: "Repository not found"

**الحل**: المستودع غير موجود على GitHub. أنشئه أولاً.

### المشكلة: "Permission denied"

**الحل**: 
1. تحقق من اسم المستخدم
2. استخدم Personal Access Token
3. تأكد من صلاحيات الـ Token

### المشكلة: "Updates were rejected"

**الحل**:
```bash
# اسحب التغييرات أولاً
git pull origin main --rebase

# ثم ارفع
git push
```

### المشكلة: "fatal: refusing to merge unrelated histories"

**الحل**:
```bash
git pull origin main --allow-unrelated-histories
git push
```

---

## 📞 الدعم

إذا واجهت أي مشكلة:
1. تحقق من أن المستودع موجود على GitHub
2. تأكد من صلاحيات الوصول
3. استخدم Personal Access Token إذا لزم الأمر

---

## ✨ بعد الرفع بنجاح

يمكنك:
1. ✅ مشاركة رابط المشروع
2. ✅ دعوة مطورين آخرين
3. ✅ إعداد GitHub Actions للـ CI/CD
4. ✅ إضافة Badges إلى README
5. ✅ إنشاء Releases

---

**رابط المشروع المتوقع**:
https://github.com/omom04922-spec/SANAD-add

🎉 بالتوفيق!
