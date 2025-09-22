-- ========================================
-- إصلاح أعمدة الأولوية المفقودة
-- نظام إدارة المستشفى - Supabase
-- ========================================

-- إضافة عمود الأولوية لجدول المرضى إذا لم يكن موجوداً
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'patients' 
        AND column_name = 'priority'
    ) THEN
        ALTER TABLE patients 
        ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
        
        RAISE NOTICE 'تم إضافة عمود الأولوية لجدول المرضى';
    ELSE
        RAISE NOTICE 'عمود الأولوية موجود بالفعل في جدول المرضى';
    END IF;
END $$;

-- إضافة عمود الأولوية لجدول طلبات المختبر إذا لم يكن موجوداً
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'lab_requests' 
        AND column_name = 'priority'
    ) THEN
        ALTER TABLE lab_requests 
        ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
        
        RAISE NOTICE 'تم إضافة عمود الأولوية لجدول طلبات المختبر';
    ELSE
        RAISE NOTICE 'عمود الأولوية موجود بالفعل في جدول طلبات المختبر';
    END IF;
END $$;

-- إضافة عمود الأولوية لجدول طلبات الأشعة إذا لم يكن موجوداً
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'radiology_requests' 
        AND column_name = 'priority'
    ) THEN
        ALTER TABLE radiology_requests 
        ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
        
        RAISE NOTICE 'تم إضافة عمود الأولوية لجدول طلبات الأشعة';
    ELSE
        RAISE NOTICE 'عمود الأولوية موجود بالفعل في جدول طلبات الأشعة';
    END IF;
END $$;

-- إضافة عمود الأولوية لجدول طلبات الموجات فوق الصوتية إذا لم يكن موجوداً
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'ultrasound_requests' 
        AND column_name = 'priority'
    ) THEN
        ALTER TABLE ultrasound_requests 
        ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
        
        RAISE NOTICE 'تم إضافة عمود الأولوية لجدول طلبات الموجات فوق الصوتية';
    ELSE
        RAISE NOTICE 'عمود الأولوية موجود بالفعل في جدول طلبات الموجات فوق الصوتية';
    END IF;
END $$;

-- إضافة عمود الأولوية لجدول خطط العلاج إذا لم يكن موجوداً
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'treatment_plans' 
        AND column_name = 'treatment_priority'
    ) THEN
        ALTER TABLE treatment_plans 
        ADD COLUMN treatment_priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (treatment_priority IN ('low', 'medium', 'high', 'urgent'));
        
        RAISE NOTICE 'تم إضافة عمود الأولوية لجدول خطط العلاج';
    ELSE
        RAISE NOTICE 'عمود الأولوية موجود بالفعل في جدول خطط العلاج';
    END IF;
END $$;

-- إضافة عمود الأولوية لجدول طلبات الصيدلية إذا لم يكن موجوداً
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'pharmacy_orders' 
        AND column_name = 'priority'
    ) THEN
        ALTER TABLE pharmacy_orders 
        ADD COLUMN priority VARCHAR(20) DEFAULT 'medium' 
        CHECK (priority IN ('low', 'medium', 'high', 'urgent'));
        
        RAISE NOTICE 'تم إضافة عمود الأولوية لجدول طلبات الصيدلية';
    ELSE
        RAISE NOTICE 'عمود الأولوية موجود بالفعل في جدول طلبات الصيدلية';
    END IF;
END $$;

-- التحقق من الأعمدة المضافة
SELECT 
    table_name,
    column_name,
    data_type,
    column_default
FROM information_schema.columns 
WHERE table_name IN ('patients', 'lab_requests', 'radiology_requests', 'ultrasound_requests', 'treatment_plans', 'pharmacy_orders')
AND column_name LIKE '%priority%'
ORDER BY table_name, column_name;
