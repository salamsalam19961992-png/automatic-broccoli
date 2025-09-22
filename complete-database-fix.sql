-- ========================================
-- إصلاح شامل لقاعدة البيانات
-- نظام إدارة المستشفى - Supabase
-- ========================================

-- 1. إنشاء الجداول إذا لم تكن موجودة
-- ========================================

-- جدول المرضى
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

-- جدول طلبات المختبر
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

-- جدول نتائج المختبر
CREATE TABLE IF NOT EXISTS lab_results (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    lab_request_id UUID REFERENCES lab_requests(id) ON DELETE CASCADE,
    results JSONB NOT NULL,
    all_normal BOOLEAN DEFAULT false,
    notes TEXT,
    completed_by VARCHAR(255),
    completed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- جدول طلبات الأشعة
CREATE TABLE IF NOT EXISTS radiology_requests (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    patient_gender VARCHAR(10),
    exam_type VARCHAR(100) NOT NULL,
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

-- جدول نتائج الأشعة
CREATE TABLE IF NOT EXISTS radiology_results (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    radiology_request_id UUID REFERENCES radiology_requests(id) ON DELETE CASCADE,
    findings TEXT,
    impression TEXT,
    recommendations TEXT,
    images JSONB,
    completed_by VARCHAR(255),
    completed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- جدول طلبات الموجات فوق الصوتية
CREATE TABLE IF NOT EXISTS ultrasound_requests (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    patient_gender VARCHAR(10),
    exam_type VARCHAR(100) NOT NULL,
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

-- جدول نتائج الموجات فوق الصوتية
CREATE TABLE IF NOT EXISTS ultrasound_results (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    ultrasound_request_id UUID REFERENCES ultrasound_requests(id) ON DELETE CASCADE,
    findings TEXT,
    impression TEXT,
    recommendations TEXT,
    images JSONB,
    completed_by VARCHAR(255),
    completed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- جدول خطط العلاج
CREATE TABLE IF NOT EXISTS treatment_plans (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    patient_gender VARCHAR(10),
    diagnosis TEXT,
    treatment_description TEXT,
    medications JSONB,
    treatment_priority VARCHAR(20) DEFAULT 'medium' CHECK (treatment_priority IN ('low', 'medium', 'high', 'urgent')),
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'in-progress', 'completed', 'cancelled')),
    prescribed_by VARCHAR(255),
    department VARCHAR(100),
    prescribed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- جدول طلبات الصيدلية
CREATE TABLE IF NOT EXISTS pharmacy_orders (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE CASCADE,
    patient_name VARCHAR(255) NOT NULL,
    patient_age INTEGER,
    patient_gender VARCHAR(10),
    medications JSONB NOT NULL,
    priority VARCHAR(20) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'urgent')),
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'ready', 'completed', 'cancelled')),
    notes TEXT,
    requested_by VARCHAR(255),
    department VARCHAR(100),
    requested_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- جدول الإشعارات
CREATE TABLE IF NOT EXISTS notifications (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    department VARCHAR(100) NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type VARCHAR(20) DEFAULT 'info' CHECK (type IN ('info', 'success', 'warning', 'error')),
    is_read BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- جدول المستخدمين
CREATE TABLE IF NOT EXISTS users (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL CHECK (role IN ('doctor', 'nurse', 'pharmacist', 'lab_technician', 'admin')),
    department VARCHAR(100),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- جدول مخزون الصيدلية
CREATE TABLE IF NOT EXISTS pharmacy_inventory (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    medication_name VARCHAR(255) NOT NULL,
    generic_name VARCHAR(255),
    dosage_form VARCHAR(100),
    strength VARCHAR(100),
    unit VARCHAR(50),
    quantity INTEGER NOT NULL DEFAULT 0,
    minimum_stock INTEGER DEFAULT 10,
    expiry_date DATE,
    supplier VARCHAR(255),
    cost_per_unit DECIMAL(10,2),
    department VARCHAR(100),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. إضافة الأعمدة المفقودة
-- ========================================

-- إضافة عمود الأولوية لجميع الجداول إذا لم يكن موجوداً
DO $$ 
BEGIN
    -- جدول المرضى
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'patients' AND column_name = 'priority'
    ) THEN
        ALTER TABLE patients ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
    END IF;
    
    -- جدول طلبات المختبر
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'lab_requests' AND column_name = 'priority'
    ) THEN
        ALTER TABLE lab_requests ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
    END IF;
    
    -- جدول طلبات الأشعة
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'radiology_requests' AND column_name = 'priority'
    ) THEN
        ALTER TABLE radiology_requests ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
    END IF;
    
    -- جدول طلبات الموجات فوق الصوتية
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'ultrasound_requests' AND column_name = 'priority'
    ) THEN
        ALTER TABLE ultrasound_requests ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
    END IF;
    
    -- جدول خطط العلاج
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'treatment_plans' AND column_name = 'treatment_priority'
    ) THEN
        ALTER TABLE treatment_plans ADD COLUMN treatment_priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (treatment_priority IN ('low', 'medium', 'high', 'urgent'));
    END IF;
    
    -- جدول طلبات الصيدلية
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'pharmacy_orders' AND column_name = 'priority'
    ) THEN
        ALTER TABLE pharmacy_orders ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
    END IF;
