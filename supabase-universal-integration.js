// ========================================
// تكامل Supabase الشامل لجميع أقسام المستشفى
// ========================================

// تهيئة Supabase Client
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

// رابط قاعدة البيانات
const SUPABASE_URL = "https://qfyzwdbeeadsyuojmtgu.supabase.co";
const SUPABASE_ANON_KEY = "YOUR_ANON_PUBLIC_KEY"; // استبدل هذا بالمفتاح العام من Supabase

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

// ========================================
// إدارة المرضى الشاملة
// ========================================

// إضافة مريض جديد (جميع الأقسام)
async function addPatientUniversal(patientData) {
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

// جلب المرضى حسب القسم
async function getPatientsByDepartment(department) {
  const { data, error } = await supabase
    .from("patients")
    .select("*")
    .eq("department", department)
    .order("created_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب المرضى:", error);
    return [];
  }
  return data;
}

// ========================================
// إدارة طلبات المختبر الشاملة
// ========================================

// إرسال طلب مختبر (جميع الأقسام)
async function sendLabRequestUniversal(labRequestData) {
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

// جلب طلبات المختبر حسب القسم
async function getLabRequestsByDepartment(department) {
  const { data, error } = await supabase
    .from("lab_requests")
    .select("*")
    .eq("department", department)
    .order("requested_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب طلبات المختبر:", error);
    return [];
  }
  return data;
}

// ========================================
// إدارة طلبات الأشعة الشاملة
// ========================================

