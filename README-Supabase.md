# تكامل Supabase مع نظام إدارة المستشفى

## 📋 نظرة عامة

هذا المشروع يوفر تكامل كامل مع Supabase لإدارة بيانات المستشفى، بما في ذلك المرضى، طلبات المختبر، الأشعة، السونار، خطط العلاج، طلبات الصيدلية، والإشعارات.

## 🗄️ قاعدة البيانات

### الجداول المتوفرة:

1. **`patients`** - جدول المرضى
2. **`lab_requests`** - طلبات المختبر
3. **`lab_results`** - نتائج المختبر
4. **`xray_requests`** - طلبات الأشعة
5. **`xray_results`** - نتائج الأشعة
6. **`ultrasound_requests`** - طلبات السونار
7. **`ultrasound_results`** - نتائج السونار
8. **`treatment_plans`** - خطط العلاج
9. **`pharmacy_orders`** - طلبات الصيدلية
10. **`notifications`** - الإشعارات
11. **`users`** - المستخدمين
12. **`pharmacy_inventory`** - مخزون الصيدلية

## 🚀 الإعداد والتشغيل

### 1. إنشاء قاعدة البيانات

1. انتقل إلى [Supabase](https://supabase.com)
2. أنشئ مشروع جديد
3. انتقل إلى SQL Editor
4. انسخ محتوى ملف `supabase-schema.sql` والصقه
5. اضغط على "Run" لإنشاء الجداول

### 2. الحصول على المفاتيح

1. انتقل إلى Settings > API
2. انسخ:
   - **Project URL** (مثل: `https://your-project.supabase.co`)
   - **anon public key** (المفتاح العام)

### 3. تحديث الملفات

#### في `supabase-integration.js`:
```javascript
const SUPABASE_URL = "https://your-project.supabase.co";
const SUPABASE_ANON_KEY = "your-anon-public-key";
```

#### في `supabase-test.html`:
```html
<input type="text" class="form-control" id="supabase-key" 
       value="your-anon-public-key">
```

## 📁 الملفات المتوفرة

### 1. `supabase-schema.sql`
- يحتوي على جميع الجداول والفهارس والدوال
- يشمل بيانات تجريبية للإ testing
- يحتوي على سياسات الأمان (RLS)

### 2. `supabase-integration.js`
- مكتبة JavaScript كاملة للتعامل مع Supabase
- دوال لجميع العمليات (إضافة، تحديث، حذف، جلب)
- دوال مساعدة للتحويل والتنسيق

### 3. `supabase-test.html`
- صفحة اختبار تفاعلية
- واجهة مستخدم لاختبار جميع الوظائف
- عرض النتائج في الوقت الفعلي

## 🔧 الاستخدام

### 1. تحميل المكتبة

```html
<script type="module">
    import './supabase-integration.js';
</script>
```

### 2. إضافة مريض جديد

```javascript
const patientData = {
    name: "أحمد محمد",
    gender: "male",
    dateOfBirth: "2010-01-01",
    mobile: "0790000000",
    address: "عمان، الأردن",
    nationalId: "1234567890",
    age: 14,
    temperature: 37.5,
    weight: 45,
    bloodPressure: "120/80",
    pulse: 80,
    oxygenSaturation: 98,
    symptoms: "حمى، صداع",
    chronicDiseases: "لا توجد",
    previousSurgeries: "لا توجد",
    department: "children",
    priority: "medium",
    status: "waiting"
};

const newPatient = await window.SupabaseAPI.addPatient(patientData);
```

### 3. إرسال طلب مختبر

```javascript
const labRequestData = {
    patientId: "patient-id-here",
    patientName: "أحمد محمد",
    patientAge: 14,
    patientGender: "male",
    testType: "صورة دم كاملة",
    urgency: "normal",
    priority: "medium",
    notes: "فحص روتيني",
    requestedBy: "د. سارة أحمد",
    department: "طوارئ الأطفال"
};

const labRequest = await window.SupabaseAPI.sendLabRequest(labRequestData);
```

### 4. حفظ نتيجة مختبر

```javascript
const labResultData = {
    labRequestId: "lab-request-id-here",
    patientId: "patient-id-here",
    patientName: "أحمد محمد",
    testType: "صورة دم كاملة",
    results: {
        Hemoglobin: 13.5,
        WBC: 6000,
        RBC: 4.5,
        Platelets: 250000
    },
    allNormal: true,
    technician: "فني المختبر"
};

const labResult = await window.SupabaseAPI.saveLabResult(labResultData);
```

## 🧪 الاختبار

### 1. فتح صفحة الاختبار

```bash
# افتح supabase-test.html في المتصفح
open supabase-test.html
```

### 2. إدخال المفتاح العام

- أدخل المفتاح العام من Supabase في الحقل المخصص

### 3. تشغيل الاختبارات

- انقر على الأزرار المختلفة لاختبار الوظائف
- راقب النتائج في منطقة "نتائج الاختبار"

## 📊 الدوال المتوفرة

### إدارة المرضى
- `addPatient(patientData)` - إضافة مريض جديد
- `getAllPatients()` - جلب جميع المرضى
- `getPatientById(patientId)` - جلب مريض بالمعرف
- `updatePatient(patientId, updateData)` - تحديث مريض
- `deletePatient(patientId)` - حذف مريض

### إدارة طلبات المختبر
- `sendLabRequest(labRequestData)` - إرسال طلب مختبر
- `getAllLabRequests()` - جلب جميع طلبات المختبر
- `getPendingLabRequests()` - جلب الطلبات المعلقة
- `updateLabRequestStatus(requestId, status)` - تحديث حالة الطلب

### إدارة نتائج المختبر
- `saveLabResult(labResultData)` - حفظ نتيجة مختبر
- `getAllLabResults()` - جلب جميع النتائج
- `getPatientLabResults(patientId)` - جلب نتائج مريض معين

### إدارة طلبات الأشعة
- `sendXrayRequest(xrayRequestData)` - إرسال طلب أشعة
- `getAllXrayRequests()` - جلب جميع طلبات الأشعة

### إدارة طلبات السونار
- `sendUltrasoundRequest(ultrasoundRequestData)` - إرسال طلب سونار
- `getAllUltrasoundRequests()` - جلب جميع طلبات السونار

### إدارة خطط العلاج
- `addTreatmentPlan(treatmentData)` - إضافة خطة علاج
- `getAllTreatmentPlans()` - جلب جميع خطط العلاج
- `updateTreatmentPlanStatus(treatmentId, status)` - تحديث حالة خطة العلاج

### إدارة طلبات الصيدلية
- `sendPharmacyOrder(pharmacyOrderData)` - إرسال طلب صيدلية
- `getAllPharmacyOrders()` - جلب جميع طلبات الصيدلية
- `updatePharmacyOrderStatus(orderId, status)` - تحديث حالة طلب الصيدلية

### إدارة الإشعارات
- `addNotification(notificationData)` - إضافة إشعار
- `getNotifications(department)` - جلب الإشعارات
- `markNotificationAsRead(notificationId)` - تحديد إشعار كمقروء

## 🔒 الأمان

### Row Level Security (RLS)
- تم تفعيل RLS على جميع الجداول
- يمكن تخصيص السياسات حسب الحاجة
- سياسات افتراضية تسمح بالقراءة والكتابة لجميع المستخدمين

### تحديث السياسات
```sql
-- مثال: تقييد الوصول للمرضى حسب القسم
CREATE POLICY "Department access" ON patients
FOR ALL USING (department = current_setting('app.department'));
```

## 📈 الأداء

### الفهارس
- تم إنشاء فهارس على جميع الحقول المهمة
- فهارس مركبة للاستعلامات المعقدة
- فهارس للتواريخ والأوقات

### الدوال المساعدة
- `get_hospital_stats()` - إحصائيات سريعة
- `search_patients(search_term)` - البحث في المرضى
- `cleanup_old_data()` - تنظيف البيانات القديمة

## 🛠️ الصيانة

### تنظيف البيانات
```sql
-- تشغيل دالة التنظيف
SELECT cleanup_old_data();
```

### النسخ الاحتياطي
- استخدم أدوات Supabase للنسخ الاحتياطي
- أو استخدم pg_dump للنسخ المحلية

## 🐛 استكشاف الأخطاء

### مشاكل شائعة:

1. **خطأ في الاتصال**
   - تأكد من صحة URL والمفتاح
   - تحقق من إعدادات CORS

2. **خطأ في الصلاحيات**
   - تحقق من سياسات RLS
   - تأكد من صحة المفتاح

3. **خطأ في البيانات**
   - تحقق من صحة تنسيق البيانات
   - تأكد من وجود الجداول

### سجلات الأخطاء:
```javascript
// تفعيل سجلات مفصلة
console.log('Supabase client:', supabase);
```

## 📞 الدعم

للحصول على المساعدة:
1. راجع [وثائق Supabase](https://supabase.com/docs)
2. تحقق من [مجتمع Supabase](https://github.com/supabase/supabase)
3. استخدم صفحة الاختبار لتشخيص المشاكل

## 📝 الترخيص

هذا المشروع مفتوح المصدر ومتاح للاستخدام التجاري والشخصي.

---

**ملاحظة:** تأكد من تحديث المفاتيح والأذونات قبل النشر في الإنتاج.
