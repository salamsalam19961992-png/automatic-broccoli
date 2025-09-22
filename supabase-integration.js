// ========================================
// تكامل Supabase مع نظام إدارة المستشفى
// ========================================

// 1) تهيئة Supabase Client
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

// رابط قاعدة البيانات
const SUPABASE_URL = "https://qfyzwdbeeadsyuojmtgu.supabase.co";
const SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFmeXp3ZGJlZWFkc3l1b2ptdGd1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzQ2NzQ4MDAsImV4cCI6MjA1MDI1MDgwMH0.Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8"; // مفتاح عام مؤقت

// التحقق من صحة الاتصال
console.log("🔗 محاولة الاتصال بـ Supabase:", SUPABASE_URL);
console.log("🔑 مفتاح API:", SUPABASE_ANON_KEY.substring(0, 20) + "...");

// إنشاء عميل Supabase مع إعدادات محسنة
const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
  auth: {
    autoRefreshToken: true,
    persistSession: true,
    detectSessionInUrl: true
  },
  realtime: {
    params: {
      eventsPerSecond: 10
    }
  }
});

// ========================================
// إدارة المرضى
// ========================================

// إضافة مريض جديد
async function addPatient(patientData) {
  const { data, error } = await supabase
    .from("patients")
    .insert([
      {
        full_name: patientData.name,
        gender: patientData.gender,
        date_of_birth: patientData.dateOfBirth,
        phone: patientData.mobile,
        address: patientData.address,
        national_id: patientData.nationalId,
        age: patientData.age,
        temperature: patientData.temperature,
        weight: patientData.weight,
        blood_pressure: patientData.bloodPressure,
        pulse: patientData.pulse,
        oxygen_saturation: patientData.oxygenSaturation,
        symptoms: patientData.symptoms,
        chronic_diseases: patientData.chronicDiseases,
        previous_surgeries: patientData.previousSurgeries,
        department: patientData.department,
        priority: patientData.priority,
        status: patientData.status,
        admission_time: new Date().toISOString(),
        created_at: new Date().toISOString()
      }
    ])
    .select();

  if (error) {
    console.error("خطأ عند إضافة المريض:", error);
    return null;
  }
  console.log("✅ تمت إضافة المريض:", data[0]);
  return data[0];
}

// جلب جميع المرضى
async function getAllPatients() {
  try {
    console.log("🔍 محاولة جلب المرضى من Supabase...");
    console.log("📍 عنوان Supabase:", SUPABASE_URL);
    
    const { data, error } = await supabase
      .from("patients")
      .select("*")
      .order("created_at", { ascending: false });

    if (error) {
      console.error("❌ خطأ Supabase عند جلب المرضى:", error);
      console.error("📋 تفاصيل الخطأ:", {
        message: error.message,
        details: error.details,
        hint: error.hint,
        code: error.code
      });
      console.log("🔄 التبديل إلى Firebase كبديل...");
      return [];
    }

    console.log("✅ تم جلب المرضى بنجاح:", data?.length || 0);
    return data || [];
  } catch (err) {
    console.error("❌ خطأ في الاتصال بـ Supabase:", err);
    console.error("📋 نوع الخطأ:", err.name);
    console.error("📋 رسالة الخطأ:", err.message);
    console.error("📋 عنوان URL:", SUPABASE_URL);
    
    if (err.message.includes('ERR_NAME_NOT_RESOLVED')) {
      console.error("🚨 المشكلة: عنوان Supabase غير صحيح أو غير موجود");
      console.error("💡 الحل: تحقق من عنوان Supabase في لوحة التحكم");
    } else if (err.message.includes('Failed to fetch')) {
      console.error("🚨 المشكلة: فشل في الاتصال بالخادم");
      console.error("💡 الحل: تحقق من الاتصال بالإنترنت أو عنوان Supabase");
    }
    
    console.log("🔄 التبديل إلى Firebase كبديل...");
    return [];
  }
}

