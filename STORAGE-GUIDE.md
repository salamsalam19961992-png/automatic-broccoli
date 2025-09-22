# 📁 دليل استخدام سياسات التخزين - Supabase Storage

## 🎯 **نظرة عامة**

تم إضافة سياسات التخزين الشاملة لنظام إدارة المستشفى لتمكين رفع وإدارة الملفات الطبية بأمان.

---

## 🗂️ **Buckets المتاحة**

### 1️⃣ **المستندات الطبية العامة** (`medical-documents`)
- **الوصف:** للمستندات الطبية العامة
- **الوصول:** عام للقراءة، مسجل للكتابة
- **الملفات المسموحة:** PDF, DOC, DOCX, JPG, JPEG, PNG, GIF
- **المجلدات:** public, general, documents

### 2️⃣ **صور الأشعة** (`radiology-images`)
- **الوصف:** لصور الأشعة والفحوصات الشعاعية
- **الوصول:** عام للقراءة، مسجل للكتابة
- **الملفات المسموحة:** JPG, JPEG, PNG, DCM, TIFF
- **المجلدات:** public, radiology, xray

### 3️⃣ **صور الموجات فوق الصوتية** (`ultrasound-images`)
- **الوصف:** لصور السونار والموجات فوق الصوتية
- **الوصول:** عام للقراءة، مسجل للكتابة
- **الملفات المسموحة:** JPG, JPEG, PNG, GIF
- **المجلدات:** public, ultrasound, sonar

### 4️⃣ **مستندات التمريض** (`nursing-documents`)
- **الوصف:** لمستندات التمريض والرعاية
- **الوصول:** عام للقراءة، مسجل للكتابة
- **الملفات المسموحة:** PDF, DOC, DOCX, JPG, JPEG, PNG, TXT, XLSX
- **المجلدات:** public, nursing, documents

### 5️⃣ **صور المرضى** (`patient-photos`) - **خاص**
- **الوصف:** لصور المرضى الشخصية
- **الوصول:** مسجل فقط (خاص)
- **الملفات المسموحة:** JPG, JPEG, PNG

### 6️⃣ **التقارير الطبية** (`medical-reports`) - **خاص**
- **الوصف:** للتقارير الطبية السرية
- **الوصول:** مسجل فقط (خاص)
- **الملفات المسموحة:** PDF, DOC, DOCX, JPG, JPEG, PNG

---

## 🚀 **كيفية الاستخدام**

### 📤 **رفع الملفات**

#### **1. رفع صورة أشعة:**
```javascript
// في ملف radiology.html
const fileInput = document.getElementById('radiology-images');
const file = fileInput.files[0];

if (file) {
  const result = await window.SupabaseAPI.uploadRadiologyImage(
    file, 
    patientId, 
    'chest-xray'
  );
  
  if (result) {
    console.log('تم رفع الصورة:', result.url);
    // حفظ رابط الصورة في قاعدة البيانات
  }
}
```

#### **2. رفع صورة موجات فوق صوتية:**
```javascript
// في ملف ultrasound.html
const fileInput = document.getElementById('ultrasound-images');
const file = fileInput.files[0];

if (file) {
  const result = await window.SupabaseAPI.uploadUltrasoundImage(
    file, 
    patientId, 
    'abdominal-ultrasound'
  );
  
  if (result) {
    console.log('تم رفع الصورة:', result.url);
  }
}
```

#### **3. رفع مستند تمريض:**
```javascript
// في ملف saooon.html
const fileInput = document.getElementById('fileUpload');
const file = fileInput.files[0];

if (file) {
  const result = await window.SupabaseAPI.uploadNursingDocument(
    file, 
    'nursing-report'
  );
  
  if (result) {
    console.log('تم رفع المستند:', result.url);
  }
}
```

#### **4. رفع مستند طبي عام:**
```javascript
const result = await window.SupabaseAPI.uploadMedicalDocument(
  file, 
  'lab-report', 
  patientId
);
```

#### **5. رفع صورة مريض:**
```javascript
const result = await window.SupabaseAPI.uploadPatientPhoto(
  file, 
  patientId
);
```

### 📥 **جلب الملفات**

#### **1. جلب قائمة الملفات:**
```javascript
// جلب جميع الملفات من bucket
const files = await window.SupabaseAPI.listFiles('radiology-images');

// جلب ملفات من مجلد معين
const files = await window.SupabaseAPI.listFiles('radiology-images', 'public');
```

#### **2. الحصول على رابط الملف:**
```javascript
const fileUrl = await window.SupabaseAPI.getFileUrl(
  'radiology-images', 
  'public/image.jpg'
);
```

### 🗑️ **حذف الملفات**

```javascript
const success = await window.SupabaseAPI.deleteFile(
  'radiology-images', 
  'public/old-image.jpg'
);

if (success) {
  console.log('تم حذف الملف بنجاح');
}
```

---

## 🔒 **الأمان والحماية**

### ✅ **الملفات المسموحة:**
- **الصور:** JPG, JPEG, PNG, GIF, TIFF, DCM
- **المستندات:** PDF, DOC, DOCX, TXT, XLSX

