-- ========================================
-- إنشاء جداول قاعدة البيانات لـ Supabase
-- نظام إدارة المستشفى
-- ========================================

-- 1) جدول المرضى
CREATE TABLE IF NOT EXISTS patients (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('male', 'female')),
    date_of_birth DATE,
    phone VARCHAR(20),
    address TEXT,
    national_id VARCHAR(20) UNIQUE,
    age INTEGER,
    temperature DECIMAL(4,2),
    weight DECIMAL(5,2),
    blood_pressure VARCHAR(20),
    pulse INTEGER,
    oxygen_saturation INTEGER,
    symptoms TEXT,
    chronic_diseases TEXT,
    previous_surgeries TEXT,
    department VARCHAR(50) NOT NULL,
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
    status VARCHAR(20) DEFAULT 'waiting' CHECK (status IN ('waiting', 'in-treatment', 'completed', 'discharged')),
    admission_time TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2) جدول طلبات المختبر
CREATE TABLE IF NOT EXISTS lab_requests (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    patient_gender VARCHAR(10),
    test_type VARCHAR(100) NOT NULL,
    urgency VARCHAR(20) DEFAULT 'normal' CHECK (urgency IN ('normal', 'urgent', 'stat')),
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
    notes TEXT,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'completed', 'cancelled')),
    requested_by VARCHAR(255),
    department VARCHAR(100),
    requested_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3) جدول نتائج المختبر
CREATE TABLE IF NOT EXISTS lab_results (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    lab_request_id UUID REFERENCES lab_requests(id) ON DELETE CASCADE,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    test_type VARCHAR(100) NOT NULL,
    results JSONB NOT NULL,
    all_normal BOOLEAN DEFAULT true,
    technician VARCHAR(255),
    completed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    status VARCHAR(20) DEFAULT 'completed' CHECK (status IN ('pending', 'completed', 'cancelled')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 4) جدول طلبات الأشعة
CREATE TABLE IF NOT EXISTS xray_requests (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    patient_gender VARCHAR(10),
    xray_type VARCHAR(100) NOT NULL,
    body_part VARCHAR(100),
    urgency VARCHAR(20) DEFAULT 'normal' CHECK (urgency IN ('normal', 'urgent', 'stat')),
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
    notes TEXT,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'completed', 'cancelled')),
    requested_by VARCHAR(255),
    department VARCHAR(100),
    requested_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 5) جدول نتائج الأشعة
CREATE TABLE IF NOT EXISTS xray_results (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    xray_request_id UUID REFERENCES xray_requests(id) ON DELETE CASCADE,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    xray_type VARCHAR(100) NOT NULL,
    body_part VARCHAR(100),
    result_description TEXT,
    radiologist VARCHAR(255),
    image_url TEXT,
    completed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    status VARCHAR(20) DEFAULT 'completed' CHECK (status IN ('pending', 'completed', 'cancelled')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 6) جدول طلبات السونار
CREATE TABLE IF NOT EXISTS ultrasound_requests (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    patient_gender VARCHAR(10),
    ultrasound_type VARCHAR(100) NOT NULL,
    body_part VARCHAR(100),
    urgency VARCHAR(20) DEFAULT 'normal' CHECK (urgency IN ('normal', 'urgent', 'stat')),
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
    notes TEXT,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'completed', 'cancelled')),
    requested_by VARCHAR(255),
    department VARCHAR(100),
    requested_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 7) جدول نتائج السونار
CREATE TABLE IF NOT EXISTS ultrasound_results (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    ultrasound_request_id UUID REFERENCES ultrasound_requests(id) ON DELETE CASCADE,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    ultrasound_type VARCHAR(100) NOT NULL,
    body_part VARCHAR(100),
    result_description TEXT,
    technician VARCHAR(255),
    image_url TEXT,
    completed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    status VARCHAR(20) DEFAULT 'completed' CHECK (status IN ('pending', 'completed', 'cancelled')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 8) جدول خطط العلاج
CREATE TABLE IF NOT EXISTS treatment_plans (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    prescribing_doctor VARCHAR(255) NOT NULL,
    doctor_specialty VARCHAR(100),
    doctor_id VARCHAR(50),
    treatment_type VARCHAR(100) NOT NULL,
    treatment_priority VARCHAR(20) DEFAULT 'medium' CHECK (treatment_priority IN ('low', 'medium', 'high', 'urgent')),
    treatment_details TEXT NOT NULL,
    dosage VARCHAR(100),
    frequency VARCHAR(100),
    duration VARCHAR(100),
    special_instructions TEXT,
    preparations JSONB,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'completed', 'cancelled', 'transferred')),
    transfer_required BOOLEAN DEFAULT false,
    transfer_department VARCHAR(100),
    transfer_urgency VARCHAR(20),
    transfer_reason TEXT,
    created_by VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 9) جدول طلبات الصيدلية