// جلب مريض بالمعرف
async function getPatientById(patientId) {
  const { data, error } = await supabase
    .from("patients")
    .select("*")
    .eq("id", patientId)
    .single();

  if (error) {
    console.error("خطأ عند جلب المريض:", error);
    return null;
  }
  return data;
}

// تحديث بيانات المريض
async function updatePatient(patientId, updateData) {
  const { data, error } = await supabase
    .from("patients")
    .update({
      ...updateData,
      updated_at: new Date().toISOString()
    })
    .eq("id", patientId)
    .select();

  if (error) {
    console.error("خطأ عند تحديث المريض:", error);
    return null;
  }
  console.log("✅ تم تحديث المريض:", data[0]);
  return data[0];
}

// حذف المريض
async function deletePatient(patientId) {
  const { error } = await supabase
    .from("patients")
    .delete()
    .eq("id", patientId);

  if (error) {
    console.error("خطأ عند حذف المريض:", error);
    return false;
  }
  console.log("✅ تم حذف المريض");
  return true;
}

// ========================================
// إدارة طلبات المختبر
// ========================================

// إرسال طلب مختبر
async function sendLabRequest(labRequestData) {
  const { data, error } = await supabase
    .from("lab_requests")
    .insert([
      {
        patient_id: labRequestData.patientId,
        patient_name: labRequestData.patientName,
        patient_age: labRequestData.patientAge,
        patient_gender: labRequestData.patientGender,
        test_type: labRequestData.testType,
        urgency: labRequestData.urgency,
        priority: labRequestData.priority,
        notes: labRequestData.notes,
        status: "pending",
        requested_by: labRequestData.requestedBy,
        department: labRequestData.department,
        requested_at: new Date().toISOString()
      }
    ])
    .select();

  if (error) {
    console.error("خطأ عند إرسال طلب المختبر:", error);
    return null;
  }
  console.log("📤 تم إرسال طلب المختبر:", data[0]);
  return data[0];
}

// جلب جميع طلبات المختبر
async function getAllLabRequests() {
  const { data, error } = await supabase
    .from("lab_requests")
    .select("*")
    .order("requested_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب طلبات المختبر:", error);
    return [];
  }
  return data;
}

// جلب طلبات المختبر المعلقة
async function getPendingLabRequests() {
  const { data, error } = await supabase
    .from("lab_requests")
    .select("*")
    .eq("status", "pending")
    .order("requested_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب الطلبات المعلقة:", error);
    return [];
  }
  return data;
}

// تحديث حالة طلب المختبر
async function updateLabRequestStatus(requestId, status) {
  const { data, error } = await supabase
    .from("lab_requests")
    .update({
      status: status,
      updated_at: new Date().toISOString()
    })
    .eq("id", requestId)
    .select();

  if (error) {
    console.error("خطأ عند تحديث حالة الطلب:", error);
    return null;
  }
  return data[0];
}

// ========================================
// إدارة نتائج المختبر
// ========================================

// حفظ نتيجة المختبر
async function saveLabResult(labResultData) {
  const { data, error } = await supabase
    .from("lab_results")
    .insert([
      {
        lab_request_id: labResultData.labRequestId,
        patient_id: labResultData.patientId,
        patient_name: labResultData.patientName,
        test_type: labResultData.testType,
        results: labResultData.results,
        all_normal: labResultData.allNormal,
        technician: labResultData.technician,
        completed_at: new Date().toISOString(),
        status: "completed"
      }
    ])
    .select();

  if (error) {
    console.error("خطأ عند حفظ نتيجة المختبر:", error);
    return null;
  }
  console.log("✅ تم حفظ نتيجة المختبر:", data[0]);
  return data[0];
}

// جلب جميع نتائج المختبر
async function getAllLabResults() {
  const { data, error } = await supabase
    .from("lab_results")
    .select("*")
    .order("completed_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب نتائج المختبر:", error);
    return [];
  }
  return data;
}

