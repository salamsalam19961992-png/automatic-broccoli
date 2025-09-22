-- ========================================
-- فحص هيكل قاعدة البيانات
-- نظام إدارة المستشفى - Supabase
-- ========================================

-- فحص جميع الجداول الموجودة
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- فحص أعمدة جدول المرضى
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'patients'
ORDER BY ordinal_position;

-- فحص أعمدة جدول طلبات المختبر
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'lab_requests'
ORDER BY ordinal_position;

-- فحص أعمدة جدول طلبات الأشعة
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'radiology_requests'
ORDER BY ordinal_position;

-- فحص أعمدة جدول طلبات الموجات فوق الصوتية
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'ultrasound_requests'
ORDER BY ordinal_position;

-- فحص أعمدة جدول خطط العلاج
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'treatment_plans'
ORDER BY ordinal_position;

-- فحص أعمدة جدول طلبات الصيدلية
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'pharmacy_orders'
ORDER BY ordinal_position;

-- فحص جميع الأعمدة التي تحتوي على "priority"
SELECT 
    table_name,
    column_name,
    data_type,
    column_default
FROM information_schema.columns 
WHERE column_name LIKE '%priority%'
ORDER BY table_name, column_name;
