#!/usr/bin/env python3
"""
سكريبت بسيط لإنشاء بيانات تجريبية ورفعها إلى Supabase
باستخدام requests مباشرة بدون SDK
"""

import json
from datetime import datetime, timedelta
import hashlib
import hmac

try:
    import requests
except ImportError:
    print("❌ خطأ: مكتبة requests غير مثبتة")
    print("قم بتشغيل: pip install requests")
    exit(1)

# بيانات الاتصال بـ Supabase
SUPABASE_URL = "https://edctjgocqdsyxieosruu.supabase.co"
SUPABASE_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVkY3RqZ29jcWRzeXhpZW9zcnV1Iiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc2NjkxMzgwNiwiZXhwIjoyMDgyNDg5ODA2fQ.8DkwglSD6uQcz4lxfffUno9b4G2Uvxm2Mz5hMw_QgG0"

# معرف المستخدم التجريبي
TEST_USER_ID = "00000000-0000-0000-0000-000000000001"

# Headers للطلبات
HEADERS = {
    "apikey": SUPABASE_KEY,
    "Authorization": f"Bearer {SUPABASE_KEY}",
    "Content-Type": "application/json",
    "Prefer": "return=representation"
}

def generate_hash(data: str) -> str:
    """توليد SHA256 hash"""
    return hashlib.sha256(data.encode()).hexdigest()

def generate_hmac(data: str, secret: str = "test_secret_key") -> str:
    """توليد HMAC signature"""
    return hmac.new(secret.encode(), data.encode(), hashlib.sha256).hexdigest()

def delete_table_data(table_name: str):
    """حذف بيانات جدول"""
    try:
        url = f"{SUPABASE_URL}/rest/v1/{table_name}?id=neq.00000000-0000-0000-0000-000000000000"
        response = requests.delete(url, headers=HEADERS)
        if response.status_code in [200, 204]:
            print(f"   ✓ تم حذف بيانات جدول {table_name}")
        else:
            print(f"   ⚠️  تحذير: {table_name} - {response.status_code}")
    except Exception as e:
        print(f"   ⚠️  خطأ في حذف {table_name}: {str(e)}")

def insert_data(table_name: str, data):
    """إدراج بيانات في جدول"""
    try:
        url = f"{SUPABASE_URL}/rest/v1/{table_name}"
        response = requests.post(url, headers=HEADERS, json=data)
        if response.status_code in [200, 201]:
            return response.json()
        else:
            print(f"   ❌ خطأ في إدراج {table_name}: {response.status_code}")
            print(f"   Response: {response.text}")
            return None
    except Exception as e:
        print(f"   ❌ خطأ: {str(e)}")
        return None

def clear_existing_data():
    """حذف البيانات الموجودة"""
    print("🗑️  حذف البيانات القديمة...")
    
    tables = [
        'message_logs',
        'transactions', 
        'customer_accounts',
        'customers',
        'business_settings',
        'app_settings',
        'subscription_status'
    ]
    
    for table in tables:
        delete_table_data(table)

def insert_business_settings():
    """إدراج إعدادات العمل"""
    print("\n📊 إدراج إعدادات العمل...")
    
    data = {
        'id': '1',
        'business_name': 'شركة التجارة المتقدمة',
        'business_name_en': 'Advanced Trading Company',
        'phone': '+967777123456',
        'whatsapp_number': '+967777123456',
        'default_currency': 'YER',
        'logo_path': None,
        'created_at': datetime.now().isoformat(),
        'updated_at': datetime.now().isoformat(),
        'user_id': TEST_USER_ID
    }
    
    result = insert_data('business_settings', data)
    if result:
        print(f"   ✓ تم إدراج إعدادات العمل")
    return result

def insert_app_settings():
    """إدراج إعدادات التطبيق"""
    print("\n⚙️  إدراج إعدادات التطبيق...")
    
    data = {
        'id': '1',
        'theme_mode': 'SYSTEM',
        'language': 'ar',
        'auto_backup': True,
        'backup_frequency': 'DAILY',
        'notification_enabled': True,
        'created_at': datetime.now().isoformat(),
        'updated_at': datetime.now().isoformat(),
        'user_id': TEST_USER_ID
    }
    
    result = insert_data('app_settings', data)
    if result:
        print(f"   ✓ تم إدراج إعدادات التطبيق")
    return result