// إرسال طلب أشعة (جميع الأقسام)
async function sendXrayRequestUniversal(xrayRequestData) {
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

// ========================================
// إدارة طلبات السونار الشاملة
// ========================================

// إرسال طلب سونار (جميع الأقسام)
async function sendUltrasoundRequestUniversal(ultrasoundRequestData) {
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

// ========================================
// إدارة طلبات الصيدلية الشاملة
// ========================================

// إرسال طلب صيدلية (جميع الأقسام)
async function sendPharmacyOrderUniversal(pharmacyOrderData) {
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

// جلب طلبات الصيدلية حسب القسم
async function getPharmacyOrdersByDepartment(department) {
  const { data, error } = await supabase
    .from("pharmacy_orders")
    .select("*")
    .eq("department", department)
    .order("requested_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب طلبات الصيدلية:", error);
    return [];
  }
  return data;
}

// ========================================
// إدارة خطط العلاج الشاملة
// ========================================

// إضافة خطة علاج (جميع الأقسام)
async function addTreatmentPlanUniversal(treatmentData) {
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

// ========================================
// إدارة الإشعارات الشاملة
// ========================================

// إضافة إشعار (جميع الأقسام)
async function addNotificationUniversal(notificationData) {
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

// جلب الإشعارات حسب القسم
async function getNotificationsByDepartment(department) {
  const { data, error } = await supabase
    .from("notifications")
    .select("*")
    .eq("department", department)
    .order("created_at", { ascending: false });

  if (error) {
    console.error("خطأ عند جلب الإشعارات:", error);
    return [];
  }
  return data;
}

// ========================================
// إدارة المخزون الصيدلي
// ========================================

// جلب المخزون الصيدلي
async function getPharmacyInventory() {
  const { data, error } = await supabase
    .from("pharmacy_inventory")
    .select("*")
    .order("medication_name", { ascending: true });

  if (error) {
    console.error("خطأ عند جلب المخزون:", error);
    return [];
  }
  return data;
}

// تحديث كمية الدواء
async function updateMedicationQuantity(medicationId, newQuantity) {
  const { data, error } = await supabase
    .from("pharmacy_inventory")
    .update({
      quantity: newQuantity,
      updated_at: new Date().toISOString()
    })
    .eq("id", medicationId)
    .select();

  if (error) {
    console.error("خطأ عند تحديث الكمية:", error);
    return null;
  }
  return data[0];
}

// ========================================
// إحصائيات شاملة
// ========================================

// إحصائيات القسم
async function getDepartmentStats(department) {
  const { data, error } = await supabase
    .from("patients")
    .select("status, priority")
    .eq("department", department);

  if (error) {
    console.error("خطأ عند جلب الإحصائيات:", error);
    return null;
  }

  const stats = {
    total: data.length,
    waiting: data.filter(p => p.status === 'waiting').length,
    inTreatment: data.filter(p => p.status === 'in-treatment').length,
    completed: data.filter(p => p.status === 'completed').length,
    highPriority: data.filter(p => p.priority === 'high').length,
    urgent: data.filter(p => p.priority === 'urgent').length
  };

  return stats;
}

// إحصائيات شاملة للمستشفى
async function getHospitalStats() {
  const { data, error } = await supabase
    .from("patients")
    .select("department, status, priority");

  if (error) {
    console.error("خطأ عند جلب إحصائيات المستشفى:", error);
    return null;
  }

  const stats = {
    totalPatients: data.length,
    departments: {},
    overall: {
      waiting: data.filter(p => p.status === 'waiting').length,
      inTreatment: data.filter(p => p.status === 'in-treatment').length,
      completed: data.filter(p => p.status === 'completed').length,
      highPriority: data.filter(p => p.priority === 'high').length,
      urgent: data.filter(p => p.priority === 'urgent').length
    }
  };

  // إحصائيات حسب القسم
  data.forEach(patient => {
    if (!stats.departments[patient.department]) {
      stats.departments[patient.department] = {
        total: 0,
        waiting: 0,
        inTreatment: 0,
        completed: 0,
        highPriority: 0,
        urgent: 0
      };
    }
    
    stats.departments[patient.department].total++;
    if (patient.status === 'waiting') stats.departments[patient.department].waiting++;
    if (patient.status === 'in-treatment') stats.departments[patient.department].inTreatment++;
    if (patient.status === 'completed') stats.departments[patient.department].completed++;
    if (patient.priority === 'high') stats.departments[patient.department].highPriority++;
    if (patient.priority === 'urgent') stats.departments[patient.department].urgent++;
  });

  return stats;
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
    transferred: "منقول",
    waiting: "في الانتظار",
    "in-treatment": "قيد العلاج"
  };
  return statuses[status] || "غير محدد";
}

// تحويل القسم إلى نص
function getDepartmentText(department) {
  const departments = {
    children: "طوارئ الأطفال",
    women: "طوارئ النسائية",
    emergency: "الطوارئ",
    lab: "المختبر",
    radiology: "الأشعة",
    ultrasound: "السونار",
    pharmacy: "الصيدلية",
    surgery: "العمليات",
    nicu: "العناية المركزة للأطفال",
    delivery: "غرفة الولادة"
  };
  return departments[department] || department;
}

// ========================================
// تصدير الدوال للاستخدام
// ========================================

// تصدير جميع الدوال
window.SupabaseUniversal = {
  // إدارة المرضى
  addPatientUniversal,
  getPatientsByDepartment,
  
  // إدارة طلبات المختبر
  sendLabRequestUniversal,
  getLabRequestsByDepartment,
  
  // إدارة طلبات الأشعة
  sendXrayRequestUniversal,
  
  // إدارة طلبات السونار
  sendUltrasoundRequestUniversal,
  
  // إدارة طلبات الصيدلية
  sendPharmacyOrderUniversal,
  getPharmacyOrdersByDepartment,
  
  // إدارة خطط العلاج
  addTreatmentPlanUniversal,
  
  // إدارة الإشعارات
  addNotificationUniversal,
  getNotificationsByDepartment,
  
  // إدارة المخزون
  getPharmacyInventory,
  updateMedicationQuantity,
  
  // الإحصائيات
  getDepartmentStats,
  getHospitalStats,
  
  // دوال مساعدة
  formatDate,
  getPriorityText,
  getStatusText,
  getDepartmentText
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

  const newPatient = await addPatientUniversal(patientData);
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

  const labRequest = await sendLabRequestUniversal(labRequestData);
  if (labRequest) {
    console.log("تم إرسال طلب المختبر بنجاح:", labRequest);
  }
}

// مثال: جلب إحصائيات القسم
async function exampleGetDepartmentStats() {
  const stats = await getDepartmentStats("children");
  if (stats) {
    console.log("إحصائيات قسم الأطفال:", stats);
  }
}

console.log("✅ تم تحميل Supabase Universal API بنجاح!");
console.log("استخدم window.SupabaseUniversal للوصول إلى جميع الدوال");