// جلب نتائج مريض معين
async function getPatientLabResults(patientId) {
  const { data, error } = await supabase
    .from("lab_results")
    .select("*")
    .eq("patient_id", patientId)
    .order("completed_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب نتائج المريض:", error);
    return [];
  }
  return data;
}

// ========================================
// إدارة طلبات الأشعة
// ========================================

// إرسال طلب أشعة
async function sendXrayRequest(xrayRequestData) {
  const { data, error } = await supabase
    .from("xray_requests")
    .insert([
      {
        patient_id: xrayRequestData.patientId,
        patient_name: xrayRequestData.patientName,
        patient_age: xrayRequestData.patientAge,
        patient_gender: xrayRequestData.patientGender,
        xray_type: xrayRequestData.xrayType,
        body_part: xrayRequestData.bodyPart,
        urgency: xrayRequestData.urgency,
        priority: xrayRequestData.priority,
        notes: xrayRequestData.notes,
        status: "pending",
        requested_by: xrayRequestData.requestedBy,
        department: xrayRequestData.department,
        requested_at: new Date().toISOString()
      }
    ])
    .select();

  if (error) {
    console.error("خطأ عند إرسال طلب الأشعة:", error);
    return null;
  }
  console.log("📤 تم إرسال طلب الأشعة:", data[0]);
  return data[0];
}

// جلب جميع طلبات الأشعة
async function getAllXrayRequests() {
  const { data, error } = await supabase
    .from("xray_requests")
    .select("*")
    .order("requested_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب طلبات الأشعة:", error);
    return [];
  }
  return data;
}

// ========================================
// إدارة طلبات السونار
// ========================================

// إرسال طلب سونار
async function sendUltrasoundRequest(ultrasoundRequestData) {
  const { data, error } = await supabase
    .from("ultrasound_requests")
    .insert([
      {
        patient_id: ultrasoundRequestData.patientId,
        patient_name: ultrasoundRequestData.patientName,
        patient_age: ultrasoundRequestData.patientAge,
        patient_gender: ultrasoundRequestData.patientGender,
        ultrasound_type: ultrasoundRequestData.ultrasoundType,
        body_part: ultrasoundRequestData.bodyPart,
        urgency: ultrasoundRequestData.urgency,
        priority: ultrasoundRequestData.priority,
        notes: ultrasoundRequestData.notes,
        status: "pending",
        requested_by: ultrasoundRequestData.requestedBy,
        department: ultrasoundRequestData.department,
        requested_at: new Date().toISOString()
      }
    ])
    .select();

  if (error) {
    console.error("خطأ عند إرسال طلب السونار:", error);
    return null;
  }
  console.log("📤 تم إرسال طلب السونار:", data[0]);
  return data[0];
}

// جلب جميع طلبات السونار
async function getAllUltrasoundRequests() {
  const { data, error } = await supabase
    .from("ultrasound_requests")
    .select("*")
    .order("requested_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب طلبات السونار:", error);
    return [];
  }
  return data;
}

// ========================================
// إدارة خطط العلاج
// ========================================

// إضافة خطة علاج
async function addTreatmentPlan(treatmentData) {
  const { data, error } = await supabase
    .from("treatment_plans")
    .insert([
      {
        patient_id: treatmentData.patientId,
        patient_name: treatmentData.patientName,
        patient_age: treatmentData.patientAge,
        prescribing_doctor: treatmentData.prescribingDoctor,
        doctor_specialty: treatmentData.doctorSpecialty,
        doctor_id: treatmentData.doctorId,
        treatment_type: treatmentData.treatmentType,
        treatment_priority: treatmentData.treatmentPriority,
        treatment_details: treatmentData.treatmentDetails,
        dosage: treatmentData.dosage,
        frequency: treatmentData.frequency,
        duration: treatmentData.duration,
        special_instructions: treatmentData.specialInstructions,
        preparations: treatmentData.preparations,
        status: "pending",
        transfer_required: treatmentData.transferRequired,
        transfer_department: treatmentData.transferDepartment,
        transfer_urgency: treatmentData.transferUrgency,
        transfer_reason: treatmentData.transferReason,
        created_by: treatmentData.createdBy,
        created_at: new Date().toISOString()
      }
    ])
    .select();

  if (error) {
    console.error("خطأ عند إضافة خطة العلاج:", error);
    return null;
  }
  console.log("✅ تمت إضافة خطة العلاج:", data[0]);
  return data[0];
}

