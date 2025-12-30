#!/usr/bin/env python3
"""
سكريبت لإنشاء بيانات تجريبية ورفعها إلى Supabase
Generate test data and upload to Supabase
"""

import os
from datetime import datetime, timedelta
import hashlib
import hmac
import random

try:
    from supabase import create_client, Client
except ImportError:
    print("❌ خطأ: مكتبة supabase غير مثبتة")
    print("قم بتشغيل: pip install supabase==1.0.3")
    exit(1)

# بيانات الاتصال بـ Supabase
SUPABASE_URL = "https://edctjgocqdsyxieosruu.supabase.co"
SUPABASE_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVkY3RqZ29jcWRzeXhpZW9zcnV1Iiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc2NjkxMzgwNiwiZXhwIjoyMDgyNDg5ODA2fQ.8DkwglSD6uQcz4lxfffUno9b4G2Uvxm2Mz5hMw_QgG0"

# معرف المستخدم التجريبي (يجب أن يكون موجود في جدول auth.users)
TEST_USER_ID = "00000000-0000-0000-0000-000000000001"

def create_supabase_client() -> Client:
    """إنشاء اتصال مع Supabase"""
    try:
        client = create_client(SUPABASE_URL, SUPABASE_KEY)
        return client
    except Exception as e:
        print(f"❌ خطأ في الاتصال: {str(e)}")
        raise

def generate_hash(data: str) -> str:
    """توليد SHA256 hash"""
    return hashlib.sha256(data.encode()).hexdigest()

def generate_hmac(data: str, secret: str = "test_secret_key") -> str:
    """توليد HMAC signature"""
    return hmac.new(secret.encode(), data.encode(), hashlib.sha256).hexdigest()

def check_tables_exist(supabase: Client):
    """التحقق من وجود الجداول"""
    print("� التحفقق من وجود الجداول...")
    
    required_tables = [
        'business_settings',
        'customers',
        'customer_accounts',
        'transactions',
        'message_logs',
        
        'subscription_status'
    ]
    
    missing_tables = []
    
    for table in required_tables:
        try:
            # محاولة قراءة صف واحد للتحقق من وجود الجدول
            supabase.table(table).select("*").limit(1).execute()
            print(f"   ✓ الجدول {table} موجود")
        except Exception as e:
            error_msg = str(e)
            if 'PGRST205' in error_msg or 'not find' in error_msg.lower():
                missing_tables.append(table)
                print(f"   ❌ الجدول {table} غير موجود")
            else:
                print(f"   ⚠️  خطأ في التحقق من {table}: {error_msg}")
    
    if missing_tables:
        print("\n" + "=" * 60)
        print("❌ خطأ: بعض الجداول المطلوبة غير موجودة!")
        print("=" * 60)
        print("\nالجداول المفقودة:")
        for table in missing_tables:
            print(f"   • {table}")
        print("\n📋 يجب تشغيل ملف Schema أولاً:")
        print("   1. افتح لوحة تحكم Supabase:")
        print("      https://edctjgocqdsyxieosruu.supabase.co")
        print("   2. اذهب إلى SQL Editor")
        print("   3. افتح ملف: supabase_setup/01_schema.sql")
        print("   4. انسخ كل المحتوى والصقه في SQL Editor")
        print("   5. اضغط Run أو F5")
        print("   6. ثم شغل هذا السكريبت مرة أخرى")
        print("\n" + "=" * 60)
        return False
    
    print("   ✓ جميع الجداول موجودة")
    return True

def clear_existing_data(supabase: Client):
    """حذف البيانات الموجودة"""
    print("\n🗑️  حذف البيانات القديمة...")
    
    tables = [
        'message_logs',
        'transactions', 
        'customer_accounts',
        'customers',
        'business_settings',
        'subscription_status'
    ]
    
    for table in tables:
        try:
            supabase.table(table).delete().neq('id', '00000000-0000-0000-0000-000000000000').execute()
            print(f"   ✓ تم حذف بيانات جدول {table}")
        except Exception as e:
            print(f"   ⚠️  خطأ في حذف {table}: {str(e)}")

def insert_business_settings(supabase: Client):
    """إدراج إعدادات العمل"""
    print("\n📊 إدراج إعدادات العمل...")
    
    data = {
        'business_name': 'شركة التجارة المتقدمة',
        'phone': '+967777123456',
        'default_currency': 'YER',
        'logo_path': None,
        'user_id': TEST_USER_ID
    }
    
    result = supabase.table('business_settings').insert(data).execute()
    print(f"   ✓ تم إدراج إعدادات العمل")
    return result.data[0]['id']

