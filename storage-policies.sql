-- ========================================
-- سياسات التخزين (Storage Policies)
-- نظام إدارة المستشفى - Supabase
-- ========================================

-- 1. إنشاء Buckets للتخزين
-- ========================================

-- إنشاء bucket للمستندات الطبية العامة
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

-- إنشاء bucket لصور المرضى
INSERT INTO storage.buckets (id, name, public) 
VALUES ('patient-photos', 'patient-photos', false)
ON CONFLICT (id) DO NOTHING;

-- إنشاء bucket للتقارير الطبية
INSERT INTO storage.buckets (id, name, public) 
VALUES ('medical-reports', 'medical-reports', false)
ON CONFLICT (id) DO NOTHING;

-- 2. سياسات المستندات الطبية العامة
-- ========================================

-- السماح بالقراءة العامة للمستندات الطبية
CREATE POLICY "Allow public read access to medical documents" 
ON storage.objects FOR SELECT 
USING (bucket_id = 'medical-documents');

-- السماح للمستخدمين المسجلين برفع المستندات الطبية
CREATE POLICY "Allow authenticated users to upload medical documents" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'medical-documents' 
    AND auth.role() = 'authenticated'
    AND (
        storage."extension"(name) IN ('pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png', 'gif')
    )
    AND (
        LOWER((storage.foldername(name))[1]) IN ('public', 'general', 'documents')
        OR storage.foldername(name) IS NULL
    )
);

-- السماح للمستخدمين المسجلين بتحديث المستندات الطبية
CREATE POLICY "Allow authenticated users to update medical documents" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'medical-documents' 
    AND auth.role() = 'authenticated'
);

-- السماح للمستخدمين المسجلين بحذف المستندات الطبية
CREATE POLICY "Allow authenticated users to delete medical documents" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'medical-documents' 
    AND auth.role() = 'authenticated'
);

-- 3. سياسات صور الأشعة
-- ========================================

-- السماح بالقراءة العامة لصور الأشعة
CREATE POLICY "Allow public read access to radiology images" 
ON storage.objects FOR SELECT 
USING (bucket_id = 'radiology-images');

-- السماح للمستخدمين المسجلين برفع صور الأشعة
CREATE POLICY "Allow authenticated users to upload radiology images" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'radiology-images' 
    AND auth.role() = 'authenticated'
    AND storage."extension"(name) IN ('jpg', 'jpeg', 'png', 'dcm', 'tiff')
    AND (
        LOWER((storage.foldername(name))[1]) IN ('public', 'radiology', 'xray')
        OR storage.foldername(name) IS NULL
    )
);

-- السماح للمستخدمين المسجلين بتحديث صور الأشعة
CREATE POLICY "Allow authenticated users to update radiology images" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'radiology-images' 
    AND auth.role() = 'authenticated'
);

-- السماح للمستخدمين المسجلين بحذف صور الأشعة
CREATE POLICY "Allow authenticated users to delete radiology images" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'radiology-images' 
    AND auth.role() = 'authenticated'
);

-- 4. سياسات صور الموجات فوق الصوتية
-- ========================================

-- السماح بالقراءة العامة لصور الموجات فوق الصوتية
CREATE POLICY "Allow public read access to ultrasound images" 
ON storage.objects FOR SELECT 
USING (bucket_id = 'ultrasound-images');

-- السماح للمستخدمين المسجلين برفع صور الموجات فوق الصوتية
CREATE POLICY "Allow authenticated users to upload ultrasound images" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'ultrasound-images' 
    AND auth.role() = 'authenticated'
    AND storage."extension"(name) IN ('jpg', 'jpeg', 'png', 'gif')
    AND (
        LOWER((storage.foldername(name))[1]) IN ('public', 'ultrasound', 'sonar')
        OR storage.foldername(name) IS NULL
    )
);

-- السماح للمستخدمين المسجلين بتحديث صور الموجات فوق الصوتية
CREATE POLICY "Allow authenticated users to update ultrasound images" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'ultrasound-images' 
    AND auth.role() = 'authenticated'
);

-- السماح للمستخدمين المسجلين بحذف صور الموجات فوق الصوتية
CREATE POLICY "Allow authenticated users to delete ultrasound images" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'ultrasound-images' 
    AND auth.role() = 'authenticated'
);

