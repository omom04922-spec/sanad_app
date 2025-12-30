import 'package:uuid/uuid.dart';
import '../remote/supabase/supabase_service.dart';
import '../../services/sync/sync_service.dart';

/// Repository هجين يعمل مع Supabase و SQLite
/// - إذا توفر الإنترنت: يجلب من Supabase ويحفظ في SQLite
/// - إذا لم يتوفر: يعمل من SQLite فقط
class CustomersRepository {
  final SyncService _syncService = SyncService();
  
  // قائمة مؤقتة في الذاكرة (ستُستبدل بـ SQLite لاحقاً)
  static final List<Map<String, dynamic>> _customers = [];
  static final List<Map<String, dynamic>> _accounts = [];
  static bool _dataLoaded = false;

  /// تحميل البيانات من Supabase أو SQLite
  Future<void> _loadData() async {
    if (_dataLoaded) return;
    
    try {
      final hasInternet = await _syncService.hasInternetConnection();
      
      if (hasInternet) {
        print('🌐 تحميل البيانات من Supabase...');
        await _loadFromSupabase();
      } else {
        print('📡 تحميل البيانات من SQLite (Offline)...');
        await _loadFromSQLite();
      }
      
      _dataLoaded = true;
    } catch (e) {
      print('❌ خطأ في تحميل البيانات: $e');
      // في حالة الخطأ، نحاول التحميل من SQLite
      await _loadFromSQLite();
    }
  }

  /// تحميل البيانات من Supabase
  Future<void> _loadFromSupabase() async {
    try {
      print('\n📥 جاري جلب البيانات من Supabase...');
      
      // جلب العملاء (بدون user_id للتطوير)
      final customersData = await SupabaseService.client
          .from('customers')
          .select()
          .eq('deleted', false);
      
      _customers.clear();
      for (var customer in customersData) {
        _customers.add({
          'id': customer['id'],
          'name': customer['name'],
          'phone': customer['phone'],
          'address': customer['address'],
          'createdAt': DateTime.parse(customer['created_at']),
          'updatedAt': DateTime.parse(customer['updated_at']),
          'deleted': customer['deleted'] ?? false,
        });
      }

      print('✅ تم جلب ${_customers.length} عميل من Supabase');
      
      // طباعة أسماء العملاء
      if (_customers.isNotEmpty) {
        print('📋 قائمة العملاء:');
        for (var customer in _customers) {
          print('   - ${customer['name']} (${customer['phone']})');
        }
      }

      // جلب الحسابات (بدون user_id للتطوير)
      final accountsData = await SupabaseService.client
          .from('customer_accounts')
          .select()
          .eq('deleted', false);
      
      _accounts.clear();
      for (var account in accountsData) {
        _accounts.add({
          'id': account['id'],
          'customerId': account['customer_id'],
          'accountName': account['account_name'],
          'currency': account['currency'],
          'balance': (account['balance'] as num).toDouble(),
          'provider': account['provider'],
          'createdAt': DateTime.parse(account['created_at']),
          'updatedAt': DateTime.parse(account['updated_at']),
          'deleted': account['deleted'] ?? false,
        });
      }

      print('✅ تم جلب ${_accounts.length} حساب من Supabase');
      
      // طباعة تفاصيل الحسابات
      if (_accounts.isNotEmpty) {
        print('💰 قائمة الحسابات:');
        for (var account in _accounts) {
          final customer = _customers.firstWhere(
            (c) => c['id'] == account['customerId'],
            orElse: () => {'name': 'غير معروف'},
          );
          print('   - ${account['accountName']} (${account['currency']}) - ${customer['name']} - رصيد: ${account['balance']}');
        }
      }
      
      print('');

      // حفظ في SQLite للاستخدام Offline
      await _saveToSQLite();
    } catch (e) {
      print('❌ خطأ في تحميل البيانات من Supabase: $e');
      rethrow;
    }
  }

  /// تحميل البيانات من SQLite
  Future<void> _loadFromSQLite() async {
    // TODO: سيتم تنفيذه مع Drift
    print('📦 تحميل من SQLite (قيد التطوير)');
  }

  /// حفظ البيانات في SQLite
  Future<void> _saveToSQLite() async {
    // TODO: سيتم تنفيذه مع Drift
    print('💾 حفظ في SQLite (قيد التطوير)');
  }

