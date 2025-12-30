-- ============================================
-- إضافة بيانات تجريبية للاختبار
-- INSERT TEST DATA
-- ============================================

-- حذف البيانات القديمة
DELETE FROM customer_accounts;
DELETE FROM customers;

-- إضافة عملاء تجريبيين
INSERT INTO customers (id, name, phone, address, deleted) VALUES
('11111111-1111-1111-1111-111111111111', 'أحمد محمد علي', '777123456', 'صنعاء - شارع الزبيري', false),
('22222222-2222-2222-2222-222222222222', 'محمد أحمد حسن', '777234567', 'عدن - كريتر', false),
('33333333-3333-3333-3333-333333333333', 'علي حسين محمد', '777345678', 'تعز - الجمهورية', false),
('44444444-4444-4444-4444-444444444444', 'خالد عبدالله صالح', '777456789', 'حضرموت - المكلا', false),
('55555555-5555-5555-5555-555555555555', 'سعيد محمد أحمد', '777567890', 'إب - السوق', false);

-- إضافة حسابات للعملاء
INSERT INTO customer_accounts (id, customer_id, account_name, currency, balance, provider, deleted) VALUES
-- حسابات أحمد محمد علي
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '11111111-1111-1111-1111-111111111111', 'حساب ريال يمني', 'YER', 50000.00, null, false),
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaab', '11111111-1111-1111-1111-111111111111', 'حساب دولار', 'USD', 200.00, 'الكريمي', false),

-- حسابات محمد أحمد حسن
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', '22222222-2222-2222-2222-222222222222', 'حساب ريال يمني', 'YER', 75000.00, null, false),
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbc', '22222222-2222-2222-2222-222222222222', 'حساب ريال سعودي', 'SAR', 1500.00, 'التضامن', false),

-- حسابات علي حسين محمد
('cccccccc-cccc-cccc-cccc-cccccccccccc', '33333333-3333-3333-3333-333333333333', 'حساب ريال يمني', 'YER', 30000.00, null, false),

-- حسابات خالد عبدالله صالح
('dddddddd-dddd-dddd-dddd-dddddddddddd', '44444444-4444-4444-4444-444444444444', 'حساب ريال يمني', 'YER', 100000.00, null, false),
('dddddddd-dddd-dddd-dddd-ddddddddddde', '44444444-4444-4444-4444-444444444444', 'حساب دولار', 'USD', 500.00, 'الكريمي', false),

-- حسابات سعيد محمد أحمد
('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', '55555555-5555-5555-5555-555555555555', 'حساب ريال يمني', 'YER', 25000.00, null, false);

-- عرض النتائج
SELECT 'تم إضافة البيانات التجريبية بنجاح!' as message;
SELECT COUNT(*) as total_customers FROM customers WHERE deleted = false;
SELECT COUNT(*) as total_accounts FROM customer_accounts WHERE deleted = false;

-- عرض العملاء
SELECT 
    c.name as customer_name,
    c.phone,
    COUNT(ca.id) as accounts_count,
    SUM(ca.balance) as total_balance
FROM customers c
LEFT JOIN customer_accounts ca ON c.id = ca.customer_id AND ca.deleted = false
WHERE c.deleted = false
GROUP BY c.id, c.name, c.phone
ORDER BY c.name;