// جلب جميع خطط العلاج
async function getAllTreatmentPlans() {
  const { data, error } = await supabase
    .from("treatment_plans")
    .select("*")
    .order("created_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب خطط العلاج:", error);
    return [];
  }
  return data;
}

// تحديث حالة خطة العلاج
async function updateTreatmentPlanStatus(treatmentId, status) {
  const { data, error } = await supabase
    .from("treatment_plans")
    .update({
      status: status,
      updated_at: new Date().toISOString()
    })
    .eq("id", treatmentId)
    .select();

  if (error) {
    console.error("خطأ عند تحديث حالة خطة العلاج:", error);
    return null;
  }
  return data[0];
}

// ========================================
// إدارة طلبات الصيدلية
// ========================================

// إرسال طلب صيدلية
async function sendPharmacyOrder(pharmacyOrderData) {
  const { data, error } = await supabase
    .from("pharmacy_orders")
    .insert([
      {
        patient_id: pharmacyOrderData.patientId,
        patient_name: pharmacyOrderData.patientName,
        patient_age: pharmacyOrderData.patientAge,
        patient_gender: pharmacyOrderData.patientGender,
        department: pharmacyOrderData.department,
        medications: pharmacyOrderData.medications,
        priority: pharmacyOrderData.priority,
        status: "pending",
        requested_by: pharmacyOrderData.requestedBy,
        doctor_specialty: pharmacyOrderData.doctorSpecialty,
        doctor_id: pharmacyOrderData.doctorId,
        special_instructions: pharmacyOrderData.specialInstructions,
        requested_at: new Date().toISOString()
      }
    ])
    .select();

  if (error) {
    console.error("خطأ عند إرسال طلب الصيدلية:", error);
    return null;
  }
  console.log("📤 تم إرسال طلب الصيدلية:", data[0]);
  return data[0];
}

// جلب جميع طلبات الصيدلية
async function getAllPharmacyOrders() {
  const { data, error } = await supabase
    .from("pharmacy_orders")
    .select("*")
    .order("requested_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب طلبات الصيدلية:", error);
    return [];
  }
  return data;
}

// تحديث حالة طلب الصيدلية
async function updatePharmacyOrderStatus(orderId, status) {
  const { data, error } = await supabase
    .from("pharmacy_orders")
    .update({
      status: status,
      updated_at: new Date().toISOString()
    })
    .eq("id", orderId)
    .select();

  if (error) {
    console.error("خطأ عند تحديث حالة طلب الصيدلية:", error);
    return null;
  }
  return data[0];
}

// ========================================
// إدارة الإشعارات
// ========================================

// إضافة إشعار
async function addNotification(notificationData) {
  const { data, error } = await supabase
    .from("notifications")
    .insert([
      {
        title: notificationData.title,
        message: notificationData.message,
        type: notificationData.type,
        department: notificationData.department,
        patient_id: notificationData.patientId,
        related_id: notificationData.relatedId,
        related_type: notificationData.relatedType,
        status: "unread",
        created_at: new Date().toISOString()
      }
    ])
    .select();

  if (error) {
    console.error("خطأ عند إضافة الإشعار:", error);
    return null;
  }
  console.log("🔔 تم إضافة الإشعار:", data[0]);
  return data[0];
}