def insert_subscription_status():
    """إدراج حالة الاشتراك"""
    print("\n💳 إدراج حالة الاشتراك...")
    
    data = {
        'id': '1',
        'plan_type': 'PREMIUM',
        'start_date': datetime.now().isoformat(),
        'end_date': (datetime.now() + timedelta(days=365)).isoformat(),
        'is_active': True,
        'message_quota': 100,
        'messages_used': 2,
        'created_at': datetime.now().isoformat(),
        'updated_at': datetime.now().isoformat(),
        'user_id': TEST_USER_ID
    }
    
    result = insert_data('subscription_status', data)
    if result:
        print(f"   ✓ تم إدراج حالة الاشتراك (Premium - 100 رسالة)")
    return result

def insert_customers():
    """إدراج العملاء"""
    print("\n👥 إدراج العملاء...")
    
    customers = [
        {
            'id': '1',
            'name': 'أحمد محمد علي',
            'phone': '+967771234567',
            'whatsapp_number': '+967771234567',
            'email': 'ahmed@example.com',
            'address': 'صنعاء - شارع الزبيري',
            'notes': 'عميل مميز - دفعات منتظمة',
            'is_active': True,
            'created_at': datetime.now().isoformat(),
            'updated_at': datetime.now().isoformat(),
            'user_id': TEST_USER_ID
        },
        {
            'id': '2',
            'name': 'محمد أحمد حسن',
            'phone': '+967772345678',
            'whatsapp_number': '+967772345678',
            'email': None,
            'address': 'عدن - المعلا',
            'notes': None,
            'is_active': True,
            'created_at': datetime.now().isoformat(),
            'updated_at': datetime.now().isoformat(),
            'user_id': TEST_USER_ID
        },
        {
            'id': '3',
            'name': 'علي حسن محمد',
            'phone': '+967773456789',
            'whatsapp_number': None,
            'email': 'ali@example.com',
            'address': 'تعز - شارع جمال',
            'notes': 'يفضل التواصل عبر SMS',
            'is_active': True,
            'created_at': datetime.now().isoformat(),
            'updated_at': datetime.now().isoformat(),
            'user_id': TEST_USER_ID
        },
        {
            'id': '4',
            'name': 'خالد عبدالله صالح',
            'phone': '+966501234567',
            'whatsapp_number': '+966501234567',
            'email': 'khaled@example.com',
            'address': 'الرياض - السعودية',
            'notes': 'عميل خارجي - تعامل بالريال السعودي',
            'is_active': True,
            'created_at': datetime.now().isoformat(),
            'updated_at': datetime.now().isoformat(),
            'user_id': TEST_USER_ID
        },
        {
            'id': '5',
            'name': 'عبدالرحمن محمد أحمد',
            'phone': '+967774567890',
            'whatsapp_number': '+967774567890',
            'email': None,
            'address': 'حضرموت - المكلا',
            'notes': None,
            'is_active': True,
            'created_at': datetime.now().isoformat(),
            'updated_at': datetime.now().isoformat(),
            'user_id': TEST_USER_ID
        }
    ]
    
    result = insert_data('customers', customers)
    if result:
        print(f"   ✓ تم إدراج {len(customers)} عملاء")
    return result

def insert_customer_accounts():
    """إدراج حسابات العملاء"""
    print("\n💰 إدراج حسابات العملاء...")
    
    accounts = [
        # حسابات العميل الأول (أحمد)
        {'id': '1', 'customer_id': '1', 'currency': 'YER', 'balance': 50000.00, 'created_at': datetime.now().isoformat(), 'updated_at': datetime.now().isoformat(), 'user_id': TEST_USER_ID},
        {'id': '2', 'customer_id': '1', 'currency': 'USD', 'balance': 200.00, 'created_at': datetime.now().isoformat(), 'updated_at': datetime.now().isoformat(), 'user_id': TEST_USER_ID},
        # حسابات العميل الثاني (محمد)
        {'id': '3', 'customer_id': '2', 'currency': 'YER', 'balance': 75000.00, 'created_at': datetime.now().isoformat(), 'updated_at': datetime.now().isoformat(), 'user_id': TEST_USER_ID},
        # حسابات العميل الثالث (علي)
        {'id': '4', 'customer_id': '3', 'currency': 'USD', 'balance': -150.00, 'created_at': datetime.now().isoformat(), 'updated_at': datetime.now().isoformat(), 'user_id': TEST_USER_ID},
        # حسابات العميل الرابع (خالد)
        {'id': '5', 'customer_id': '4', 'currency': 'SAR', 'balance': 5000.00, 'created_at': datetime.now().isoformat(), 'updated_at': datetime.now().isoformat(), 'user_id': TEST_USER_ID},
        {'id': '6', 'customer_id': '4', 'currency': 'USD', 'balance': 1000.00, 'created_at': datetime.now().isoformat(), 'updated_at': datetime.now().isoformat(), 'user_id': TEST_USER_ID},
        # حسابات العميل الخامس (عبدالرحمن)
        {'id': '7', 'customer_id': '5', 'currency': 'YER', 'balance': 120000.00, 'created_at': datetime.now().isoformat(), 'updated_at': datetime.now().isoformat(), 'user_id': TEST_USER_ID},
        {'id': '8', 'customer_id': '5', 'currency': 'SAR', 'balance': 2500.00, 'created_at': datetime.now().isoformat(), 'updated_at': datetime.now().isoformat(), 'user_id': TEST_USER_ID}
    ]
    
    result = insert_data('customer_accounts', accounts)
    if result:
        print(f"   ✓ تم إدراج {len(accounts)} حساب")
    return result