CREATE TABLE IF NOT EXISTS pharmacy_orders (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    patient_gender VARCHAR(10),
    department VARCHAR(100) NOT NULL,
    medications JSONB NOT NULL,
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'ready', 'completed', 'cancelled')),
    requested_by VARCHAR(255),
    doctor_specialty VARCHAR(100),
    doctor_id VARCHAR(50),
    special_instructions TEXT,
    requested_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 10) جدول الإشعارات
CREATE TABLE IF NOT EXISTS notifications (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type VARCHAR(50) DEFAULT 'info' CHECK (type IN ('info', 'success', 'warning', 'error', 'urgent')),
    department VARCHAR(100),
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    related_id UUID,
    related_type VARCHAR(50),
    status VARCHAR(20) DEFAULT 'unread' CHECK (status IN ('unread', 'read')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    read_at TIMESTAMP WITH TIME ZONE
);

-- 11) جدول المستخدمين (الأطباء والموظفين)
CREATE TABLE IF NOT EXISTS users (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL CHECK (role IN ('doctor', 'nurse', 'technician', 'pharmacist', 'admin')),
    specialty VARCHAR(100),
    department VARCHAR(100),
    phone VARCHAR(20),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 12) جدول المخزون الصيدلي
CREATE TABLE IF NOT EXISTS pharmacy_inventory (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    medication_name VARCHAR(255) NOT NULL,
    generic_name VARCHAR(255),
    category VARCHAR(100),
    dosage_form VARCHAR(50),
    strength VARCHAR(100),
    quantity INTEGER NOT NULL DEFAULT 0,
    minimum_stock INTEGER DEFAULT 10,
    unit_price DECIMAL(10,2),
    expiry_date DATE,
    supplier VARCHAR(255),
    batch_number VARCHAR(100),
    status VARCHAR(20) DEFAULT 'available' CHECK (status IN ('available', 'low_stock', 'out_of_stock', 'expired')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ========================================
-- إنشاء الفهارس لتحسين الأداء
-- ========================================

-- فهارس للمرضى
CREATE INDEX IF NOT EXISTS idx_patients_department ON patients(department);
CREATE INDEX IF NOT EXISTS idx_patients_status ON patients(status);
CREATE INDEX IF NOT EXISTS idx_patients_priority ON patients(priority);
CREATE INDEX IF NOT EXISTS idx_patients_created_at ON patients(created_at);

-- فهارس لطلبات المختبر
CREATE INDEX IF NOT EXISTS idx_lab_requests_patient_id ON lab_requests(patient_id);
CREATE INDEX IF NOT EXISTS idx_lab_requests_status ON lab_requests(status);
CREATE INDEX IF NOT EXISTS idx_lab_requests_priority ON lab_requests(priority);
CREATE INDEX IF NOT EXISTS idx_lab_requests_requested_at ON lab_requests(requested_at);

-- فهارس لنتائج المختبر
CREATE INDEX IF NOT EXISTS idx_lab_results_patient_id ON lab_results(patient_id);
CREATE INDEX IF NOT EXISTS idx_lab_results_lab_request_id ON lab_results(lab_request_id);
CREATE INDEX IF NOT EXISTS idx_lab_results_completed_at ON lab_results(completed_at);

-- فهارس لطلبات الأشعة
CREATE INDEX IF NOT EXISTS idx_xray_requests_patient_id ON xray_requests(patient_id);
CREATE INDEX IF NOT EXISTS idx_xray_requests_status ON xray_requests(status);
CREATE INDEX IF NOT EXISTS idx_xray_requests_priority ON xray_requests(priority);

-- فهارس لطلبات السونار
CREATE INDEX IF NOT EXISTS idx_ultrasound_requests_patient_id ON ultrasound_requests(patient_id);
CREATE INDEX IF NOT EXISTS idx_ultrasound_requests_status ON ultrasound_requests(status);
CREATE INDEX IF NOT EXISTS idx_ultrasound_requests_priority ON ultrasound_requests(priority);

-- فهارس لخطط العلاج
CREATE INDEX IF NOT EXISTS idx_treatment_plans_patient_id ON treatment_plans(patient_id);
CREATE INDEX IF NOT EXISTS idx_treatment_plans_status ON treatment_plans(status);
CREATE INDEX IF NOT EXISTS idx_treatment_plans_priority ON treatment_plans(treatment_priority);

-- فهارس لطلبات الصيدلية
CREATE INDEX IF NOT EXISTS idx_pharmacy_orders_patient_id ON pharmacy_orders(patient_id);
CREATE INDEX IF NOT EXISTS idx_pharmacy_orders_status ON pharmacy_orders(status);
CREATE INDEX IF NOT EXISTS idx_pharmacy_orders_priority ON pharmacy_orders(priority);
CREATE INDEX IF NOT EXISTS idx_pharmacy_orders_department ON pharmacy_orders(department);

-- فهارس للإشعارات
CREATE INDEX IF NOT EXISTS idx_notifications_department ON notifications(department);
CREATE INDEX IF NOT EXISTS idx_notifications_status ON notifications(status);
CREATE INDEX IF NOT EXISTS idx_notifications_patient_id ON notifications(patient_id);
CREATE INDEX IF NOT EXISTS idx_notifications_created_at ON notifications(created_at);

-- فهارس للمخزون الصيدلي
CREATE INDEX IF NOT EXISTS idx_pharmacy_inventory_status ON pharmacy_inventory(status);
CREATE INDEX IF NOT EXISTS idx_pharmacy_inventory_category ON pharmacy_inventory(category);
CREATE INDEX IF NOT EXISTS idx_pharmacy_inventory_expiry_date ON pharmacy_inventory(expiry_date);

-- ========================================
-- إنشاء الدوال المطلوبة
-- ========================================

-- دالة لتحديث updated_at تلقائياً
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- تطبيق الدالة على الجداول المطلوبة
CREATE TRIGGER update_patients_updated_at BEFORE UPDATE ON patients FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_lab_requests_updated_at BEFORE UPDATE ON lab_requests FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_xray_requests_updated_at BEFORE UPDATE ON xray_requests FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_ultrasound_requests_updated_at BEFORE UPDATE ON ultrasound_requests FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_treatment_plans_updated_at BEFORE UPDATE ON treatment_plans FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_pharmacy_orders_updated_at BEFORE UPDATE ON pharmacy_orders FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_pharmacy_inventory_updated_at BEFORE UPDATE ON pharmacy_inventory FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ========================================
-- إدراج بيانات تجريبية
-- ========================================

-- إدراج مستخدمين تجريبيين
INSERT INTO users (username, email, full_name, role, specialty, department) VALUES
('admin', 'admin@hospital.com', 'مدير النظام', 'admin', 'إدارة', 'إدارة'),
('doctor1', 'doctor1@hospital.com', 'د. أحمد محمد', 'doctor', 'طوارئ', 'طوارئ الأطفال'),
('nurse1', 'nurse1@hospital.com', 'ممرضة سارة', 'nurse', 'تمريض', 'طوارئ الأطفال'),
('pharmacist1', 'pharmacist1@hospital.com', 'صيدلي خالد', 'pharmacist', 'صيدلة', 'صيدلية الطوارئ');

-- إدراج أدوية تجريبية
INSERT INTO pharmacy_inventory (medication_name, generic_name, category, dosage_form, strength, quantity, minimum_stock, unit_price, expiry_date, supplier) VALUES
('باراسيتامول', 'Paracetamol', 'مسكنات', 'حقن', '500mg', 100, 20, 2.50, '2025-12-31', 'شركة الأدوية'),
('أموكسيسيلين', 'Amoxicillin', 'مضادات حيوية', 'حقن', '1g', 50, 10, 5.00, '2025-11-30', 'شركة الأدوية'),
('سالين', 'Saline', 'محاليل', 'مصل', '0.9%', 200, 50, 1.00, '2025-10-31', 'شركة الأدوية'),
('ديكساميثازون', 'Dexamethasone', 'كورتيزون', 'حقن', '4mg', 30, 5, 3.50, '2025-09-30', 'شركة الأدوية');

-- ========================================
-- إنشاء السياسات الأمنية (Row Level Security)
-- ========================================

-- تفعيل RLS على جميع الجداول
ALTER TABLE patients ENABLE ROW LEVEL SECURITY;
ALTER TABLE lab_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE lab_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE xray_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE xray_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE ultrasound_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE ultrasound_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE treatment_plans ENABLE ROW LEVEL SECURITY;
ALTER TABLE pharmacy_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE pharmacy_inventory ENABLE ROW LEVEL SECURITY;

-- سياسات عامة للقراءة (يمكن تعديلها حسب الحاجة)
CREATE POLICY "Enable read access for all users" ON patients FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON lab_requests FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON lab_results FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON xray_requests FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON xray_results FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON ultrasound_requests FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON ultrasound_results FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON treatment_plans FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON pharmacy_orders FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON notifications FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON users FOR SELECT USING (true);
CREATE POLICY "Enable read access for all users" ON pharmacy_inventory FOR SELECT USING (true);

-- سياسات للكتابة (يمكن تعديلها حسب الحاجة)
CREATE POLICY "Enable insert for all users" ON patients FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON lab_requests FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON lab_results FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON xray_requests FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON xray_results FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON ultrasound_requests FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON ultrasound_results FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON treatment_plans FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON pharmacy_orders FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON notifications FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON users FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable insert for all users" ON pharmacy_inventory FOR INSERT WITH CHECK (true);

-- سياسات للتحديث
CREATE POLICY "Enable update for all users" ON patients FOR UPDATE USING (true);
CREATE POLICY "Enable update for all users" ON lab_requests FOR UPDATE USING (true);
CREATE POLICY "Enable update for all users" ON xray_requests FOR UPDATE USING (true);
CREATE POLICY "Enable update for all users" ON ultrasound_requests FOR UPDATE USING (true);
CREATE POLICY "Enable update for all users" ON treatment_plans FOR UPDATE USING (true);
CREATE POLICY "Enable update for all users" ON pharmacy_orders FOR UPDATE USING (true);
CREATE POLICY "Enable update for all users" ON notifications FOR UPDATE USING (true);
CREATE POLICY "Enable update for all users" ON users FOR UPDATE USING (true);
CREATE POLICY "Enable update for all users" ON pharmacy_inventory FOR UPDATE USING (true);

-- سياسات للحذف
CREATE POLICY "Enable delete for all users" ON patients FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON lab_requests FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON lab_results FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON xray_requests FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON xray_results FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON ultrasound_requests FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON ultrasound_results FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON treatment_plans FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON pharmacy_orders FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON notifications FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON users FOR DELETE USING (true);
CREATE POLICY "Enable delete for all users" ON pharmacy_inventory FOR DELETE USING (true);

-- ========================================
-- إنشاء Views مفيدة
-- ========================================

-- View لعرض إحصائيات المرضى
CREATE OR REPLACE VIEW patient_stats AS
SELECT 
    department,
    status,
    priority,
    COUNT(*) as count
FROM patients
GROUP BY department, status, priority;

-- View لعرض الطلبات المعلقة
CREATE OR REPLACE VIEW pending_requests AS
SELECT 
    'lab' as request_type,
    id,
    patient_name,
    test_type as request_details,
    priority,
    requested_at
FROM lab_requests
WHERE status = 'pending'
UNION ALL
SELECT 
    'xray' as request_type,
    id,
    patient_name,
    xray_type as request_details,
    priority,
    requested_at
FROM xray_requests
WHERE status = 'pending'
UNION ALL
SELECT 
    'ultrasound' as request_type,
    id,
    patient_name,
    ultrasound_type as request_details,
    priority,
    requested_at
FROM ultrasound_requests
WHERE status = 'pending'
UNION ALL
SELECT 
    'pharmacy' as request_type,
    id,
    patient_name,
    department as request_details,
    priority,
    requested_at
FROM pharmacy_orders
WHERE status = 'pending'
ORDER BY requested_at DESC;

-- ========================================
-- إنشاء الدوال المساعدة
-- ========================================

-- دالة للحصول على إحصائيات سريعة
CREATE OR REPLACE FUNCTION get_hospital_stats()
RETURNS JSON AS $$
DECLARE
    result JSON;
BEGIN
    SELECT json_build_object(
        'total_patients', (SELECT COUNT(*) FROM patients),
        'waiting_patients', (SELECT COUNT(*) FROM patients WHERE status = 'waiting'),
        'in_treatment_patients', (SELECT COUNT(*) FROM patients WHERE status = 'in-treatment'),
        'completed_patients', (SELECT COUNT(*) FROM patients WHERE status = 'completed'),
        'pending_lab_requests', (SELECT COUNT(*) FROM lab_requests WHERE status = 'pending'),
        'pending_xray_requests', (SELECT COUNT(*) FROM xray_requests WHERE status = 'pending'),
        'pending_ultrasound_requests', (SELECT COUNT(*) FROM ultrasound_requests WHERE status = 'pending'),
        'pending_pharmacy_orders', (SELECT COUNT(*) FROM pharmacy_orders WHERE status = 'pending'),
        'unread_notifications', (SELECT COUNT(*) FROM notifications WHERE status = 'unread')
    ) INTO result;
    
    RETURN result;
END;
$$ LANGUAGE plpgsql;

-- دالة للبحث في المرضى
CREATE OR REPLACE FUNCTION search_patients(search_term TEXT)
RETURNS TABLE(
    id UUID,
    full_name VARCHAR(255),
    phone VARCHAR(20),
    national_id VARCHAR(20),
    department VARCHAR(50),
    status VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        p.id,
        p.full_name,
        p.phone,
        p.national_id,
        p.department,
        p.status,
        p.created_at
    FROM patients p
    WHERE 
        p.full_name ILIKE '%' || search_term || '%' OR
        p.phone ILIKE '%' || search_term || '%' OR
        p.national_id ILIKE '%' || search_term || '%'
    ORDER BY p.created_at DESC;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- إنشاء الجداول المكملة
-- ========================================

-- جدول سجل العمليات (Audit Log)
CREATE TABLE IF NOT EXISTS audit_log (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id UUID NOT NULL,
    operation VARCHAR(20) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    old_values JSONB,
    new_values JSONB,
    user_id UUID,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- جدول الإعدادات
CREATE TABLE IF NOT EXISTS settings (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    key VARCHAR(100) UNIQUE NOT NULL,
    value TEXT,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- إدراج إعدادات افتراضية
INSERT INTO settings (key, value, description) VALUES
('hospital_name', 'مستشفى الطوارئ', 'اسم المستشفى'),
('hospital_address', 'عمان، الأردن', 'عنوان المستشفى'),
('hospital_phone', '0790000000', 'رقم هاتف المستشفى'),
('low_stock_threshold', '10', 'حد الإنذار للمخزون المنخفض'),
('notification_retention_days', '30', 'عدد أيام الاحتفاظ بالإشعارات');

-- ========================================
-- إنشاء الدوال النهائية
-- ========================================

-- دالة لتنظيف البيانات القديمة
CREATE OR REPLACE FUNCTION cleanup_old_data()
RETURNS VOID AS $$
DECLARE
    retention_days INTEGER;
BEGIN
    -- الحصول على عدد أيام الاحتفاظ من الإعدادات
    SELECT value::INTEGER INTO retention_days FROM settings WHERE key = 'notification_retention_days';
    
    -- حذف الإشعارات القديمة
    DELETE FROM notifications 
    WHERE created_at < NOW() - INTERVAL '1 day' * retention_days;
    
    -- حذف سجل العمليات القديم
    DELETE FROM audit_log 
    WHERE timestamp < NOW() - INTERVAL '90 days';
    
    RAISE NOTICE 'تم تنظيف البيانات القديمة بنجاح';
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- إنشاء جدولة لتنظيف البيانات
-- ========================================

-- إنشاء جدولة لتنظيف البيانات يومياً (يتطلب تفعيل pg_cron)
-- SELECT cron.schedule('cleanup-old-data', '0 2 * * *', 'SELECT cleanup_old_data();');

-- ========================================
-- إنهاء إنشاء قاعدة البيانات
-- ========================================

-- عرض رسالة النجاح
DO $$
BEGIN
    RAISE NOTICE 'تم إنشاء قاعدة البيانات بنجاح!';
    RAISE NOTICE 'تم إنشاء % جدول', (SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public');
    RAISE NOTICE 'تم إنشاء % فهرس', (SELECT COUNT(*) FROM pg_indexes WHERE schemaname = 'public');
    RAISE NOTICE 'تم إنشاء % دالة', (SELECT COUNT(*) FROM information_schema.routines WHERE routine_schema = 'public');
END $$;
