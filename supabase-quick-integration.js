// ========================================
// تكامل سريع لربط جميع الأقسام مع Supabase
// ========================================

// قائمة الأقسام المطلوب ربطها
const departments = [
  'lab2.html',
  'radiology.html', 
  'ultrasound.html',
  'surgery.html',
  'nicu.html',
  'nicu_sterile.html',
  'delivery-room.html',
  'obstetrics-wards.html',
  'pediatrics-unit.html',
  'consultation.html',
  'dental.html',
  'rcu.html',
  'admin.html'
];

// دالة لإضافة Supabase إلى أي ملف HTML
function addSupabaseToFile(filePath) {
  console.log(`🔄 إضافة Supabase إلى ${filePath}`);
  
  // إضافة script tag لـ Supabase
  const supabaseScript = `
    <!-- Supabase Integration -->
    <script type="module" src="supabase-integration.js"></script>
  `;
  
  // إضافة متغيرات Supabase
  const supabaseVariables = `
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
  `;
  
  return {
    script: supabaseScript,
    variables: supabaseVariables
  };
}

// دالة لإنشاء ملف تكامل مخصص لكل قسم
function createDepartmentIntegration(departmentName) {
  const integrationCode = `
// ========================================
// تكامل Supabase لـ ${departmentName}
// ========================================

// تهيئة Supabase
async function initializeSupabase() {
  try {
    if (window.SupabaseAPI) {
      supabaseClient = window.SupabaseAPI;
      console.log('✅ تم تحميل Supabase API في ${departmentName}');
      
      // اختبار الاتصال
      const testResult = await supabaseClient.getAllPatients();
      if (testResult !== null) {
        useSupabase = true;
        console.log('✅ تم تفعيل Supabase في ${departmentName}');
      }
    }
  } catch (error) {
    console.error('❌ خطأ في تهيئة Supabase في ${departmentName}:', error);
    useSupabase = false;
  }
}

// تهيئة Supabase عند تحميل الصفحة
setTimeout(initializeSupabase, 1000);

// وظائف مخصصة للقسم
async function loadDepartmentData() {
  if (useSupabase && supabaseClient) {
    try {
      // جلب البيانات من Supabase
      const patients = await supabaseClient.getAllPatients();
      const labRequests = await supabaseClient.getAllLabRequests();
      const pharmacyOrders = await supabaseClient.getAllPharmacyOrders();
      
      console.log('📊 تم تحميل بيانات ${departmentName} من Supabase');
      return { patients, labRequests, pharmacyOrders };
    } catch (error) {
      console.error('خطأ في تحميل بيانات ${departmentName}:', error);
      return null;
    }
  }
  return null;
}

// حفظ البيانات في Supabase
async function saveToSupabase(data, collection) {
  if (useSupabase && supabaseClient) {
    try {
      let result;
      switch (collection) {
        case 'patients':
          result = await supabaseClient.addPatient(data);
          break;
        case 'lab_requests':
          result = await supabaseClient.sendLabRequest(data);
          break;
        case 'pharmacy_orders':
          result = await supabaseClient.sendPharmacyOrder(data);
          break;
        default:
          console.log('نوع البيانات غير مدعوم:', collection);
          return null;
      }
      
      console.log('✅ تم حفظ البيانات في Supabase');
      return result;
    } catch (error) {
      console.error('خطأ في حفظ البيانات في Supabase:', error);
      return null;
    }
  }
  return null;
}
`;

  return integrationCode;
}