def insert_app_settings(supabase: Client):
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
    
    result = supabase.table('app_settings').insert(data).execute()
    print(f"   ✓ تم إدراج إعدادات التطبيق")
    return result.data[0]['id']

def insert_subscription_status(supabase: Client):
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
    
    result = supabase.table('subscription_status').insert(data).execute()
    print(f"   ✓ تم إدراج حالة الاشتراك (Premium - 100 رسالة)")
    return result.data[0]['id']

def insert_customers(supabase: Client):
    """إدراج العملاء"""
    print("\n👥 إدراج العملاء...")
    
    customers = [
        {
            'name': 'أحمد محمد علي',
            'phone': '+967771234567',
            'address': 'صنعاء - شارع الزبيري',
            'user_id': TEST_USER_ID
        },
        {
            'name': 'محمد أحمد حسن',
            'phone': '+967772345678',
            'address': 'عدن - المعلا',
            'user_id': TEST_USER_ID
        },
        {
            'name': 'علي حسن محمد',
            'phone': '+967773456789',
            'address': 'تعز - شارع جمال',
            'user_id': TEST_USER_ID
        },
        {
            'name': 'خالد عبدالله صالح',
            'phone': '+966501234567',
            'address': 'الرياض - السعودية',
            'user_id': TEST_USER_ID
        },
        {
            'name': 'عبدالرحمن محمد أحمد',
            'phone': '+967774567890',
            'address': 'حضرموت - المكلا',
            'user_id': TEST_USER_ID
        }
    ]
    
    result = supabase.table('customers').insert(customers).execute()
    print(f"   ✓ تم إدراج {len(customers)} عملاء")
    return [c['id'] for c in result.data]

def insert_customer_accounts(supabase: Client, customer_ids: list):
    """إدراج حسابات العملاء"""
    print("\n💰 إدراج حسابات العملاء...")
    
    accounts = [
        # حسابات العميل الأول (أحمد) - 2 عملات
        {
            'customer_id': customer_ids[0],
            'account_name': 'حساب ريال يمني',
            'currency': 'YER',
            'provider': None,
            'balance': 50000.00,
            'user_id': TEST_USER_ID
        },
        {
            'customer_id': customer_ids[0],
            'account_name': 'حساب دولار',
            'currency': 'USD',
            'provider': None,
            'balance': 200.00,
            'user_id': TEST_USER_ID
        },
        # حسابات العميل الثاني (محمد) - ريال يمني فقط
        {
            'customer_id': customer_ids[1],
            'account_name': 'حساب ريال يمني',
            'currency': 'YER',
            'provider': None,
            'balance': 75000.00,
            'user_id': TEST_USER_ID
        },
        # حسابات العميل الثالث (علي) - دولار فقط
        {
            'customer_id': customer_ids[2],
            'account_name': 'حساب دولار',
            'currency': 'USD',
            'provider': None,
            'balance': -150.00,  # رصيد سالب (مدين)
            'user_id': TEST_USER_ID
        },
        # حسابات العميل الرابع (خالد) - ريال سعودي ودولار
        {
            'customer_id': customer_ids[3],
            'account_name': 'حساب ريال سعودي',
            'currency': 'SAR',
            'provider': None,
            'balance': 5000.00,
            'user_id': TEST_USER_ID
        },
        {
            'customer_id': customer_ids[3],
            'account_name': 'حساب دولار',
            'currency': 'USD',
            'provider': None,
            'balance': 1000.00,
            'user_id': TEST_USER_ID
        },
        # حسابات العميل الخامس (عبدالرحمن) - ريال يمني وسعودي
        {
            'customer_id': customer_ids[4],
            'account_name': 'حساب ريال يمني',
            'currency': 'YER',
            'provider': None,
            'balance': 120000.00,
            'user_id': TEST_USER_ID
        },
        {
            'customer_id': customer_ids[4],
            'account_name': 'حساب ريال سعودي',
            'currency': 'SAR',
            'provider': None,
            'balance': 2500.00,
            'user_id': TEST_USER_ID
        }
    ]
    
    result = supabase.table('customer_accounts').insert(accounts).execute()
    print(f"   ✓ تم إدراج {len(accounts)} حساب")
    return [a['id'] for a in result.data]

