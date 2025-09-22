# 🔧 دليل حل مشاكل Supabase

## 🚨 المشاكل الشائعة والحلول

### 1️⃣ خطأ `ERR_NAME_NOT_RESOLVED`

#### **المشكلة:**
```
GET https://sb_secret_0fqjDBlcFvABRBPFfdErJw_tkhgzg-i.supabase.co/rest/v1/patients
net::ERR_NAME_NOT_RESOLVED
```

#### **السبب:**
- عنوان Supabase غير صحيح
- العنوان يحتوي على `sb_secret_` في البداية (غير صحيح)

#### **الحل:**
1. اذهب إلى [لوحة تحكم Supabase](https://supabase.com/dashboard)
2. اختر مشروعك
3. اذهب إلى **Settings** → **API**
4. انسخ **Project URL** الصحيح
5. يجب أن يكون العنوان بهذا الشكل:
   ```
   https://[project-id].supabase.co
   ```
   **وليس:**
   ```
   https://sb_secret_[project-id].supabase.co
   ```

---

### 2️⃣ خطأ `Failed to fetch`

#### **المشكلة:**
```
TypeError: Failed to fetch
```

#### **الأسباب المحتملة:**
- مشكلة في الاتصال بالإنترنت
- عنوان Supabase غير صحيح
- مشكلة في CORS
- مشكلة في مفتاح API

#### **الحلول:**
1. **تحقق من الاتصال بالإنترنت**
2. **تحقق من عنوان Supabase:**
   ```javascript
   const SUPABASE_URL = "https://[project-id].supabase.co";
   ```
3. **تحقق من مفتاح API:**
   ```javascript
   const SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...";
   ```

---

### 3️⃣ خطأ `401 Unauthorized`

#### **المشكلة:**
```
401 Unauthorized
```

#### **السبب:**
- مفتاح API غير صحيح
- مفتاح API منتهي الصلاحية
- مشكلة في صلاحيات API

#### **الحل:**
1. اذهب إلى **Settings** → **API**
2. انسخ **anon public** key الجديد
3. تأكد من تفعيل **Row Level Security (RLS)**

---

### 4️⃣ خطأ `404 Not Found`

#### **المشكلة:**
```
404 Not Found
```

#### **السبب:**
- الجداول غير موجودة في قاعدة البيانات
- اسم الجدول غير صحيح

#### **الحل:**
1. اذهب إلى **Table Editor**
2. تأكد من وجود الجداول التالية:
   - `patients`
   - `lab_requests`
   - `lab_results`
   - `radiology_requests`
   - `radiology_results`

---

## 🛠️ خطوات التشخيص

### 1️⃣ استخدام ملف التشخيص
```bash
افتح diagnose-supabase.html في المتصفح
```

### 2️⃣ اختبار الاتصال
1. أدخل عنوان Supabase الصحيح
2. أدخل مفتاح API الصحيح
3. اضغط "اختبار الاتصال"

### 3️⃣ اختبار الجداول
1. اضغط "اختبار الجداول"
2. تحقق من وجود جميع الجداول المطلوبة

### 4️⃣ اختبار الصلاحيات
1. اضغط "تشخيص شامل"
2. تحقق من صلاحيات القراءة والكتابة

---

## 📋 قائمة التحقق

### ✅ قبل البدء:
- [ ] عنوان Supabase صحيح
- [ ] مفتاح API صحيح
- [ ] الاتصال بالإنترنت يعمل
- [ ] الجداول موجودة في قاعدة البيانات
- [ ] RLS مفعل
- [ ] صلاحيات API صحيحة

### ✅ بعد التصحيح:
- [ ] اختبار الاتصال نجح
- [ ] اختبار الجداول نجح
- [ ] اختبار الصلاحيات نجح
- [ ] إضافة مريض تجريبي نجحت

---

## 🔗 روابط مفيدة

- [لوحة تحكم Supabase](https://supabase.com/dashboard)
- [وثائق Supabase](https://supabase.com/docs)
- [دليل API](https://supabase.com/docs/guides/api)
- [دليل RLS](https://supabase.com/docs/guides/auth/row-level-security)

---

## 📞 الدعم

إذا استمرت المشاكل:
1. تحقق من سجلات المتصفح (F12)
2. استخدم ملف التشخيص
3. تحقق من لوحة تحكم Supabase
4. تأكد من إعدادات المشروع

---

## 🎯 العنوان الصحيح

**مثال على العنوان الصحيح:**
```
https://abcdefghijklmnop.supabase.co
```

**مثال على العنوان الخاطئ:**
```
https://sb_secret_abcdefghijklmnop.supabase.co
```

**مثال على مفتاح API:**
```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYzNDU2Nzg5MCwiZXhwIjoxOTUwMTQzODkwfQ.example_signature_here
```