import 'package:flutter/material.dart';
import 'data/remote/supabase/supabase_service.dart';

/// شاشة اختبار اتصال Supabase
/// يمكن الوصول إليها من الإعدادات أو تشغيلها مباشرة
class TestSupabaseConnectionScreen extends StatefulWidget {
  const TestSupabaseConnectionScreen({super.key});

  @override
  State<TestSupabaseConnectionScreen> createState() =>
      _TestSupabaseConnectionScreenState();
}

class _TestSupabaseConnectionScreenState
    extends State<TestSupabaseConnectionScreen> {
  final List<String> _logs = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _testConnection();
  }

  void _addLog(String message) {
    setState(() {
      _logs.add(message);
    });
  }

  Future<void> _testConnection() async {
    setState(() {
      _isLoading = true;
      _logs.clear();
    });

    _addLog('🔄 بدء اختبار الاتصال بـ Supabase...\n');

    try {
      // Test 1: Check if Supabase is initialized
      _addLog('📊 اختبار 1: التحقق من تهيئة Supabase...');
      if (SupabaseService.isAuthenticated) {
        _addLog('✅ المستخدم مسجل دخول');
        _addLog('   User ID: ${SupabaseService.currentUser?.id}\n');
      } else {
        _addLog('⚠️  لا يوجد مستخدم مسجل دخول\n');
      }

      // Test 2: Fetch customers
      _addLog('📊 اختبار 2: جلب بيانات العملاء...');
      try {
        final customers = await SupabaseService.fetchTable('customers');
        _addLog('✅ تم الوصول لجدول العملاء');
        _addLog('   عدد العملاء: ${customers.length}\n');

        if (customers.isNotEmpty) {
          _addLog('   عميل تجريبي:');
          _addLog('   - الاسم: ${customers[0]['name']}');
          _addLog('   - الهاتف: ${customers[0]['phone']}\n');
        }
      } catch (e) {
        _addLog('❌ خطأ في الوصول لجدول العملاء: $e\n');
      }

      // Test 3: Fetch customer accounts
      _addLog('📊 اختبار 3: جلب حسابات العملاء...');
      try {
        final accounts =
            await SupabaseService.fetchTable('customer_accounts');
        _addLog('✅ تم الوصول لجدول الحسابات');
        _addLog('   عدد الحسابات: ${accounts.length}\n');

        if (accounts.isNotEmpty) {
          _addLog('   حساب تجريبي:');
          _addLog('   - الاسم: ${accounts[0]['account_name']}');
          _addLog('   - العملة: ${accounts[0]['currency']}');
          _addLog('   - الرصيد: ${accounts[0]['balance']}\n');
        }
      } catch (e) {
        _addLog('❌ خطأ في الوصول لجدول الحسابات: $e\n');
      }

      // Test 4: Fetch transactions
      _addLog('📊 اختبار 4: جلب السندات...');
      try {
        final transactions =
            await SupabaseService.fetchTable('transactions');
        _addLog('✅ تم الوصول لجدول السندات');
        _addLog('   عدد السندات: ${transactions.length}\n');

        if (transactions.isNotEmpty) {
          _addLog('   سند تجريبي:');
          _addLog('   - الرقم: ${transactions[0]['serial_number']}');
          _addLog('   - النوع: ${transactions[0]['transaction_type']}');
          _addLog(
              '   - المبلغ: ${transactions[0]['amount']} ${transactions[0]['currency']}\n');
        }
      } catch (e) {
        _addLog('❌ خطأ في الوصول لجدول السندات: $e\n');
      }

      // Test 5: Fetch subscription status
      _addLog('📊 اختبار 5: جلب حالة الاشتراك...');
      try {
        final subscriptions =
            await SupabaseService.fetchTable('subscription_status');
        _addLog('✅ تم الوصول لجدول الاشتراكات');
        _addLog('   عدد الاشتراكات: ${subscriptions.length}\n');

        if (subscriptions.isNotEmpty) {
          _addLog('   معلومات الاشتراك:');
          _addLog('   - الباقة: ${subscriptions[0]['plan_name']}');
          _addLog(
              '   - الرسائل: ${subscriptions[0]['used_messages']}/${subscriptions[0]['messages_limit']}\n');
        }
      } catch (e) {
        _addLog('❌ خطأ في الوصول لجدول الاشتراكات: $e\n');
      }

      _addLog('═══════════════════════════════════════');
      _addLog('✅ اكتمل اختبار الاتصال بنجاح!');
      _addLog('═══════════════════════════════════════');
    } catch (e) {
      _addLog('❌ خطأ فادح: $e\n');
      _addLog('الرجاء التحقق من:');
      _addLog('1. عنوان Supabase صحيح');
      _addLog('2. مفتاح Anon صحيح');
      _addLog('3. الاتصال بالإنترنت متوفر');
      _addLog('4. الجداول منشأة في Supabase');
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختبار اتصال Supabase'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _isLoading ? null : _testConnection,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _logs.length,
              itemBuilder: (context, index) {
                final log = _logs[index];
                Color? textColor;

                if (log.startsWith('✅')) {
                  textColor = Colors.green;
                } else if (log.startsWith('❌')) {
                  textColor = Colors.red;
                } else if (log.startsWith('⚠️')) {
                  textColor = Colors.orange;
                } else if (log.startsWith('📊')) {
                  textColor = Colors.blue;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    log,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                      color: textColor,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
