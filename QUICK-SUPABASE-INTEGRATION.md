# دليل التكامل السريع مع Supabase

## 🚀 ربط جميع الأقسام مع Supabase

### الملفات المطلوب ربطها:

1. ✅ **index2.html** - طوارئ الأطفال (مكتمل)
2. ✅ **pharmacy-emergency.html** - صيدلية الطوارئ (مكتمل)
3. ✅ **deepseek_html_20250916_f77a92.html** - قسم الطوارئ (مكتمل)
4. ✅ **children-emergency.html** - طوارئ الأطفال (مكتمل)
5. ✅ **women-emergency.html** - طوارئ النسائية (مكتمل)

### الأقسام المتبقية:

6. **lab2.html** - المختبر
7. **radiology.html** - الأشعة
8. **ultrasound.html** - السونار
9. **surgery.html** - العمليات
10. **nicu.html** - العناية المركزة للأطفال
11. **nicu_sterile.html** - العناية المركزة المعقمة
12. **delivery-room.html** - غرفة الولادة
13. **obstetrics-wards.html** - أجنحة النسائية
14. **pediatrics-unit.html** - وحدة الأطفال
15. **consultation.html** - الاستشارات
16. **dental.html** - الأسنان
17. **rcu.html** - العناية المركزة
18. **admin.html** - الإدارة

## 📋 خطوات الربط السريع:

### 1. إضافة Supabase إلى أي ملف HTML:

```html
<!-- إضافة هذا السطر بعد Firebase -->
<script type="module" src="supabase-integration.js"></script>
```

### 2. إضافة المتغيرات:

```javascript
// متغيرات Supabase
let supabaseClient = null;
let useSupabase = false;

// تهيئة Supabase
async function initializeSupabase() {
  try {
    if (window.SupabaseAPI) {
      supabaseClient = window.SupabaseAPI;
      console.log('✅ تم تحميل Supabase API');
      
      // اختبار الاتصال
      const testResult = await supabaseClient.getAllPatients();
      if (testResult !== null) {
        useSupabase = true;
        console.log('✅ تم تفعيل Supabase');
      }
    }
  } catch (error) {
    console.error('❌ خطأ في تهيئة Supabase:', error);
    useSupabase = false;
  }
}

// تهيئة Supabase عند تحميل الصفحة
setTimeout(initializeSupabase, 1000);
```

### 3. تعديل وظائف الحفظ:

```javascript
// مثال: حفظ مريض
async function savePatient(patientData) {
  if (useSupabase && supabaseClient) {
    // استخدام Supabase
    const result = await supabaseClient.addPatient(patientData);
    if (result) {
      console.log('✅ تم حفظ المريض في Supabase');
      return result;
    }
  }
  
  // العودة إلى Firebase في حالة فشل Supabase
  return db.collection("patients").add(patientData);
}
```

### 4. تعديل وظائف التحميل:

```javascript
// مثال: تحميل المرضى
async function loadPatients() {
  if (useSupabase && supabaseClient) {
    // استخدام Supabase
    const patients = await supabaseClient.getAllPatients();
    if (patients) {
      console.log('📊 تم تحميل المرضى من Supabase');
      return patients;
    }
  }
  
  // العودة إلى Firebase
  return db.collection("patients").get();
}
```

## 🔧 استخدام الملفات المساعدة:

### 1. استخدام `supabase-universal-integration.js`:

```html
<script type="module" src="supabase-universal-integration.js"></script>
```

```javascript
// استخدام الدوال الشاملة
const patients = await window.SupabaseUniversal.getPatientsByDepartment('children');
const stats = await window.SupabaseUniversal.getDepartmentStats('emergency');
```

### 2. استخدام `supabase-quick-integration.js`:

```html
<script type="module" src="supabase-quick-integration.js"></script>
```

```javascript
// استخدام الدوال السريعة
const data = await window.SupabaseIntegration.loadAllData();
const result = await window.SupabaseIntegration.saveDataToSupabase(patientData, 'patient');
```

## 📊 الدوال المتوفرة:

### إدارة المرضى:
- `addPatient(patientData)` - إضافة مريض
- `getAllPatients()` - جلب جميع المرضى
- `getPatientsByDepartment(department)` - جلب المرضى حسب القسم
- `updatePatient(id, data)` - تحديث مريض
- `deletePatient(id)` - حذف مريض