### ❌ **الملفات المحظورة:**
- **الملفات التنفيذية:** EXE, BAT, CMD, SCR, PIF, COM
- **الملفات البرمجية:** VBS, JS, JAR
- **الملفات المشبوهة:** أي ملف بامتداد مزدوج

### 🛡️ **سياسات الأمان:**
1. **القراءة العامة:** للملفات الطبية العامة
2. **الكتابة المسجلة:** فقط للمستخدمين المسجلين
3. **الملفات الخاصة:** صور المرضى والتقارير الطبية
4. **تقييد المجلدات:** فقط المجلدات المحددة

---

## 📋 **خطوات التطبيق**

### 1️⃣ **إعداد قاعدة البيانات:**
```sql
-- في Supabase SQL Editor
-- انسخ محتوى storage-policies.sql
```

### 2️⃣ **تحديث الملفات:**
- تم تحديث `supabase-integration.js` بدوال التخزين
- تم تحديث `complete-database-fix.sql` بسياسات التخزين

### 3️⃣ **استخدام الدوال:**
```javascript
// تأكد من تحميل supabase-integration.js
if (window.SupabaseAPI) {
  // استخدم دوال التخزين
  const result = await window.SupabaseAPI.uploadRadiologyImage(file, patientId, examType);
}
```

---

## 🎯 **أمثلة عملية**

### **مثال 1: رفع صور الأشعة**
```javascript
// في radiology.html
async function uploadRadiologyImages() {
  const fileInput = document.getElementById('radiology-images');
  const files = fileInput.files;
  
  const uploadPromises = [];
  
  for (let i = 0; i < files.length; i++) {
    const file = files[i];
    const uploadPromise = window.SupabaseAPI.uploadRadiologyImage(
      file, 
      patientId, 
      examType
    );
    uploadPromises.push(uploadPromise);
  }
  
  try {
    const results = await Promise.all(uploadPromises);
    console.log('تم رفع جميع الصور:', results);
    
    // حفظ روابط الصور في قاعدة البيانات
    const imageUrls = results.map(result => result.url);
    await saveRadiologyReport(patientId, imageUrls);
    
  } catch (error) {
    console.error('خطأ في رفع الصور:', error);
  }
}
```

### **مثال 2: رفع مستندات التمريض**
```javascript
// في saooon.html
async function uploadNursingFiles() {
  const fileInput = document.getElementById('fileUpload');
  const files = fileInput.files;
  
  for (let i = 0; i < files.length; i++) {
    const file = files[i];
    const result = await window.SupabaseAPI.uploadNursingDocument(
      file, 
      'nursing-document'
    );
    
    if (result) {
      // إضافة الملف إلى القائمة
      addFileToList(file.name, result.url);
    }
  }
}
```

### **مثال 3: رفع صورة مريض**
```javascript
// في أي ملف HTML
async function uploadPatientPhoto() {
  const fileInput = document.getElementById('patient-photo');
  const file = fileInput.files[0];
  
  if (file) {
    const result = await window.SupabaseAPI.uploadPatientPhoto(
      file, 
      patientId
    );
    
    if (result) {
      // تحديث صورة المريض في الواجهة
      document.getElementById('patient-image').src = result.url;
      
      // حفظ رابط الصورة في قاعدة البيانات
      await window.SupabaseAPI.updatePatient(patientId, {
        photo_url: result.url
      });
    }
  }
}
```

---

## 🔧 **استكشاف الأخطاء**

### **خطأ: "Bucket not found"**
```javascript
// تأكد من إنشاء bucket أولاً
// شغل storage-policies.sql في Supabase
```

### **خطأ: "Access denied"**
```javascript
// تأكد من تسجيل الدخول
// تأكد من صلاحيات المستخدم
```

### **خطأ: "File type not allowed"**
```javascript
// تأكد من نوع الملف
// استخدم فقط الملفات المسموحة
```

### **خطأ: "File too large"**
```javascript
// تحقق من حجم الملف
// الحد الأقصى: 10MB للملفات العادية، 50MB للصور الطبية
```

---

## 📊 **إحصائيات التخزين**

### **الحدود:**
- **حجم الملف الواحد:** 50MB كحد أقصى
- **عدد الملفات:** غير محدود
- **إجمالي التخزين:** حسب خطة Supabase

### **التحسينات:**
- **ضغط الصور:** قبل الرفع لتوفير المساحة
- **تسمية الملفات:** استخدام أسماء وصفية
- **تنظيم المجلدات:** حسب النوع والتاريخ

---

## 🎉 **الخلاصة**

تم إعداد نظام تخزين شامل وآمن لجميع الملفات الطبية مع:

✅ **6 buckets متخصصة**  
✅ **سياسات أمان متقدمة**  
✅ **دوال JavaScript جاهزة**  
✅ **دعم جميع أنواع الملفات الطبية**  
✅ **حماية من الملفات الخطيرة**  
✅ **تنظيم المجلدات**  

**النظام جاهز للاستخدام! 🏥📁**