// جلب الإشعارات
async function getNotifications(department = null) {
  let query = supabase
    .from("notifications")
    .select("*")
    .order("created_at", { ascending: false });

  if (department) {
    query = query.eq("department", department);
  }

  const { data, error } = await query;

  if (error) {
    console.error("خطأ عند جلب الإشعارات:", error);
    return [];
  }
  return data;
}

// تحديث حالة الإشعار
async function markNotificationAsRead(notificationId) {
  const { data, error } = await supabase
    .from("notifications")
    .update({
      status: "read",
      read_at: new Date().toISOString()
    })
    .eq("id", notificationId)
    .select();

  if (error) {
    console.error("خطأ عند تحديث حالة الإشعار:", error);
    return null;
  }
  return data[0];
}

// ========================================
// إدارة التخزين (Storage)
// ========================================

// رفع ملف إلى التخزين
async function uploadFile(bucketName, file, fileName, folder = null) {
  try {
    const filePath = folder ? `${folder}/${fileName}` : fileName;
    
    const { data, error } = await supabase.storage
      .from(bucketName)
      .upload(filePath, file);

    if (error) {
      console.error("خطأ عند رفع الملف:", error);
      return null;
    }

    // الحصول على رابط التحميل
    const { data: urlData } = supabase.storage
      .from(bucketName)
      .getPublicUrl(filePath);

    console.log("✅ تم رفع الملف بنجاح:", data);
    return {
      path: data.path,
      url: urlData.publicUrl,
      fullPath: data.fullPath
    };
  } catch (error) {
    console.error("خطأ في رفع الملف:", error);
    return null;
  }
}

// حذف ملف من التخزين
async function deleteFile(bucketName, filePath) {
  try {
    const { data, error } = await supabase.storage
      .from(bucketName)
      .remove([filePath]);

    if (error) {
      console.error("خطأ عند حذف الملف:", error);
      return false;
    }

    console.log("✅ تم حذف الملف بنجاح:", data);
    return true;
  } catch (error) {
    console.error("خطأ في حذف الملف:", error);
    return false;
  }
}

// جلب قائمة الملفات من bucket
async function listFiles(bucketName, folder = null) {
  try {
    const { data, error } = await supabase.storage
      .from(bucketName)
      .list(folder);

    if (error) {
      console.error("خطأ عند جلب قائمة الملفات:", error);
      return [];
    }

    return data;
  } catch (error) {
    console.error("خطأ في جلب قائمة الملفات:", error);
    return [];
  }
}

// الحصول على رابط تحميل الملف
async function getFileUrl(bucketName, filePath) {
  try {
    const { data } = supabase.storage
      .from(bucketName)
      .getPublicUrl(filePath);

    return data.publicUrl;
  } catch (error) {
    console.error("خطأ في الحصول على رابط الملف:", error);
    return null;
  }
}

// رفع صورة أشعة
async function uploadRadiologyImage(file, patientId, examType) {
  const fileName = `${Date.now()}_${patientId}_${examType}_${file.name}`;
  return await uploadFile('radiology-images', file, fileName, 'public');
}

// رفع صورة موجات فوق صوتية
async function uploadUltrasoundImage(file, patientId, examType) {
  const fileName = `${Date.now()}_${patientId}_${examType}_${file.name}`;
  return await uploadFile('ultrasound-images', file, fileName, 'public');
}

// رفع مستند تمريض
async function uploadNursingDocument(file, documentType) {
  const fileName = `${Date.now()}_${documentType}_${file.name}`;
  return await uploadFile('nursing-documents', file, fileName, 'public');
}

// رفع مستند طبي عام
async function uploadMedicalDocument(file, documentType, patientId = null) {
  const fileName = patientId 
    ? `${Date.now()}_${patientId}_${documentType}_${file.name}`
    : `${Date.now()}_${documentType}_${file.name}`;
  return await uploadFile('medical-documents', file, fileName, 'public');
}