def insert_transactions():
    """إدراج المعاملات"""
    print("\n📝 إدراج المعاملات...")
    
    now = datetime.now()
    transactions = []
    
    # معاملة 1
    trans_data = "RCP-2024-0001|1|10000.00|YER"
    transactions.append({
        'id': '1',
        'serial_number': 'RCP-2024-0001',
        'transaction_type': 'RECEIPT',
        'customer_id': '1',
        'account_id': '1',
        'amount': 10000.00,
        'currency': 'YER',
        'exchange_rate': 1.0,
        'amount_in_base_currency': 10000.00,
        'description': 'دفعة على الحساب',
        'payment_method': 'CASH',
        'reference_number': None,
        'transaction_date': (now - timedelta(days=5)).isoformat(),
        'notes': None,
        'hash': generate_hash(trans_data),
        'hmac_signature': generate_hmac(trans_data),
        'is_synced': True,
        'created_at': (now - timedelta(days=5)).isoformat(),
        'updated_at': (now - timedelta(days=5)).isoformat(),
        'user_id': TEST_USER_ID
    })
    
    # معاملة 2
    trans_data = "RCP-2024-0002|2|25000.00|YER"
    transactions.append({
        'id': '2',
        'serial_number': 'RCP-2024-0002',
        'transaction_type': 'RECEIPT',
        'customer_id': '2',
        'account_id': '3',
        'amount': 25000.00,
        'currency': 'YER',
        'exchange_rate': 1.0,
        'amount_in_base_currency': 25000.00,
        'description': 'سداد فاتورة رقم 1234',
        'payment_method': 'BANK_TRANSFER',
        'reference_number': 'TRF-2024-001',
        'transaction_date': (now - timedelta(days=3)).isoformat(),
        'notes': 'تم التحويل عبر بنك اليمن الدولي',
        'hash': generate_hash(trans_data),
        'hmac_signature': generate_hmac(trans_data),
        'is_synced': True,
        'created_at': (now - timedelta(days=3)).isoformat(),
        'updated_at': (now - timedelta(days=3)).isoformat(),
        'user_id': TEST_USER_ID
    })
    
    # معاملة 3
    trans_data = "PYM-2024-0001|3|100.00|USD"
    transactions.append({
        'id': '3',
        'serial_number': 'PYM-2024-0001',
        'transaction_type': 'PAYMENT',
        'customer_id': '3',
        'account_id': '4',
        'amount': 100.00,
        'currency': 'USD',
        'exchange_rate': 1.0,
        'amount_in_base_currency': 100.00,
        'description': 'دفعة مقدمة لطلبية جديدة',
        'payment_method': 'CASH',
        'reference_number': None,
        'transaction_date': (now - timedelta(days=2)).isoformat(),
        'notes': None,
        'hash': generate_hash(trans_data),
        'hmac_signature': generate_hmac(trans_data),
        'is_synced': True,
        'created_at': (now - timedelta(days=2)).isoformat(),
        'updated_at': (now - timedelta(days=2)).isoformat(),
        'user_id': TEST_USER_ID
    })
    
    # معاملة 4
    trans_data = "RCP-2024-0003|4|2000.00|SAR"
    transactions.append({
        'id': '4',
        'serial_number': 'RCP-2024-0003',
        'transaction_type': 'RECEIPT',
        'customer_id': '4',
        'account_id': '5',
        'amount': 2000.00,
        'currency': 'SAR',
        'exchange_rate': 1.0,
        'amount_in_base_currency': 2000.00,
        'description': 'دفعة شهرية',
        'payment_method': 'BANK_TRANSFER',
        'reference_number': 'SAR-TRF-001',
        'transaction_date': (now - timedelta(days=1)).isoformat(),
        'notes': 'تحويل من السعودية',
        'hash': generate_hash(trans_data),
        'hmac_signature': generate_hmac(trans_data),
        'is_synced': True,
        'created_at': (now - timedelta(days=1)).isoformat(),
        'updated_at': (now - timedelta(days=1)).isoformat(),
        'user_id': TEST_USER_ID
    })
    
    # معاملة 5
    trans_data = "RCP-2024-0004|5|50000.00|YER"
    transactions.append({
        'id': '5',
        'serial_number': 'RCP-2024-0004',
        'transaction_type': 'RECEIPT',
        'customer_id': '5',
        'account_id': '7',
        'amount': 50000.00,
        'currency': 'YER',
        'exchange_rate': 1.0,
        'amount_in_base_currency': 50000.00,
        'description': 'قبض نقدي',
        'payment_method': 'CASH',
        'reference_number': None,
        'transaction_date': now.isoformat(),
        'notes': None,
        'hash': generate_hash(trans_data),
        'hmac_signature': generate_hmac(trans_data),
        'is_synced': True,
        'created_at': now.isoformat(),
        'updated_at': now.isoformat(),
        'user_id': TEST_USER_ID
    })
    
    result = insert_data('transactions', transactions)
    if result:
        print(f"   ✓ تم إدراج {len(transactions)} معاملات")
    return result

