// ========================================
// تحديث شامل لجميع الملفات مع Supabase
// ========================================

// تهيئة Supabase Client
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

// رابط قاعدة البيانات الجديد
const SUPABASE_URL = "https://qfyzwdbeeadsyuojmtgu.supabase.co";
const SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFmeXp3ZGJlZWFkc3l1b2ptdGd1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzQ2NzQ4MDAsImV4cCI6MjA1MDI1MDgwMH0.Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8";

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
// دوال عامة لجميع الأقسام
// ========================================

// إضافة مريض جديد
async function addPatient(patientData) {
  try {
    const { data, error } = await supabase
      .from('patients')
      .insert([patientData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم إضافة المريض:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في إضافة المريض:', error);
    throw error;
  }
}

// جلب جميع المرضى
async function getAllPatients() {
  try {
    const { data, error } = await supabase
      .from('patients')
      .select('*')
      .order('created_at', { ascending: false });
    
    if (error) throw error;
    console.log('✅ تم جلب المرضى:', data.length);
    return data || [];
  } catch (error) {
    console.error('❌ خطأ في جلب المرضى:', error);
    return [];
  }
}

// تحديث مريض
async function updatePatient(patientId, updateData) {
  try {
    const { data, error } = await supabase
      .from('patients')
      .update(updateData)
      .eq('id', patientId)
      .select();
    
    if (error) throw error;
    console.log('✅ تم تحديث المريض:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في تحديث المريض:', error);
    throw error;
  }
}

// حذف مريض
async function deletePatient(patientId) {
  try {
    const { error } = await supabase
      .from('patients')
      .delete()
      .eq('id', patientId);
    
    if (error) throw error;
    console.log('✅ تم حذف المريض:', patientId);
    return true;
  } catch (error) {
    console.error('❌ خطأ في حذف المريض:', error);
    throw error;
  }
}

// إرسال طلب مختبر
async function sendLabRequest(labRequestData) {
  try {
    const { data, error } = await supabase
      .from('lab_requests')
      .insert([labRequestData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم إرسال طلب المختبر:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في إرسال طلب المختبر:', error);
    throw error;
  }
}

// حفظ نتيجة مختبر
async function saveLabResult(labResultData) {
  try {
    const { data, error } = await supabase
      .from('lab_results')
      .insert([labResultData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم حفظ نتيجة المختبر:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في حفظ نتيجة المختبر:', error);
    throw error;
  }
}

// إرسال طلب أشعة
async function sendRadiologyRequest(radiologyRequestData) {
  try {
    const { data, error } = await supabase
      .from('radiology_requests')
      .insert([radiologyRequestData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم إرسال طلب الأشعة:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في إرسال طلب الأشعة:', error);
    throw error;
  }
}

// حفظ نتيجة أشعة
async function saveRadiologyResult(radiologyResultData) {
  try {
    const { data, error } = await supabase
      .from('radiology_results')
      .insert([radiologyResultData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم حفظ نتيجة الأشعة:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في حفظ نتيجة الأشعة:', error);
    throw error;
  }
}

// إرسال طلب سونار
async function sendUltrasoundRequest(ultrasoundRequestData) {
  try {
    const { data, error } = await supabase
      .from('ultrasound_requests')
      .insert([ultrasoundRequestData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم إرسال طلب السونار:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في إرسال طلب السونار:', error);
    throw error;
  }
}

// حفظ نتيجة سونار
async function saveUltrasoundResult(ultrasoundResultData) {
  try {
    const { data, error } = await supabase
      .from('ultrasound_results')
      .insert([ultrasoundResultData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم حفظ نتيجة السونار:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في حفظ نتيجة السونار:', error);
    throw error;
  }
}

// إرسال طلب صيدلية
async function sendPharmacyRequest(pharmacyRequestData) {
  try {
    const { data, error } = await supabase
      .from('pharmacy_requests')
      .insert([pharmacyRequestData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم إرسال طلب الصيدلية:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في إرسال طلب الصيدلية:', error);
    throw error;
  }
}

// تحديث حالة طلب صيدلية
async function updatePharmacyRequestStatus(requestId, status) {
  try {
    const { data, error } = await supabase
      .from('pharmacy_requests')
      .update({ status: status, updated_at: new Date().toISOString() })
      .eq('id', requestId)
      .select();
    
    if (error) throw error;
    console.log('✅ تم تحديث حالة طلب الصيدلية:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في تحديث حالة طلب الصيدلية:', error);
    throw error;
  }
}

// إضافة خطة علاج
async function addTreatmentPlan(treatmentPlanData) {
  try {
    const { data, error } = await supabase
      .from('treatment_plans')
      .insert([treatmentPlanData])
      .select();
    
    if (error) throw error;
    console.log('✅ تم إضافة خطة العلاج:', data[0]);
    return data[0];
  } catch (error) {
    console.error('❌ خطأ في إضافة خطة العلاج:', error);
    throw error;
  }
}

// جلب طلبات المختبر المعلقة
async function getPendingLabRequests() {
  try {
    const { data, error } = await supabase
      .from('lab_requests')
      .select('*')
      .eq('status', 'pending')
      .order('created_at', { ascending: false });
    
    if (error) throw error;
    console.log('✅ تم جلب طلبات المختبر المعلقة:', data.length);
    return data || [];
  } catch (error) {
    console.error('❌ خطأ في جلب طلبات المختبر المعلقة:', error);
    return [];
  }
}

// جلب طلبات الأشعة المعلقة
async function getPendingRadiologyRequests() {
  try {
    const { data, error } = await supabase
      .from('radiology_requests')
      .select('*')
      .eq('status', 'pending')
      .order('created_at', { ascending: false });
    
    if (error) throw error;
    console.log('✅ تم جلب طلبات الأشعة المعلقة:', data.length);
    return data || [];
  } catch (error) {
    console.error('❌ خطأ في جلب طلبات الأشعة المعلقة:', error);
    return [];
  }
}

// جلب طلبات السونار المعلقة
async function getPendingUltrasoundRequests() {
  try {
    const { data, error } = await supabase
      .from('ultrasound_requests')
      .select('*')
      .eq('status', 'pending')
      .order('created_at', { ascending: false });
    
    if (error) throw error;
    console.log('✅ تم جلب طلبات السونار المعلقة:', data.length);
    return data || [];
  } catch (error) {
    console.error('❌ خطأ في جلب طلبات السونار المعلقة:', error);
    return [];
  }
}

// جلب طلبات الصيدلية المعلقة
async function getPendingPharmacyRequests() {
  try {
    const { data, error } = await supabase
      .from('pharmacy_requests')
      .select('*')
      .eq('status', 'pending')
      .order('created_at', { ascending: false });
    
    if (error) throw error;
    console.log('✅ تم جلب طلبات الصيدلية المعلقة:', data.length);
    return data || [];
  } catch (error) {
    console.error('❌ خطأ في جلب طلبات الصيدلية المعلقة:', error);
    return [];
  }
}

// ========================================
// تصدير الدوال للاستخدام العام
// ========================================

window.SupabaseAPI = {
  // معلومات الاتصال
  url: SUPABASE_URL,
  key: SUPABASE_ANON_KEY,
  
  // دوال المرضى
  addPatient,
  getAllPatients,
  updatePatient,
  deletePatient,
  
  // دوال المختبر
  sendLabRequest,
  saveLabResult,
  getPendingLabRequests,
  
  // دوال الأشعة
  sendRadiologyRequest,
  saveRadiologyResult,
  getPendingRadiologyRequests,
  
  // دوال السونار
  sendUltrasoundRequest,
  saveUltrasoundResult,
  getPendingUltrasoundRequests,
  
  // دوال الصيدلية
  sendPharmacyRequest,
  updatePharmacyRequestStatus,
  getPendingPharmacyRequests,
  
  // دوال العلاج
  addTreatmentPlan,
  
  // دالة اختبار الاتصال
  async testConnection() {
    try {
      const { data, error } = await supabase
        .from('patients')
        .select('count')
        .limit(1);
      
      if (error && !error.message.includes('relation "patients" does not exist')) {
        throw error;
      }
      
      console.log('✅ اتصال Supabase يعمل بشكل مثالي');
      return true;
    } catch (error) {
      console.error('❌ فشل اختبار اتصال Supabase:', error);
      return false;
    }
  }
};

// ========================================
// تهيئة تلقائية
// ========================================

console.log('🚀 تم تحميل Supabase Universal Integration');
console.log('📍 عنوان Supabase:', SUPABASE_URL);
console.log('🔑 مفتاح API:', SUPABASE_ANON_KEY.substring(0, 20) + '...');

// اختبار الاتصال التلقائي
setTimeout(async () => {
  const isConnected = await window.SupabaseAPI.testConnection();
  if (isConnected) {
    console.log('✅ Supabase جاهز للاستخدام');
  } else {
    console.log('⚠️ Supabase غير متوفر - سيتم استخدام Firebase كبديل');
  }
}, 1000);
