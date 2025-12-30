import 'package:uuid/uuid.dart';

/// نسخة مبسطة مؤقتة من CustomersRepository للاختبار
/// سيتم استبدالها بنسخة Drift الكاملة لاحقاً
class CustomersRepository {
  // قائمة مؤقتة للعملاء في الذاكرة
  static final List<Map<String, dynamic>> _customers = [];
  static final List<Map<String, dynamic>> _accounts = [];
  static bool _initialized = false;

  // تهيئة بيانات تجريبية للاختبار (اختياري)
  static void _initializeSampleData() {
    if (_initialized) return;
    _initialized = true;
    
    // لا توجد بيانات تجريبية - التطبيق يبدأ فارغاً
  }

  // Get all customers with balances
  Future<List<Map<String, dynamic>>> getAllCustomersWithBalances() async {
    _initializeSampleData();
    
    // محاكاة تأخير قاعدة البيانات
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

  // Search customers
  Future<List<Map<String, dynamic>>> searchCustomers(String query) async {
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

  // Get customer by ID
  Future<Map<String, dynamic>?> getCustomerById(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));
    
    try {
      return _customers.firstWhere(
        (c) => c['id'] == id && c['deleted'] != true,
      );
    } catch (e) {
      return null;
    }
  }

  // Insert customer with default account
  Future<String> insertCustomer({
    required String name,
    required String phone,
    String? address,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    final customerId = const Uuid().v4();
    final now = DateTime.now();

    // Insert customer
    _customers.add({
      'id': customerId,
      'name': name,
      'phone': phone,
      'address': address,
      'createdAt': now,
      'updatedAt': now,
      'deleted': false,
    });

    // Create default YER account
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

    return customerId;
  }

  // Update customer
  Future<void> updateCustomer({
    required String id,
    required String name,
    required String phone,
    String? address,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    final index = _customers.indexWhere((c) => c['id'] == id);
    if (index != -1) {
      _customers[index]['name'] = name;
      _customers[index]['phone'] = phone;
      _customers[index]['address'] = address;
      _customers[index]['updatedAt'] = DateTime.now();
    }
  }

  // Delete customer (soft delete)
  Future<void> deleteCustomer(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    final now = DateTime.now();

    // Soft delete customer
    final customerIndex = _customers.indexWhere((c) => c['id'] == id);
    if (customerIndex != -1) {
      _customers[customerIndex]['deleted'] = true;
      _customers[customerIndex]['updatedAt'] = now;
    }

    // Soft delete all accounts
    for (var account in _accounts) {
      if (account['customerId'] == id) {
        account['deleted'] = true;
        account['updatedAt'] = now;
      }
    }
  }

  // Get customer accounts
  Future<List<Map<String, dynamic>>> getCustomerAccounts(
      String customerId) async {
    await Future.delayed(const Duration(milliseconds: 50));
    
    return _accounts
        .where((acc) =>
            acc['customerId'] == customerId && acc['deleted'] != true)
        .toList();
  }

  // Add account to customer
  Future<String> addAccount({
    required String customerId,
    required String accountName,
    required String currency,
    String? provider,
  }) async {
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

    return accountId;
  }
}
