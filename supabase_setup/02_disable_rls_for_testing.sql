-- ============================================
-- تعطيل RLS مؤقتاً للتطوير والاختبار
-- DISABLE RLS FOR TESTING (TEMPORARY)
-- ============================================
-- 
-- ⚠️ تحذير: هذا للتطوير فقط!
-- WARNING: This is for development only!
-- 
-- في الإنتاج، يجب تفعيل RLS واستخدام Authentication
-- In production, RLS must be enabled with Authentication
-- ============================================

-- تعطيل RLS على جميع الجداول
-- Disable RLS on all tables
ALTER TABLE business_settings DISABLE ROW LEVEL SECURITY;
ALTER TABLE customers DISABLE ROW LEVEL SECURITY;
ALTER TABLE customer_accounts DISABLE ROW LEVEL SECURITY;
ALTER TABLE transactions DISABLE ROW LEVEL SECURITY;
ALTER TABLE message_logs DISABLE ROW LEVEL SECURITY;
ALTER TABLE subscription_status DISABLE ROW LEVEL SECURITY;
ALTER TABLE audit_logs DISABLE ROW LEVEL SECURITY;

-- حذف جميع السياسات الموجودة
-- Drop all existing policies
DROP POLICY IF EXISTS "Users can view their own business settings" ON business_settings;
DROP POLICY IF EXISTS "Users can insert their own business settings" ON business_settings;
DROP POLICY IF EXISTS "Users can update their own business settings" ON business_settings;

DROP POLICY IF EXISTS "Users can view their own customers" ON customers;
DROP POLICY IF EXISTS "Users can insert their own customers" ON customers;
DROP POLICY IF EXISTS "Users can update their own customers" ON customers;

DROP POLICY IF EXISTS "Users can view their own customer accounts" ON customer_accounts;
DROP POLICY IF EXISTS "Users can insert their own customer accounts" ON customer_accounts;
DROP POLICY IF EXISTS "Users can update their own customer accounts" ON customer_accounts;

DROP POLICY IF EXISTS "Users can view their own transactions" ON transactions;
DROP POLICY IF EXISTS "Users can insert their own transactions" ON transactions;
DROP POLICY IF EXISTS "Users can update their own transactions" ON transactions;

DROP POLICY IF EXISTS "Users can view their own message logs" ON message_logs;
DROP POLICY IF EXISTS "Users can insert their own message logs" ON message_logs;

DROP POLICY IF EXISTS "Users can view their own subscription" ON subscription_status;
DROP POLICY IF EXISTS "Users can insert their own subscription" ON subscription_status;
DROP POLICY IF EXISTS "Users can update their own subscription" ON subscription_status;

DROP POLICY IF EXISTS "Users can view their own audit logs" ON audit_logs;
DROP POLICY IF EXISTS "System can insert audit logs" ON audit_logs;

-- جعل حقل user_id اختياري (nullable)
-- Make user_id nullable for testing
ALTER TABLE business_settings ALTER COLUMN user_id DROP NOT NULL;
ALTER TABLE customers ALTER COLUMN user_id DROP NOT NULL;
ALTER TABLE customer_accounts ALTER COLUMN user_id DROP NOT NULL;
ALTER TABLE transactions ALTER COLUMN user_id DROP NOT NULL;
ALTER TABLE message_logs ALTER COLUMN user_id DROP NOT NULL;
ALTER TABLE subscription_status ALTER COLUMN user_id DROP NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN user_id DROP NOT NULL;

-- رسالة تأكيد
SELECT 'RLS has been disabled for testing. Remember to re-enable it in production!' as message;