-- 5. سياسات مستندات التمريض
-- ========================================

-- السماح بالقراءة العامة لمستندات التمريض
CREATE POLICY "Allow public read access to nursing documents" 
ON storage.objects FOR SELECT 
USING (bucket_id = 'nursing-documents');

-- السماح للمستخدمين المسجلين برفع مستندات التمريض
CREATE POLICY "Allow authenticated users to upload nursing documents" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'nursing-documents' 
    AND auth.role() = 'authenticated'
    AND (
        storage."extension"(name) IN ('pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png', 'txt', 'xlsx')
    )
    AND (
        LOWER((storage.foldername(name))[1]) IN ('public', 'nursing', 'documents')
        OR storage.foldername(name) IS NULL
    )
);

-- السماح للمستخدمين المسجلين بتحديث مستندات التمريض
CREATE POLICY "Allow authenticated users to update nursing documents" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'nursing-documents' 
    AND auth.role() = 'authenticated'
);

-- السماح للمستخدمين المسجلين بحذف مستندات التمريض
CREATE POLICY "Allow authenticated users to delete nursing documents" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'nursing-documents' 
    AND auth.role() = 'authenticated'
);

-- 6. سياسات صور المرضى (خاصة)
-- ========================================

-- السماح للمستخدمين المسجلين فقط بقراءة صور المرضى
CREATE POLICY "Allow authenticated users to read patient photos" 
ON storage.objects FOR SELECT 
USING (
    bucket_id = 'patient-photos' 
    AND auth.role() = 'authenticated'
);

-- السماح للمستخدمين المسجلين برفع صور المرضى
CREATE POLICY "Allow authenticated users to upload patient photos" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'patient-photos' 
    AND auth.role() = 'authenticated'
    AND storage."extension"(name) IN ('jpg', 'jpeg', 'png')
);

-- السماح للمستخدمين المسجلين بتحديث صور المرضى
CREATE POLICY "Allow authenticated users to update patient photos" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'patient-photos' 
    AND auth.role() = 'authenticated'
);

-- السماح للمستخدمين المسجلين بحذف صور المرضى
CREATE POLICY "Allow authenticated users to delete patient photos" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'patient-photos' 
    AND auth.role() = 'authenticated'
);

-- 7. سياسات التقارير الطبية (خاصة)
-- ========================================

-- السماح للمستخدمين المسجلين فقط بقراءة التقارير الطبية
CREATE POLICY "Allow authenticated users to read medical reports" 
ON storage.objects FOR SELECT 
USING (
    bucket_id = 'medical-reports' 
    AND auth.role() = 'authenticated'
);

-- السماح للمستخدمين المسجلين برفع التقارير الطبية
CREATE POLICY "Allow authenticated users to upload medical reports" 
ON storage.objects FOR INSERT 
WITH CHECK (
    bucket_id = 'medical-reports' 
    AND auth.role() = 'authenticated'
    AND (
        storage."extension"(name) IN ('pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png')
    )
);

-- السماح للمستخدمين المسجلين بتحديث التقارير الطبية
CREATE POLICY "Allow authenticated users to update medical reports" 
ON storage.objects FOR UPDATE 
USING (
    bucket_id = 'medical-reports' 
    AND auth.role() = 'authenticated'
);

-- السماح للمستخدمين المسجلين بحذف التقارير الطبية
CREATE POLICY "Allow authenticated users to delete medical reports" 
ON storage.objects FOR DELETE 
USING (
    bucket_id = 'medical-reports' 
    AND auth.role() = 'authenticated'
);

-- 8. سياسات إضافية للأمان
-- ========================================

-- منع رفع الملفات الخطيرة
CREATE POLICY "Prevent dangerous file uploads" 
ON storage.objects FOR INSERT 
WITH CHECK (
    NOT (
        storage."extension"(name) IN ('exe', 'bat', 'cmd', 'scr', 'pif', 'com', 'vbs', 'js', 'jar')
        OR storage."extension"(name) LIKE '%.%'
    )
);

-- تحديد حجم الملفات المسموح بها (سيتم تطبيقها من جانب التطبيق)
-- الحد الأقصى: 10MB للملفات العادية، 50MB للصور الطبية

-- رسالة نجاح
SELECT 'تم إنشاء سياسات التخزين بنجاح! ✅' as message;