END $$;

-- 3. إنشاء الفهارس
-- ========================================

-- فهارس لجدول المرضى
CREATE INDEX IF NOT EXISTS idx_patients_department ON patients(department);
CREATE INDEX IF NOT EXISTS idx_patients_priority ON patients(priority);
CREATE INDEX IF NOT EXISTS idx_patients_status ON patients(status);
CREATE INDEX IF NOT EXISTS idx_patients_created_at ON patients(created_at);

-- فهارس لجدول طلبات المختبر
CREATE INDEX IF NOT EXISTS idx_lab_requests_patient_id ON lab_requests(patient_id);
CREATE INDEX IF NOT EXISTS idx_lab_requests_status ON lab_requests(status);
CREATE INDEX IF NOT EXISTS idx_lab_requests_priority ON lab_requests(priority);
CREATE INDEX IF NOT EXISTS idx_lab_requests_department ON lab_requests(department);

-- فهارس لجدول طلبات الأشعة
CREATE INDEX IF NOT EXISTS idx_radiology_requests_patient_id ON radiology_requests(patient_id);
CREATE INDEX IF NOT EXISTS idx_radiology_requests_status ON radiology_requests(status);
CREATE INDEX IF NOT EXISTS idx_radiology_requests_priority ON radiology_requests(priority);

-- فهارس لجدول طلبات الموجات فوق الصوتية
CREATE INDEX IF NOT EXISTS idx_ultrasound_requests_patient_id ON ultrasound_requests(patient_id);
CREATE INDEX IF NOT EXISTS idx_ultrasound_requests_status ON ultrasound_requests(status);
CREATE INDEX IF NOT EXISTS idx_ultrasound_requests_priority ON ultrasound_requests(priority);

-- فهارس لجدول خطط العلاج
CREATE INDEX IF NOT EXISTS idx_treatment_plans_patient_id ON treatment_plans(patient_id);
CREATE INDEX IF NOT EXISTS idx_treatment_plans_status ON treatment_plans(status);
CREATE INDEX IF NOT EXISTS idx_treatment_plans_priority ON treatment_plans(treatment_priority);

-- فهارس لجدول طلبات الصيدلية
CREATE INDEX IF NOT EXISTS idx_pharmacy_orders_patient_id ON pharmacy_orders(patient_id);
CREATE INDEX IF NOT EXISTS idx_pharmacy_orders_status ON pharmacy_orders(status);
CREATE INDEX IF NOT EXISTS idx_pharmacy_orders_priority ON pharmacy_orders(priority);

-- فهارس لجدول الإشعارات
CREATE INDEX IF NOT EXISTS idx_notifications_department ON notifications(department);
CREATE INDEX IF NOT EXISTS idx_notifications_is_read ON notifications(is_read);
CREATE INDEX IF NOT EXISTS idx_notifications_created_at ON notifications(created_at);

-- 4. إنشاء سياسات الأمان (RLS)
-- ========================================

-- تفعيل RLS لجميع الجداول
ALTER TABLE patients ENABLE ROW LEVEL SECURITY;
ALTER TABLE lab_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE lab_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE radiology_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE radiology_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE ultrasound_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE ultrasound_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE treatment_plans ENABLE ROW LEVEL SECURITY;
ALTER TABLE pharmacy_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE pharmacy_inventory ENABLE ROW LEVEL SECURITY;

-- سياسات عامة للقراءة والكتابة (يمكن تخصيصها لاحقاً)
CREATE POLICY "Enable read access for all users" ON patients FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON patients FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON patients FOR UPDATE USING (true);

CREATE POLICY "Enable read access for all users" ON lab_requests FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON lab_requests FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON lab_requests FOR UPDATE USING (true);

CREATE POLICY "Enable read access for all users" ON lab_results FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON lab_results FOR INSERT WITH CHECK (true);

