# حل مشكلة رفع المشروع إلى GitHub

## المشكلة
```
remote: Repository not found.
fatal: repository 'https://github.com/omom04922-spec/SANAD-add.git/' not found
```

هذا الخطأ يحدث لأن المستودع **خاص** ويحتاج إلى مصادقة صحيحة.

---

## الحل السريع - استخدام GitHub CLI (الأسهل)

### الخطوة 1: تثبيت GitHub CLI
قم بتحميل وتثبيت GitHub CLI من:
https://cli.github.com/

### الخطوة 2: تسجيل الدخول
```bash
gh auth login
```
اختر:
- GitHub.com
- HTTPS
- Yes (authenticate Git)
- Login with a web browser

### الخطوة 3: رفع المشروع
```bash
git push -u origin main --force
```

---

## الحل البديل - Personal Access Token

### الخطوة 1: إنشاء Token

1. اذهب إلى: https://github.com/settings/tokens
2. اضغط على **"Generate new token"** → **"Generate new token (classic)"**
3. أعط Token اسم مثل: `SANAD-App-Upload`
4. اختر Scopes:
   - ✅ `repo` (كل الصلاحيات)
5. اضغط **"Generate token"**
6. **انسخ Token فوراً** (لن تراه مرة أخرى!)

### الخطوة 2: استخدام Token في Git

**الطريقة 1: تغيير URL المستودع**
```bash
git remote set-url origin https://YOUR_TOKEN@github.com/omom04922-spec/SANAD-add.git
```
استبدل `YOUR_TOKEN` بالـ Token الذي نسخته.

**الطريقة 2: استخدام Token عند Push**
```bash
git push https://YOUR_TOKEN@github.com/omom04922-spec/SANAD-add.git main
```

---

## الحل الثالث - حفظ Credentials في Windows

### استخدام Git Credential Manager
```bash
git config --global credential.helper wincred
git push -u origin main
```
سيطلب منك اسم المستخدم وكلمة المرور:
- **Username**: omom04922-spec
- **Password**: استخدم Personal Access Token (ليس كلمة مرور GitHub!)

---

## التحقق من نجاح الرفع

بعد الرفع الناجح، تحقق من:
```bash
git remote -v
git log --oneline -5
```

وافتح المستودع في المتصفح:
https://github.com/omom04922-spec/SANAD-add

---

## ملاحظات مهمة

1. **لا تستخدم كلمة مرور GitHub العادية** - لن تعمل مع المستودعات الخاصة
2. **احفظ Token في مكان آمن** - لن تستطيع رؤيته مرة أخرى
3. **Token له صلاحية انتهاء** - قد تحتاج لتجديده لاحقاً
4. **لا تشارك Token مع أحد** - هو مثل كلمة المرور

---

## الأوامر الكاملة (بعد حل المصادقة)

```bash
# إضافة الملفات الجديدة
git add GITHUB_AUTH_FIX.md GITHUB_UPLOAD_GUIDE.md GITHUB_AUTH_SOLUTION.md

# عمل commit
git commit -m "docs: Add GitHub authentication guides"

# رفع المشروع (مع force لأن remote فيه README)
git push -u origin main --force
```

---

## إذا استمرت المشكلة

تحقق من:
1. اسم المستودع صحيح: `SANAD-add`
2. اسم المستخدم صحيح: `omom04922-spec`
3. المستودع موجود فعلاً على GitHub
4. لديك صلاحيات الكتابة على المستودع