// دالة لإنشاء ملف تكامل شامل
function createUniversalIntegration() {
  return `
// ========================================
// تكامل Supabase الشامل لجميع الأقسام
// ========================================

// متغيرات عامة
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

// وظائف عامة لجميع الأقسام
async function loadAllData() {
  if (useSupabase && supabaseClient) {
    try {
      const [patients, labRequests, pharmacyOrders, notifications] = await Promise.all([
        supabaseClient.getAllPatients(),
        supabaseClient.getAllLabRequests(),
        supabaseClient.getAllPharmacyOrders(),
        supabaseClient.getNotifications()
      ]);
      
      return { patients, labRequests, pharmacyOrders, notifications };
    } catch (error) {
      console.error('خطأ في تحميل البيانات:', error);
      return null;
    }
  }
  return null;
}

// حفظ البيانات في Supabase
async function saveDataToSupabase(data, type) {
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
        case 'treatment_plan':
          result = await supabaseClient.addTreatmentPlan(data);
          break;
        case 'notification':
          result = await supabaseClient.addNotification(data);
          break;
        default:
          console.log('نوع البيانات غير مدعوم:', type);
          return null;
      }
      
      console.log('✅ تم حفظ البيانات في Supabase');
      return result;
    } catch (error) {
      console.error('خطأ في حفظ البيانات في Supabase:', error);
      return null;
    }
  }
  return null;
}

// تحديث البيانات في Supabase
async function updateDataInSupabase(id, data, type) {
  if (useSupabase && supabaseClient) {
    try {
      let result;
      switch (type) {
        case 'patient':
          result = await supabaseClient.updatePatient(id, data);
          break;
        case 'lab_request':
          result = await supabaseClient.updateLabRequestStatus(id, data.status);
          break;
        case 'pharmacy_order':
          result = await supabaseClient.updatePharmacyOrderStatus(id, data.status);
          break;
        default:
          console.log('نوع البيانات غير مدعوم للتحديث:', type);
          return null;
      }
      
      console.log('✅ تم تحديث البيانات في Supabase');
      return result;
    } catch (error) {
      console.error('خطأ في تحديث البيانات في Supabase:', error);
      return null;
    }
  }
  return null;
}

// حذف البيانات من Supabase
async function deleteDataFromSupabase(id, type) {
  if (useSupabase && supabaseClient) {
    try {
      let result;
      switch (type) {
        case 'patient':
          result = await supabaseClient.deletePatient(id);
          break;
        default:
          console.log('نوع البيانات غير مدعوم للحذف:', type);
          return null;
      }
      
      console.log('✅ تم حذف البيانات من Supabase');
      return result;
    } catch (error) {
      console.error('خطأ في حذف البيانات من Supabase:', error);
      return null;
    }
  }
  return null;
}

// جلب الإحصائيات
async function getDepartmentStats(department) {
  if (useSupabase && supabaseClient) {
    try {
      const stats = await supabaseClient.getDepartmentStats(department);
      return stats;
    } catch (error) {
      console.error('خطأ في جلب الإحصائيات:', error);
      return null;
    }
  }
  return null;
}

// جلب الإشعارات
async function getDepartmentNotifications(department) {
  if (useSupabase && supabaseClient) {
    try {
      const notifications = await supabaseClient.getNotifications(department);
      return notifications;
    } catch (error) {
      console.error('خطأ في جلب الإشعارات:', error);
      return null;
    }
  }
  return null;
}

// إضافة إشعار جديد
async function addDepartmentNotification(title, message, type, department, patientId = null) {
  if (useSupabase && supabaseClient) {
    try {
      const notificationData = {
        title,
        message,
        type,
        department,
        patientId
      };
      
      const result = await supabaseClient.addNotification(notificationData);
      return result;
    } catch (error) {
      console.error('خطأ في إضافة الإشعار:', error);
      return null;
    }
  }
  return null;
}

// تصدير الدوال للاستخدام
window.SupabaseIntegration = {
  initializeSupabase,
  loadAllData,
  saveDataToSupabase,
  updateDataInSupabase,
  deleteDataFromSupabase,
  getDepartmentStats,
  getDepartmentNotifications,
  addDepartmentNotification
};
`;
}

// تصدير الدوال
window.SupabaseQuickIntegration = {
  addSupabaseToFile,
  createDepartmentIntegration,
  createUniversalIntegration,
  departments
};

console.log('✅ تم تحميل Supabase Quick Integration بنجاح!');
console.log('استخدم window.SupabaseQuickIntegration للوصول إلى الدوال');