### إدارة طلبات المختبر:
- `sendLabRequest(data)` - إرسال طلب مختبر
- `getAllLabRequests()` - جلب جميع طلبات المختبر
- `getLabRequestsByDepartment(department)` - جلب طلبات المختبر حسب القسم

### إدارة طلبات الصيدلية:
- `sendPharmacyOrder(data)` - إرسال طلب صيدلية
- `getAllPharmacyOrders()` - جلب جميع طلبات الصيدلية
- `getPharmacyOrdersByDepartment(department)` - جلب طلبات الصيدلية حسب القسم

### إدارة الإشعارات:
- `addNotification(data)` - إضافة إشعار
- `getNotifications(department)` - جلب الإشعارات
- `markNotificationAsRead(id)` - تحديد إشعار كمقروء

### الإحصائيات:
- `getDepartmentStats(department)` - إحصائيات القسم
- `getHospitalStats()` - إحصائيات المستشفى

## 🎯 مثال كامل:

```javascript
// تهيئة Supabase
async function initializeSupabase() {
  try {
    if (window.SupabaseAPI) {
      supabaseClient = window.SupabaseAPI;
      console.log('✅ تم تحميل Supabase API');
      
      const testResult = await supabaseClient.getAllPatients();
      if (testResult !== null) {
        useSupabase = true;
        console.log('✅ تم تفعيل Supabase');
      }
    }
  } catch (error) {
    console.error('❌ خطأ في تهيئة Supabase:', error);
    useSupabase = false;
  }
}

// تحميل البيانات
async function loadData() {
  if (useSupabase && supabaseClient) {
    try {
      const [patients, labRequests, pharmacyOrders] = await Promise.all([
        supabaseClient.getAllPatients(),
        supabaseClient.getAllLabRequests(),
        supabaseClient.getAllPharmacyOrders()
      ]);
      
      console.log('📊 تم تحميل البيانات من Supabase');
      return { patients, labRequests, pharmacyOrders };
    } catch (error) {
      console.error('خطأ في تحميل البيانات:', error);
      return null;
    }
  }
  return null;
}

// حفظ البيانات
async function saveData(data, type) {
  if (useSupabase && supabaseClient) {
    try {
      let result;
      switch (type) {
        case 'patient':
          result = await supabaseClient.addPatient(data);
          break;
        case 'lab_request':
          result = await supabaseClient.sendLabRequest(data);
          break;
        case 'pharmacy_order':
          result = await supabaseClient.sendPharmacyOrder(data);
          break;
      }
      
      if (result) {
        console.log('✅ تم حفظ البيانات في Supabase');
        return result;
      }
    } catch (error) {
      console.error('خطأ في حفظ البيانات:', error);
    }
  }
  
  // العودة إلى Firebase
  return saveToFirebase(data, type);
}

// تهيئة عند تحميل الصفحة
setTimeout(initializeSupabase, 1000);
```

## 🔍 اختبار التكامل:

### 1. فتح صفحة الاختبار:
```bash
open supabase-test.html
```

### 2. إدخال المفتاح العام من Supabase

### 3. تشغيل الاختبارات المختلفة

### 4. مراقبة النتائج في وحدة التحكم

## 📝 ملاحظات مهمة:

1. **تأكد من تحديث المفتاح العام** في `supabase-integration.js`
2. **اختبر الاتصال** قبل النشر
3. **احتفظ بـ Firebase كنسخة احتياطية**
4. **راقب سجلات الأخطاء** في وحدة التحكم
5. **اختبر جميع الوظائف** بعد الربط

## 🚨 استكشاف الأخطاء:

### مشاكل شائعة:

1. **خطأ في الاتصال:**
   - تحقق من صحة URL والمفتاح
   - تأكد من إعدادات CORS

2. **خطأ في الصلاحيات:**
   - تحقق من سياسات RLS في Supabase
   - تأكد من صحة المفتاح

3. **خطأ في البيانات:**
   - تحقق من تنسيق البيانات
   - تأكد من وجود الجداول

### سجلات الأخطاء:
```javascript
// تفعيل سجلات مفصلة
console.log('Supabase client:', supabaseClient);
console.log('Use Supabase:', useSupabase);
```

---

**ملاحظة:** هذا الدليل يوفر طريقة سريعة لربط جميع الأقسام مع Supabase. تأكد من اختبار كل قسم بشكل منفصل قبل النشر.