def insert_message_logs():
    """إدراج سجل الرسائل"""
    print("\n💬 إدراج سجل الرسائل...")
    
    now = datetime.now()
    messages = [
        {
            'id': '1',
            'customer_id': '1',
            'transaction_id': '1',
            'channel': 'WHATSAPP',
            'recipient': '+967771234567',
            'content': 'سند قبض رقم: RCP-2024-0001\nالعميل: أحمد محمد علي\nالمبلغ: 10,000.00 YER\nالرصيد المتبقي: 50,000.00 YER',
            'status': 'DELIVERED',
            'sent_at': (now - timedelta(days=5)).isoformat(),
            'delivered_at': (now - timedelta(days=5)).isoformat(),
            'cost': 0.0,
            'error_message': None,
            'created_at': (now - timedelta(days=5)).isoformat(),
            'updated_at': (now - timedelta(days=5)).isoformat(),
            'user_id': TEST_USER_ID
        },
        {
            'id': '2',
            'customer_id': '2',
            'transaction_id': '2',
            'channel': 'SMS',
            'recipient': '+967772345678',
            'content': 'سند قبض: RCP-2024-0002 | المبلغ: 25,000 YER | الرصيد: 75,000 YER',
            'status': 'DELIVERED',
            'sent_at': (now - timedelta(days=3)).isoformat(),
            'delivered_at': (now - timedelta(days=3)).isoformat(),
            'cost': 0.5,
            'error_message': None,
            'created_at': (now - timedelta(days=3)).isoformat(),
            'updated_at': (now - timedelta(days=3)).isoformat(),
            'user_id': TEST_USER_ID
        }
    ]
    
    result = insert_data('message_logs', messages)
    if result:
        print(f"   ✓ تم إدراج {len(messages)} رسائل")
    return result

def main():
    """الدالة الرئيسية"""
    print("=" * 60)
    print("🚀 بدء إنشاء البيانات التجريبية ورفعها إلى Supabase")
    print("=" * 60)
    
    try:
        # اختبار الاتصال
        print("\n🔌 اختبار الاتصال بـ Supabase...")
        test_url = f"{SUPABASE_URL}/rest/v1/"
        response = requests.get(test_url, headers=HEADERS)
        if response.status_code == 200:
            print("   ✓ تم الاتصال بنجاح")
        else:
            print(f"   ⚠️  تحذير: استجابة غير متوقعة ({response.status_code})")
        
        # حذف البيانات القديمة
        clear_existing_data()
        
        # إدراج البيانات الجديدة
        insert_business_settings()
        insert_app_settings()
        insert_subscription_status()
        insert_customers()
        insert_customer_accounts()
        insert_transactions()
        insert_message_logs()
        
        print("\n" + "=" * 60)
        print("✅ تم إنشاء ورفع جميع البيانات التجريبية بنجاح!")
        print("=" * 60)
        print("\n📊 ملخص البيانات:")
        print("   • 5 عملاء")
        print("   • 8 حسابات")
        print("   • 5 معاملات")
        print("   • 2 رسائل")
        print("   • 1 إعدادات عمل")
        print("   • 1 إعدادات تطبيق")
        print("   • 1 حالة اشتراك")
        
    except Exception as e:
        print(f"\n❌ خطأ: {str(e)}")
        import traceback
        traceback.print_exc()
        return 1
    
    return 0

if __name__ == "__main__":
    exit(main())