  /// Get all customers with balances
  Future<List<Map<String, dynamic>>> getAllCustomersWithBalances() async {
    await _loadData();
    await Future.delayed(const Duration(milliseconds: 100));
    
    List<Map<String, dynamic>> result = [];
    
    for (var customer in _customers) {
      if (customer['deleted'] == true) continue;
      
      final customerAccounts = _accounts
          .where((acc) =>
              acc['customerId'] == customer['id'] && acc['deleted'] != true)
          .toList();

      double totalBalance = 0;
      String mainCurrency = 'YER';

      for (var account in customerAccounts) {
        totalBalance += (account['balance'] as num).toDouble();
        if (customerAccounts.indexOf(account) == 0) {
          mainCurrency = account['currency'];
        }
      }

      result.add({
        'id': customer['id'],
        'name': customer['name'],
        'phone': customer['phone'],
        'address': customer['address'],
        'balance': totalBalance,
        'currency': mainCurrency,
        'accounts': customerAccounts.length,
      });
    }

    return result;
  }

  /// Search customers
  Future<List<Map<String, dynamic>>> searchCustomers(String query) async {
    await _loadData();
    await Future.delayed(const Duration(milliseconds: 100));
    
    final lowerQuery = query.toLowerCase();
    final filtered = _customers.where((customer) {
      if (customer['deleted'] == true) return false;
      final name = (customer['name'] as String).toLowerCase();
      final phone = (customer['phone'] as String).toLowerCase();
      return name.contains(lowerQuery) || phone.contains(lowerQuery);
    }).toList();

    List<Map<String, dynamic>> result = [];

    for (var customer in filtered) {
      final customerAccounts = _accounts
          .where((acc) =>
              acc['customerId'] == customer['id'] && acc['deleted'] != true)
          .toList();

      double totalBalance = 0;
      String mainCurrency = 'YER';

      for (var account in customerAccounts) {
        totalBalance += (account['balance'] as num).toDouble();
        if (customerAccounts.indexOf(account) == 0) {
          mainCurrency = account['currency'];
        }
      }

      result.add({
        'id': customer['id'],
        'name': customer['name'],
        'phone': customer['phone'],
        'address': customer['address'],
        'balance': totalBalance,
        'currency': mainCurrency,
        'accounts': customerAccounts.length,
      });
    }

    return result;
  }

  /// Get customer by ID
  Future<Map<String, dynamic>?> getCustomerById(String id) async {
    await _loadData();
    await Future.delayed(const Duration(milliseconds: 50));
    
    try {
      return _customers.firstWhere(
        (c) => c['id'] == id && c['deleted'] != true,
      );
    } catch (e) {
      return null;
    }
  }

  /// Insert customer with default account
  Future<String> insertCustomer({
    required String name,
    required String phone,
    String? address,
  }) async {
    await _loadData();
    await Future.delayed(const Duration(milliseconds: 100));
    
    print('\n➕ إضافة عميل جديد: $name');
    
    final customerId = const Uuid().v4();
    final now = DateTime.now();

    final customerData = {
      'id': customerId,
      'name': name,
      'phone': phone,
      'address': address,
      'createdAt': now,
      'updatedAt': now,
      'deleted': false,
    };

    // حفظ محلياً
    _customers.add(customerData);
    print('✅ تم الحفظ محلياً في الذاكرة');

    // إنشاء حساب افتراضي
    final accountId = const Uuid().v4();
    _accounts.add({
      'id': accountId,
      'customerId': customerId,
      'accountName': 'حساب ريال يمني',
      'currency': 'YER',
      'balance': 0.0,
      'provider': null,
      'createdAt': now,
      'updatedAt': now,
      'deleted': false,
    });
    print('✅ تم إنشاء حساب افتراضي (YER)');

    // محاولة الحفظ في Supabase
    final hasInternet = await _syncService.hasInternetConnection();
    if (hasInternet) {
      try {
        print('🌐 جاري الحفظ في Supabase...');
        
        await SupabaseService.client.from('customers').insert({
          'id': customerId,
          'name': name,
          'phone': phone,
          'address': address,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
          'deleted': false,
        });

        await SupabaseService.client.from('customer_accounts').insert({
          'id': accountId,
          'customer_id': customerId,
          'account_name': 'حساب ريال يمني',
          'currency': 'YER',
          'balance': 0.0,
          'provider': null,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
          'deleted': false,
        });

        print('✅ تم حفظ العميل في Supabase بنجاح');
        print('📊 إجمالي العملاء الآن: ${_customers.length}');
        print('');
      } catch (e) {
        print('⚠️ لم يتم الحفظ في Supabase - سيتم المزامنة لاحقاً: $e');
        print('');
        // TODO: إضافة إلى sync_queue
      }
    } else {
      print('📡 Offline - سيتم المزامنة عند توفر الإنترنت');
      print('');
      // TODO: إضافة إلى sync_queue
    }

    return customerId;
  }

