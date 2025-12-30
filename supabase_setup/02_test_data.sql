-- ============================================
-- SANAD | سند - Test Data
-- ============================================
-- Note: Replace 'YOUR_USER_ID' with actual user ID after authentication

-- ============================================
-- 1. Business Settings Test Data
-- ============================================
INSERT INTO business_settings (user_id, business_name, phone, default_currency)
VALUES 
    ('YOUR_USER_ID', 'محل الأمانة التجاري', '777123456', 'YER');

-- ============================================
-- 2. Customers Test Data
-- ============================================
INSERT INTO customers (id, user_id, name, phone, address)
VALUES 
    ('11111111-1111-1111-1111-111111111111', 'YOUR_USER_ID', 'أحمد محمد علي', '777111222', 'صنعاء - شارع الزبيري'),
    ('22222222-2222-2222-2222-222222222222', 'YOUR_USER_ID', 'محمد أحمد حسن', '777333444', 'صنعاء - شارع حدة'),
    ('33333333-3333-3333-3333-333333333333', 'YOUR_USER_ID', 'علي حسين محمد', '777555666', 'صنعاء - شارع الستين'),
    ('44444444-4444-4444-4444-444444444444', 'YOUR_USER_ID', 'خالد عبدالله صالح', '777777888', 'صنعاء - شارع الجزائر'),
    ('55555555-5555-5555-5555-555555555555', 'YOUR_USER_ID', 'عبدالرحمن يحيى', '777999000', 'صنعاء - شارع الثورة');

-- ============================================
-- 3. Customer Accounts Test Data (Multi-Currency)
-- ============================================
-- أحمد محمد علي - حسابات متعددة
INSERT INTO customer_accounts (id, user_id, customer_id, account_name, currency, provider, balance)
VALUES 
    ('a1111111-1111-1111-1111-111111111111', 'YOUR_USER_ID', '11111111-1111-1111-1111-111111111111', 'حساب ريال يمني', 'YER', NULL, 50000.00),
    ('a1111111-1111-1111-1111-111111111112', 'YOUR_USER_ID', '11111111-1111-1111-1111-111111111111', 'حساب دولار - الكريمي', 'USD', 'الكريمي', 200.00);

-- محمد أحمد حسن
INSERT INTO customer_accounts (id, user_id, customer_id, account_name, currency, provider, balance)
VALUES 
    ('a2222222-2222-2222-2222-222222222221', 'YOUR_USER_ID', '22222222-2222-2222-2222-222222222222', 'حساب ريال يمني', 'YER', NULL, 75000.00),
    ('a2222222-2222-2222-2222-222222222222', 'YOUR_USER_ID', '22222222-2222-2222-2222-222222222222', 'حساب ريال سعودي', 'SAR', NULL, 500.00);

-- علي حسين محمد
INSERT INTO customer_accounts (id, user_id, customer_id, account_name, currency, provider, balance)
VALUES 
    ('a3333333-3333-3333-3333-333333333331', 'YOUR_USER_ID', '33333333-3333-3333-3333-333333333333', 'حساب ريال يمني', 'YER', NULL, 120000.00);

-- خالد عبدالله صالح
INSERT INTO customer_accounts (id, user_id, customer_id, account_name, currency, provider, balance)
VALUES 
    ('a4444444-4444-4444-4444-444444444441', 'YOUR_USER_ID', '44444444-4444-4444-4444-444444444444', 'حساب ريال يمني', 'YER', NULL, 30000.00),
    ('a4444444-4444-4444-4444-444444444442', 'YOUR_USER_ID', '44444444-4444-4444-4444-444444444444', 'حساب دولار - التضامن', 'USD', 'التضامن', 150.00);

-- عبدالرحمن يحيى
INSERT INTO customer_accounts (id, user_id, customer_id, account_name, currency, provider, balance)
VALUES 
    ('a5555555-5555-5555-5555-555555555551', 'YOUR_USER_ID', '55555555-5555-5555-5555-555555555555', 'حساب ريال يمني', 'YER', NULL, 0.00);

