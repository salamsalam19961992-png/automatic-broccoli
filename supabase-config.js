// ========================================
// إعدادات Supabase - تكوين متقدم
// ========================================

// إعدادات Supabase الأساسية
const SUPABASE_CONFIG = {
  // عنوان قاعدة البيانات
  url: "https://qfyzwdbeeadsyuojmtgu.supabase.co",
  
  // مفتاح API العام (يمكن تغييره من متغيرات البيئة)
  anonKey: process?.env?.SUPABASE_KEY || "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFmeXp3ZGJlZWFkc3l1b2ptdGd1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzQ2NzQ4MDAsImV4cCI6MjA1MDI1MDgwMH0.Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8Ej8",
  
  // إعدادات إضافية
  options: {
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
  }
};

// تصدير الإعدادات
if (typeof module !== 'undefined' && module.exports) {
  // Node.js environment
  module.exports = SUPABASE_CONFIG;
} else {
  // Browser environment
  window.SUPABASE_CONFIG = SUPABASE_CONFIG;
}

// ========================================
// دالة تهيئة Supabase
// ========================================
async function initializeSupabase() {
  try {
    // استيراد Supabase client
    const { createClient } = await import("https://esm.sh/@supabase/supabase-js@2");
    
    // إنشاء العميل
    const supabase = createClient(
      SUPABASE_CONFIG.url,
      SUPABASE_CONFIG.anonKey,
      SUPABASE_CONFIG.options
    );
    
    console.log("✅ تم تهيئة Supabase بنجاح");
    console.log("📍 عنوان قاعدة البيانات:", SUPABASE_CONFIG.url);
    
    return supabase;
  } catch (error) {
    console.error("❌ خطأ في تهيئة Supabase:", error);
    throw error;
  }
}

// تصدير دالة التهيئة
if (typeof module !== 'undefined' && module.exports) {
  module.exports.initializeSupabase = initializeSupabase;
} else {
  window.initializeSupabase = initializeSupabase;
}

// ========================================
// دالة اختبار الاتصال
// ========================================
async function testSupabaseConnection() {
  try {
    const supabase = await initializeSupabase();
    
    // اختبار الاتصال الأساسي
    const { data, error } = await supabase
      .from('patients')
      .select('count')
      .limit(1);
    
    if (error) {
      console.error("❌ خطأ في اختبار الاتصال:", error);
      return { success: false, error };
    }
    
    console.log("✅ تم اختبار الاتصال بنجاح");
    return { success: true, data };
    
  } catch (error) {
    console.error("❌ خطأ في اختبار الاتصال:", error);
    return { success: false, error };
  }
}

// تصدير دالة الاختبار
if (typeof module !== 'undefined' && module.exports) {
  module.exports.testSupabaseConnection = testSupabaseConnection;
} else {
  window.testSupabaseConnection = testSupabaseConnection;
}

// ========================================
// دالة الحصول على إعدادات Supabase
// ========================================
function getSupabaseConfig() {
  return {
    url: SUPABASE_CONFIG.url,
    anonKey: SUPABASE_CONFIG.anonKey,
    isConfigured: !!(SUPABASE_CONFIG.url && SUPABASE_CONFIG.anonKey)
  };
}

// تصدير دالة الحصول على الإعدادات
if (typeof module !== 'undefined' && module.exports) {
  module.exports.getSupabaseConfig = getSupabaseConfig;
} else {
  window.getSupabaseConfig = getSupabaseConfig;
}

// ========================================
// تهيئة تلقائية في البيئة المتصفح
// ========================================
if (typeof window !== 'undefined') {
  // تهيئة تلقائية عند تحميل الصفحة
  window.addEventListener('DOMContentLoaded', async () => {
    try {
      const supabase = await initializeSupabase();
      window.supabase = supabase;
      console.log("🚀 Supabase جاهز للاستخدام");
    } catch (error) {
      console.error("❌ فشل في تهيئة Supabase:", error);
    }
  });
}