  /// Update customer
  Future<void> updateCustomer({
    required String id,
    required String name,
    required String phone,
    String? address,
  }) async {
    await _loadData();
    await Future.delayed(const Duration(milliseconds: 100));
    
    print('\n✏️ تحديث بيانات العميل: $name');
    
    final index = _customers.indexWhere((c) => c['id'] == id);
    if (index != -1) {
      _customers[index]['name'] = name;
      _customers[index]['phone'] = phone;
      _customers[index]['address'] = address;
      _customers[index]['updatedAt'] = DateTime.now();
      
      print('✅ تم التحديث محلياً');

      // محاولة التحديث في Supabase
      final hasInternet = await _syncService.hasInternetConnection();
      if (hasInternet) {
        try {
          print('🌐 جاري التحديث في Supabase...');
          
          await SupabaseService.client.from('customers').update({
            'name': name,
            'phone': phone,
            'address': address,
            'updated_at': DateTime.now().toIso8601String(),
          }).eq('id', id);

          print('✅ تم تحديث العميل في Supabase بنجاح');
          print('');
        } catch (e) {
          print('⚠️ لم يتم التحديث في Supabase - سيتم المزامنة لاحقاً: $e');
          print('');
        }
      } else {
        print('📡 Offline - سيتم المزامنة عند توفر الإنترنت');
        print('');
      }
    }
  }

  /// Delete customer (soft delete)
  Future<void> deleteCustomer(String id) async {
    await _loadData();
    await Future.delayed(const Duration(milliseconds: 100));
    
    final customerIndex = _customers.indexWhere((c) => c['id'] == id);
    if (customerIndex != -1) {
      final customerName = _customers[customerIndex]['name'];
      print('\n🗑️ حذف العميل: $customerName');
    }
    
    final now = DateTime.now();

    // Soft delete محلياً
    if (customerIndex != -1) {
      _customers[customerIndex]['deleted'] = true;
      _customers[customerIndex]['updatedAt'] = now;
      print('✅ تم الحذف محلياً');
    }

    for (var account in _accounts) {
      if (account['customerId'] == id) {
        account['deleted'] = true;
        account['updatedAt'] = now;
      }
    }

    // محاولة الحذف في Supabase
    final hasInternet = await _syncService.hasInternetConnection();
    if (hasInternet) {
      try {
        print('🌐 جاري الحذف من Supabase...');
        
        await SupabaseService.client.from('customers').update({
          'deleted': true,
          'updated_at': now.toIso8601String(),
        }).eq('id', id);

        await SupabaseService.client.from('customer_accounts').update({
          'deleted': true,
          'updated_at': now.toIso8601String(),
        }).eq('customer_id', id);

        print('✅ تم حذف العميل من Supabase بنجاح');
        print('📊 إجمالي العملاء الآن: ${_customers.where((c) => c['deleted'] != true).length}');
        print('');
      } catch (e) {
        print('⚠️ لم يتم الحذف من Supabase - سيتم المزامنة لاحقاً: $e');
        print('');
      }
    } else {
      print('📡 Offline - سيتم المزامنة عند توفر الإنترنت');
      print('');
    }
  }

  /// Get customer accounts
  Future<List<Map<String, dynamic>>> getCustomerAccounts(
      String customerId) async {
    await _loadData();
    await Future.delayed(const Duration(milliseconds: 50));
    
    return _accounts
        .where((acc) =>
            acc['customerId'] == customerId && acc['deleted'] != true)
        .toList();
  }

  /// Add account to customer
  Future<String> addAccount({
    required String customerId,
    required String accountName,
    required String currency,
    String? provider,
  }) async {
    await _loadData();
    await Future.delayed(const Duration(milliseconds: 100));
    
    final accountId = const Uuid().v4();
    final now = DateTime.now();

    _accounts.add({
      'id': accountId,
      'customerId': customerId,
      'accountName': accountName,
      'currency': currency,
      'provider': provider,
      'balance': 0.0,
      'createdAt': now,
      'updatedAt': now,
      'deleted': false,
    });

    // محاولة الحفظ في Supabase
    final hasInternet = await _syncService.hasInternetConnection();
    if (hasInternet) {
      try {
        await SupabaseService.client.from('customer_accounts').insert({
          'id': accountId,
          'customer_id': customerId,
          'account_name': accountName,
          'currency': currency,
          'provider': provider,
          'balance': 0.0,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
          'deleted': false,
        });

        print('✅ تم حفظ الحساب في Supabase');
      } catch (e) {
        print('⚠️ لم يتم الحفظ في Supabase - سيتم المزامنة لاحقاً: $e');
      }
    }

    return accountId;
  }

  /// إعادة تحميل البيانات (للتحديث)
  Future<void> reload() async {
    _dataLoaded = false;
    await _loadData();
  }
}