CREATE POLICY "Enable read access for all users" ON radiology_requests FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON radiology_requests FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON radiology_requests FOR UPDATE USING (true);

CREATE POLICY "Enable read access for all users" ON radiology_results FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON radiology_results FOR INSERT WITH CHECK (true);

CREATE POLICY "Enable read access for all users" ON ultrasound_requests FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON ultrasound_requests FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON ultrasound_requests FOR UPDATE USING (true);

CREATE POLICY "Enable read access for all users" ON ultrasound_results FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON ultrasound_results FOR INSERT WITH CHECK (true);

CREATE POLICY "Enable read access for all users" ON treatment_plans FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON treatment_plans FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON treatment_plans FOR UPDATE USING (true);

CREATE POLICY "Enable read access for all users" ON pharmacy_orders FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON pharmacy_orders FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON pharmacy_orders FOR UPDATE USING (true);

CREATE POLICY "Enable read access for all users" ON notifications FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON notifications FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON notifications FOR UPDATE USING (true);

CREATE POLICY "Enable read access for all users" ON users FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON users FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON users FOR UPDATE USING (true);

CREATE POLICY "Enable read access for all users" ON pharmacy_inventory FOR SELECT USING (true);
CREATE POLICY "Enable insert access for all users" ON pharmacy_inventory FOR INSERT WITH CHECK (true);
CREATE POLICY "Enable update access for all users" ON pharmacy_inventory FOR UPDATE USING (true);

-- 5. إدراج بيانات تجريبية
-- ========================================

-- إدراج مستخدمين تجريبيين
INSERT INTO users (username, email, full_name, role, department) VALUES
('admin', 'admin@hospital.com', 'مدير النظام', 'admin', 'إدارة'),
('doctor1', 'doctor1@hospital.com', 'د. أحمد محمد', 'doctor', 'طوارئ الأطفال'),
('nurse1', 'nurse1@hospital.com', 'ممرضة فاطمة', 'nurse', 'طوارئ الأطفال'),
('pharmacist1', 'pharmacist1@hospital.com', 'صيدلي خالد', 'pharmacist', 'صيدلية الطوارئ'),
('lab_tech1', 'lab_tech1@hospital.com', 'فني مختبر سارة', 'lab_technician', 'المختبر')
ON CONFLICT (username) DO NOTHING;

-- إدراج أدوية تجريبية
INSERT INTO pharmacy_inventory (medication_name, generic_name, dosage_form, strength, unit, quantity, minimum_stock, expiry_date, department) VALUES
('باراسيتامول', 'Paracetamol', 'حقن', '500mg', 'ampoule', 100, 20, '2025-12-31', 'طوارئ الأطفال'),
('إيبوبروفين', 'Ibuprofen', 'حقن', '400mg', 'ampoule', 80, 15, '2025-11-30', 'طوارئ الأطفال'),
('أمبيسيلين', 'Ampicillin', 'حقن', '1g', 'vial', 50, 10, '2025-10-31', 'طوارئ الأطفال'),
('سالين', 'Normal Saline', 'مصل', '0.9%', 'bag', 200, 50, '2025-09-30', 'طوارئ الأطفال'),
('جلوكوز', 'Dextrose', 'مصل', '5%', 'bag', 150, 30, '2025-08-31', 'طوارئ الأطفال')
ON CONFLICT DO NOTHING;

-- 6. إنشاء Views مفيدة
-- ========================================

-- عرض طلبات المختبر المعلقة
CREATE OR REPLACE VIEW pending_lab_requests AS
SELECT 
    lr.id,
    lr.patient_name,
    lr.patient_age,
    lr.test_type,
    lr.priority,
    lr.urgency,
    lr.requested_at,
    lr.department
FROM lab_requests lr
WHERE lr.status = 'pending'
ORDER BY 
    CASE lr.priority 
        WHEN 'urgent' THEN 1 
        WHEN 'high' THEN 2 
        WHEN 'medium' THEN 3 
        WHEN 'low' THEN 4 
    END,
    lr.requested_at DESC;

-- عرض تفاصيل المرضى الكاملة
CREATE OR REPLACE VIEW patient_full_details AS
SELECT 
    p.id,
    p.full_name,
    p.gender,
    p.age,
    p.temperature,
    p.weight,
    p.blood_pressure,
    p.pulse,
    p.oxygen_saturation,
    p.symptoms,
    p.chronic_diseases,
    p.previous_surgeries,
    p.department,
    p.priority,
    p.status,
    p.admission_time,
    p.created_at