-- ============================================
-- 4. Transactions Test Data
-- ============================================
-- سندات قبض
INSERT INTO transactions (id, user_id, serial_number, transaction_type, customer_id, account_id, amount, currency, old_balance, new_balance, reference, transaction_date)
VALUES 
    ('t1111111-1111-1111-1111-111111111111', 'YOUR_USER_ID', 'RCP-2024-0001', 'RECEIPT', '11111111-1111-1111-1111-111111111111', 'a1111111-1111-1111-1111-111111111111', 10000.00, 'YER', 60000.00, 50000.00, 'دفعة من قيمة البضاعة', NOW() - INTERVAL '5 days'),
    ('t2222222-2222-2222-2222-222222222222', 'YOUR_USER_ID', 'RCP-2024-0002', 'RECEIPT', '22222222-2222-2222-2222-222222222222', 'a2222222-2222-2222-2222-222222222221', 25000.00, 'YER', 100000.00, 75000.00, 'تسديد جزء من المديونية', NOW() - INTERVAL '3 days'),
    ('t3333333-3333-3333-3333-333333333333', 'YOUR_USER_ID', 'RCP-2024-0003', 'RECEIPT', '11111111-1111-1111-1111-111111111111', 'a1111111-1111-1111-1111-111111111112', 50.00, 'USD', 250.00, 200.00, 'دفعة دولار', NOW() - INTERVAL '2 days');

-- سندات صرف
INSERT INTO transactions (id, user_id, serial_number, transaction_type, customer_id, account_id, amount, currency, old_balance, new_balance, reference, transaction_date)
VALUES 
    ('t4444444-4444-4444-4444-444444444444', 'YOUR_USER_ID', 'PYM-2024-0001', 'PAYMENT', '33333333-3333-3333-3333-333333333333', 'a3333333-3333-3333-3333-333333333331', 20000.00, 'YER', 100000.00, 120000.00, 'بضاعة جديدة', NOW() - INTERVAL '4 days'),
    ('t5555555-5555-5555-5555-555555555555', 'YOUR_USER_ID', 'PYM-2024-0002', 'PAYMENT', '44444444-4444-4444-4444-444444444444', 'a4444444-4444-4444-4444-444444444441', 10000.00, 'YER', 20000.00, 30000.00, 'قرض شخصي', NOW() - INTERVAL '1 day');

-- ============================================
-- 5. Message Logs Test Data
-- ============================================
INSERT INTO message_logs (user_id, transaction_id, customer_id, channel, content, status, sent_at, delivered_at)
VALUES 
    ('YOUR_USER_ID', 't1111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111111', 'WHATSAPP', 
     'سند قبض رقم: RCP-2024-0001
العميل: أحمد محمد علي
الحساب: حساب ريال يمني - YER
المبلغ: 10,000.00 YER
البيان: دفعة من قيمة البضاعة

حالة الحساب الحالي (YER):
الرصيد السابق: 60,000.00
المبلغ المخصوم: 10,000.00
الرصيد المتبقي بذمتكم: 50,000.00 YER

محل الأمانة التجاري', 
     'DELIVERED', NOW() - INTERVAL '5 days', NOW() - INTERVAL '5 days'),
    
    ('YOUR_USER_ID', 't2222222-2222-2222-2222-222222222222', '22222222-2222-2222-2222-222222222222', 'SMS', 
     'سند قبض: RCP-2024-0002 | المبلغ: 25,000 YER | الرصيد المتبقي: 75,000 YER | محل الأمانة', 
     'DELIVERED', NOW() - INTERVAL '3 days', NOW() - INTERVAL '3 days');

-- ============================================
-- 6. Subscription Status Test Data
-- ============================================
INSERT INTO subscription_status (user_id, plan_name, messages_limit, used_messages, expires_at)
VALUES 
    ('YOUR_USER_ID', 'TRIAL', 100, 2, NOW() + INTERVAL '30 days');

-- ============================================
-- 7. Audit Logs Test Data
-- ============================================
INSERT INTO audit_logs (user_id, table_name, record_id, operation, new_value)
VALUES 
    ('YOUR_USER_ID', 'transactions', 't1111111-1111-1111-1111-111111111111', 'INSERT', 
     '{"serial_number": "RCP-2024-0001", "amount": 10000.00, "customer": "أحمد محمد علي"}'::jsonb),
    ('YOUR_USER_ID', 'customers', '11111111-1111-1111-1111-111111111111', 'INSERT', 
     '{"name": "أحمد محمد علي", "phone": "777111222"}'::jsonb);

-- ============================================
-- Summary Query to Verify Data
-- ============================================
-- Run this to check if data was inserted correctly:
/*
SELECT 
    'Customers' as table_name, COUNT(*) as count FROM customers WHERE user_id = 'YOUR_USER_ID'
UNION ALL
SELECT 'Customer Accounts', COUNT(*) FROM customer_accounts WHERE user_id = 'YOUR_USER_ID'
UNION ALL
SELECT 'Transactions', COUNT(*) FROM transactions WHERE user_id = 'YOUR_USER_ID'
UNION ALL
SELECT 'Message Logs', COUNT(*) FROM message_logs WHERE user_id = 'YOUR_USER_ID'
UNION ALL
SELECT 'Subscription', COUNT(*) FROM subscription_status WHERE user_id = 'YOUR_USER_ID';
*/
