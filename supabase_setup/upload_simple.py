#!/usr/bin/env python3
from datetime import datetime, timedelta
import hashlib

try:
    from supabase import create_client
except ImportError:
    print("❌ خطأ: pip install supabase==1.0.3")
    exit(1)

URL = "https://edctjgocqdsyxieosruu.supabase.co"
KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVkY3RqZ29jcWRzeXhpZW9zcnV1Iiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc2NjkxMzgwNiwiZXhwIjoyMDgyNDg5ODA2fQ.8DkwglSD6uQcz4lxfffUno9b4G2Uvxm2Mz5hMw_QgG0"

print("=" * 60)
print("🚀 رفع البيانات التجريبية")
print("=" * 60)

supabase = create_client(URL, KEY)
print("\n✓ الاتصال")

# حذف
print("\n🗑️  حذف القديم...")
for t in ['message_logs', 'transactions', 'customer_accounts', 'customers', 'business_settings', 'subscription_status']:
    try:
        supabase.table(t).delete().neq('id', '0').execute()
        print(f"   ✓ {t}")
    except: pass

# إعدادات
print("\n📊 إعدادات...")
supabase.table('business_settings').insert({'business_name': 'شركة التجارة', 'phone': '+967777123456', 'default_currency': 'YER'}).execute()

# اشتراك
supabase.table('subscription_status').insert({'plan_name': 'PREMIUM', 'messages_limit': 100, 'used_messages': 2}).execute()

# عملاء
print("\n👥 عملاء...")
c = supabase.table('customers').insert([
    {'name': 'أحمد محمد', 'phone': '+967771234567', 'address': 'صنعاء'},
    {'name': 'محمد أحمد', 'phone': '+967772345678', 'address': 'عدن'},
    {'name': 'علي حسن', 'phone': '+967773456789', 'address': 'تعز'},
    {'name': 'خالد عبدالله', 'phone': '+966501234567', 'address': 'الرياض'},
    {'name': 'عبدالرحمن', 'phone': '+967774567890', 'address': 'حضرموت'}
]).execute()
cids = [x['id'] for x in c.data]
print(f"   ✓ {len(cids)}")

# حسابات
print("\n💰 حسابات...")
a = supabase.table('customer_accounts').insert([
    {'customer_id': cids[0], 'account_name': 'YER', 'currency': 'YER', 'balance': 50000},
    {'customer_id': cids[0], 'account_name': 'USD', 'currency': 'USD', 'balance': 200},
    {'customer_id': cids[1], 'account_name': 'YER', 'currency': 'YER', 'balance': 75000},
    {'customer_id': cids[2], 'account_name': 'USD', 'currency': 'USD', 'balance': -150},
    {'customer_id': cids[3], 'account_name': 'SAR', 'currency': 'SAR', 'balance': 5000},
    {'customer_id': cids[3], 'account_name': 'USD', 'currency': 'USD', 'balance': 1000},
    {'customer_id': cids[4], 'account_name': 'YER', 'currency': 'YER', 'balance': 120000},
    {'customer_id': cids[4], 'account_name': 'SAR', 'currency': 'SAR', 'balance': 2500}
]).execute()
aids = [x['id'] for x in a.data]
print(f"   ✓ {len(aids)}")

# معاملات
print("\n📝 معاملات...")
now = datetime.now()
t = supabase.table('transactions').insert([
    {'serial_number': 'RCP-001', 'transaction_type': 'RECEIPT', 'customer_id': cids[0], 'account_id': aids[0], 'amount': 10000, 'currency': 'YER', 'old_balance': 40000, 'new_balance': 50000, 'transaction_date': (now - timedelta(days=5)).isoformat(), 'hash': hashlib.sha256(b'1').hexdigest()},
    {'serial_number': 'RCP-002', 'transaction_type': 'RECEIPT', 'customer_id': cids[1], 'account_id': aids[2], 'amount': 25000, 'currency': 'YER', 'old_balance': 50000, 'new_balance': 75000, 'transaction_date': (now - timedelta(days=3)).isoformat(), 'hash': hashlib.sha256(b'2').hexdigest()},
    {'serial_number': 'PYM-001', 'transaction_type': 'PAYMENT', 'customer_id': cids[2], 'account_id': aids[3], 'amount': 100, 'currency': 'USD', 'old_balance': -50, 'new_balance': -150, 'transaction_date': (now - timedelta(days=2)).isoformat(), 'hash': hashlib.sha256(b'3').hexdigest()},
    {'serial_number': 'RCP-003', 'transaction_type': 'RECEIPT', 'customer_id': cids[3], 'account_id': aids[4], 'amount': 2000, 'currency': 'SAR', 'old_balance': 3000, 'new_balance': 5000, 'transaction_date': (now - timedelta(days=1)).isoformat(), 'hash': hashlib.sha256(b'4').hexdigest()},
    {'serial_number': 'RCP-004', 'transaction_type': 'RECEIPT', 'customer_id': cids[4], 'account_id': aids[6], 'amount': 50000, 'currency': 'YER', 'old_balance': 70000, 'new_balance': 120000, 'transaction_date': now.isoformat(), 'hash': hashlib.sha256(b'5').hexdigest()}
]).execute()
tids = [x['id'] for x in t.data]
print(f"   ✓ {len(tids)}")

# رسائل
print("\n💬 رسائل...")
supabase.table('message_logs').insert([
    {'customer_id': cids[0], 'transaction_id': tids[0], 'channel': 'WHATSAPP', 'content': 'سند: RCP-001 | 10,000 YER', 'status': 'DELIVERED', 'sent_at': (now - timedelta(days=5)).isoformat(), 'cost': 0},
    {'customer_id': cids[1], 'transaction_id': tids[1], 'channel': 'SMS', 'content': 'سند: RCP-002 | 25,000 YER', 'status': 'DELIVERED', 'sent_at': (now - timedelta(days=3)).isoformat(), 'cost': 0.5}
]).execute()
print("   ✓ 2")

print("\n" + "=" * 60)
print("✅ تم بنجاح!")
print("=" * 60)
print("\n📊 5 عملاء | 8 حسابات | 5 معاملات | 2 رسائل")