FROM patients p
ORDER BY p.priority, p.admission_time DESC;

-- عرض إحصائيات سريعة
CREATE OR REPLACE VIEW quick_stats AS
SELECT 
    (SELECT COUNT(*) FROM patients WHERE status = 'waiting') as waiting_patients,
    (SELECT COUNT(*) FROM patients WHERE status = 'in-treatment') as in_treatment_patients,
    (SELECT COUNT(*) FROM lab_requests WHERE status = 'pending') as pending_lab_requests,
    (SELECT COUNT(*) FROM pharmacy_orders WHERE status = 'pending') as pending_pharmacy_orders,
    (SELECT COUNT(*) FROM notifications WHERE is_read = false) as unread_notifications;

-- 7. إنشاء سياسات التخزين (Storage Policies)
-- ========================================

-- إنشاء bucket للمستندات الطبية
INSERT INTO storage.buckets (id, name, public) 
VALUES ('medical-documents', 'medical-documents', true)
ON CONFLICT (id) DO NOTHING;

-- إنشاء bucket لصور الأشعة
INSERT INTO storage.buckets (id, name, public) 
VALUES ('radiology-images', 'radiology-images', true)
ON CONFLICT (id) DO NOTHING;

-- إنشاء bucket لصور الموجات فوق الصوتية
INSERT INTO storage.buckets (id, name, public) 
VALUES ('ultrasound-images', 'ultrasound-images', true)
ON CONFLICT (id) DO NOTHING;

-- إنشاء bucket لمستندات التمريض
INSERT INTO storage.buckets (id, name, public) 
VALUES ('nursing-documents', 'nursing-documents', true)
ON CONFLICT (id) DO NOTHING;

-- سياسات للمستندات الطبية
CREATE POLICY "Allow public read access to medical documents" 
ON storage.objects FOR SELECT 
USING (bucket_id = 'medical-documents');

CREATE POLICY "Allow authenticated users to upload medical documents" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'medical-documents' 
    AND auth.role() = 'authenticated'
    AND (
        storage."extension"(name) IN ('pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png')
    )
);

CREATE POLICY "Allow authenticated users to update medical documents" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'medical-documents' 
    AND auth.role() = 'authenticated'
);

CREATE POLICY "Allow authenticated users to delete medical documents" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'medical-documents' 
    AND auth.role() = 'authenticated'
);

-- سياسات لصور الأشعة
CREATE POLICY "Allow public read access to radiology images" 
ON storage.objects FOR SELECT 
USING (bucket_id = 'radiology-images');

CREATE POLICY "Allow authenticated users to upload radiology images" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'radiology-images' 
    AND auth.role() = 'authenticated'
    AND storage."extension"(name) IN ('jpg', 'jpeg', 'png', 'dcm')
);

CREATE POLICY "Allow authenticated users to update radiology images" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'radiology-images' 
    AND auth.role() = 'authenticated'
);

CREATE POLICY "Allow authenticated users to delete radiology images" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'radiology-images' 
    AND auth.role() = 'authenticated'
);

-- سياسات لصور الموجات فوق الصوتية
CREATE POLICY "Allow public read access to ultrasound images" 
ON storage.objects FOR SELECT 
USING (bucket_id = 'ultrasound-images');

CREATE POLICY "Allow authenticated users to upload ultrasound images" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'ultrasound-images' 
    AND auth.role() = 'authenticated'
    AND storage."extension"(name) IN ('jpg', 'jpeg', 'png')
);

CREATE POLICY "Allow authenticated users to update ultrasound images" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'ultrasound-images' 
    AND auth.role() = 'authenticated'
);

CREATE POLICY "Allow authenticated users to delete ultrasound images" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'ultrasound-images' 
    AND auth.role() = 'authenticated'
);

-- سياسات لمستندات التمريض
CREATE POLICY "Allow public read access to nursing documents" 
ON storage.objects FOR SELECT 
USING (bucket_id = 'nursing-documents');

CREATE POLICY "Allow authenticated users to upload nursing documents" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'nursing-documents' 
    AND auth.role() = 'authenticated'
    AND (
        storage."extension"(name) IN ('pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png', 'txt')
    )
);

CREATE POLICY "Allow authenticated users to update nursing documents" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'nursing-documents' 
    AND auth.role() = 'authenticated'
);

CREATE POLICY "Allow authenticated users to delete nursing documents" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'nursing-documents' 
    AND auth.role() = 'authenticated'
);

-- رسالة نجاح
SELECT 'تم إنشاء وإصلاح قاعدة البيانات بنجاح! ✅' as message;