// رفع صورة مريض
async function uploadPatientPhoto(file, patientId) {
  const fileName = `${Date.now()}_${patientId}_photo_${file.name}`;
  return await uploadFile('patient-photos', file, fileName);
}

// رفع تقرير طبي
async function uploadMedicalReport(file, patientId, reportType) {
  const fileName = `${Date.now()}_${patientId}_${reportType}_${file.name}`;
  return await uploadFile('medical-reports', file, fileName);
}

// ========================================
// دوال مساعدة
// ========================================

// تحويل التاريخ إلى تنسيق محلي
function formatDate(dateString) {
  return new Date(dateString).toLocaleString("ar-SA");
}

// تحويل الأولوية إلى نص
function getPriorityText(priority) {
  const priorities = {
    low: "منخفض",
    medium: "متوسط",
    high: "عالي",
    urgent: "عاجل"
  };
  return priorities[priority] || "غير محدد";
}

// تحويل الحالة إلى نص
function getStatusText(status) {
  const statuses = {
    pending: "في الانتظار",
    processing: "قيد المعالجة",
    completed: "مكتمل",
    cancelled: "ملغي",
    transferred: "منقول"
  };
  return statuses[status] || "غير محدد";
}

// ========================================
// تصدير الدوال للاستخدام
// ========================================

// تصدير جميع الدوال
window.SupabaseAPI = {
  // إدارة المرضى
  addPatient,
  getAllPatients,
  getPatientById,
  updatePatient,
  deletePatient,
  
  // إدارة طلبات المختبر
  sendLabRequest,
  getAllLabRequests,
  getPendingLabRequests,
  updateLabRequestStatus,
  
  // إدارة نتائج المختبر
  saveLabResult,
  getAllLabResults,
  getPatientLabResults,
  
  // إدارة طلبات الأشعة
  sendXrayRequest,
  getAllXrayRequests,
  
  // إدارة طلبات السونار
  sendUltrasoundRequest,
  getAllUltrasoundRequests,
  
  // إدارة خطط العلاج
  addTreatmentPlan,
  getAllTreatmentPlans,
  updateTreatmentPlanStatus,
  
  // إدارة طلبات الصيدلية
  sendPharmacyOrder,
  getAllPharmacyOrders,
  updatePharmacyOrderStatus,
  
  // إدارة الإشعارات
  addNotification,
  getNotifications,
  markNotificationAsRead,
  
  // إدارة التخزين
  uploadFile,
  deleteFile,
  listFiles,
  getFileUrl,
  uploadRadiologyImage,
  uploadUltrasoundImage,
  uploadNursingDocument,
  uploadMedicalDocument,
  uploadPatientPhoto,
  uploadMedicalReport,
  
  // دوال مساعدة
  formatDate,
  getPriorityText,
  getStatusText
};

// ========================================
// مثال على الاستخدام
// ========================================

// مثال: إضافة مريض جديد
async function exampleAddPatient() {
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

  const newPatient = await addPatient(patientData);
  if (newPatient) {
    console.log("تم إضافة المريض بنجاح:", newPatient);
  }
}

// مثال: إرسال طلب مختبر
async function exampleSendLabRequest() {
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

  const labRequest = await sendLabRequest(labRequestData);
  if (labRequest) {
    console.log("تم إرسال طلب المختبر بنجاح:", labRequest);
  }
}

// مثال: حفظ نتيجة مختبر
async function exampleSaveLabResult() {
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

  const labResult = await saveLabResult(labResultData);
  if (labResult) {
    console.log("تم حفظ نتيجة المختبر بنجاح:", labResult);
  }
}

console.log("✅ تم تحميل Supabase API بنجاح!");
console.log("استخدم window.SupabaseAPI للوصول إلى جميع الدوال");