def insert_transactions(supabase: Client, customer_ids: list, account_ids: list):
    """إدراج المعاملات"""
    print("\n📝 إدراج المعاملات...")
    
    now = datetime.now()
    transactions = []
    
    # معاملة 1: قبض من أحمد
    trans_data = f"RCP-2024-0001|{customer_ids[0]}|10000.00|YER"
    transactions.append({
        'id': '1',
        'serial_number': 'RCP-2024-0001',
        'transaction_type': 'RECEIPT',
        'customer_id': customer_ids[0],
        'account_id': account_ids[0],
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
    
    # معاملة 2: قبض من محمد
    trans_data = f"RCP-2024-0002|{customer_ids[1]}|25000.00|YER"
    transactions.append({
        'id': '2',
        'serial_number': 'RCP-2024-0002',
        'transaction_type': 'RECEIPT',
        'customer_id': customer_ids[1],
        'account_id': account_ids[2],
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
    
    # معاملة 3: دفع لعلي
    trans_data = f"PYM-2024-0001|{customer_ids[2]}|100.00|USD"
    transactions.append({
        'id': '3',
        'serial_number': 'PYM-2024-0001',
        'transaction_type': 'PAYMENT',
        'customer_id': customer_ids[2],
        'account_id': account_ids[3],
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
    
    # معاملة 4: قبض من خالد بالريال السعودي
    trans_data = f"RCP-2024-0003|{customer_ids[3]}|2000.00|SAR"
    transactions.append({
        'id': '4',
        'serial_number': 'RCP-2024-0003',
        'transaction_type': 'RECEIPT',
        'customer_id': customer_ids[3],
        'account_id': account_ids[4],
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
    
    # معاملة 5: قبض من عبدالرحمن
    trans_data = f"RCP-2024-0004|{customer_ids[4]}|50000.00|YER"
    transactions.append({
        'id': '5',
        'serial_number': 'RCP-2024-0004',
        'transaction_type': 'RECEIPT',
        'customer_id': customer_ids[4],
        'account_id': account_ids[6],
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
    
    result = supabase.table('transactions').insert(transactions).execute()
    print(f"   ✓ تم إدراج {len(transactions)} معاملة")
    return [t['id'] for t in transactions]

def insert_message_logs(supabase: Client, customer_ids: list, transaction_ids: list):
    """إدراج سجل الرسائل"""
    print("\n💬 إدراج سجل الرسائل...")
    
    now = datetime.now()
    messages = [
        {
            'id': '1',
            'customer_id': customer_ids[0],
            'transaction_id': transaction_ids[0],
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
            'customer_id': customer_ids[1],
            'transaction_id': transaction_ids[1],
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
    
    result = supabase.table('message_logs').insert(messages).execute()
    print(f"   ✓ تم إدراج {len(messages)} رسالة")
    return [m['id'] for m in messages]

def main():
    """الدالة الرئيسية"""
    print("=" * 60)
    print("🚀 بدء إنشاء البيانات التجريبية ورفعها إلى Supabase")
    print("=" * 60)
    
    try:
        # إنشاء اتصال
        print("\n🔌 الاتصال بـ Supabase...")
        supabase = create_supabase_client()
        print("   ✓ تم الاتصال بنجاح")
        
        # التحقق من وجود الجداول
        if not check_tables_exist(supabase):
            return 1
        
        # حذف البيانات القديمة
        clear_existing_data(supabase)
        
        # إدراج البيانات الجديدة
        insert_business_settings(supabase)
        insert_subscription_status(supabase)
        
        customer_ids = insert_customers(supabase)
        account_ids = insert_customer_accounts(supabase, customer_ids)
        transaction_ids = insert_transactions(supabase, customer_ids, account_ids)
        insert_message_logs(supabase, customer_ids, transaction_ids)
        
        print("\n" + "=" * 60)
        print("✅ تم إنشاء ورفع جميع البيانات التجريبية بنجاح!")
        print("=" * 60)
        print("\n📊 ملخص البيانات:")
        print(f"   • {len(customer_ids)} عملاء")
        print(f"   • {len(account_ids)} حسابات")
        print(f"   • {len(transaction_ids)} معاملات")
        print(f"   • 2 رسائل")
        print(f"   • 1 إعدادات عمل")
        print(f"   • 1 حالة اشتراك")
        
    except Exception as e:
        print(f"\n❌ خطأ: {str(e)}")
        import traceback
        traceback.print_exc()
        return 1
    
    return 0

if __name__ == "__main__":
    exit(main())
