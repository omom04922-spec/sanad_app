import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../local/database/app_database.dart';

class CustomersRepository {
  final AppDatabase _db = AppDatabase.instance;

  // Get all customers with balances
  Future<List<Map<String, dynamic>>> getAllCustomersWithBalances() async {
    final customers = await (_db.select(_db.customers)
          ..where((tbl) => tbl.deleted.equals(false))
          ..orderBy([(tbl) => OrderingTerm(expression: tbl.name)]))
        .get();

    List<Map<String, dynamic>> result = [];

    for (var customer in customers) {
      final accounts = await (_db.select(_db.customerAccounts)
            ..where((tbl) =>
                tbl.customerId.equals(customer.id) & tbl.deleted.equals(false)))
          .get();

      double totalBalance = 0;
      String mainCurrency = 'YER';
      
      for (var account in accounts) {
        totalBalance += account.balance;
        if (accounts.indexOf(account) == 0) {
          mainCurrency = account.currency;
        }
      }

      result.add({
        'id': customer.id,
        'name': customer.name,
        'phone': customer.phone,
        'address': customer.address,
        'balance': totalBalance,
        'currency': mainCurrency,
        'accounts': accounts.length,
      });
    }

    return result;
  }

  // Search customers
  Future<List<Map<String, dynamic>>> searchCustomers(String query) async {
    final customers = await (_db.select(_db.customers)
          ..where((tbl) =>
              tbl.deleted.equals(false) &
              (tbl.name.contains(query) | tbl.phone.contains(query)))
          ..orderBy([(tbl) => OrderingTerm(expression: tbl.name)]))
        .get();

    List<Map<String, dynamic>> result = [];

    for (var customer in customers) {
      final accounts = await (_db.select(_db.customerAccounts)
            ..where((tbl) =>
                tbl.customerId.equals(customer.id) & tbl.deleted.equals(false)))
          .get();

      double totalBalance = 0;
      String mainCurrency = 'YER';
      
      for (var account in accounts) {
        totalBalance += account.balance;
        if (accounts.indexOf(account) == 0) {
          mainCurrency = account.currency;
        }
      }

      result.add({
        'id': customer.id,
        'name': customer.name,
        'phone': customer.phone,
        'address': customer.address,
        'balance': totalBalance,
        'currency': mainCurrency,
        'accounts': accounts.length,
      });
    }

    return result;
  }

  // Get customer by ID
  Future<Customer?> getCustomerById(String id) async {
    return await (_db.select(_db.customers)
          ..where((tbl) => tbl.id.equals(id) & tbl.deleted.equals(false)))
        .getSingleOrNull();
  }

  // Insert customer with default account
  Future<String> insertCustomer({
    required String name,
    required String phone,
    String? address,
  }) async {
    final customerId = const Uuid().v4();
    final now = DateTime.now();

    // Insert customer
    await _db.into(_db.customers).insert(CustomersCompanion(
          id: Value(customerId),
          name: Value(name),
          phone: Value(phone),
          address: Value(address),
          createdAt: Value(now),
          updatedAt: Value(now),
          deleted: const Value(false),
        ));

    // Create default YER account
    final accountId = const Uuid().v4();
    await _db.into(_db.customerAccounts).insert(CustomerAccountsCompanion(
          id: Value(accountId),
          customerId: Value(customerId),
          accountName: const Value('حساب ريال يمني'),
          currency: const Value('YER'),
          balance: const Value(0.0),
          createdAt: Value(now),
          updatedAt: Value(now),
          deleted: const Value(false),
        ));

    // Add to sync queue
    await _addToSyncQueue('customers', customerId, 'INSERT');
    await _addToSyncQueue('customer_accounts', accountId, 'INSERT');

    return customerId;
  }

  // Update customer
  Future<void> updateCustomer({
    required String id,
    required String name,
    required String phone,
    String? address,
  }) async {
    await (_db.update(_db.customers)..where((tbl) => tbl.id.equals(id)))
        .write(CustomersCompanion(
      name: Value(name),
      phone: Value(phone),
      address: Value(address),
      updatedAt: Value(DateTime.now()),
    ));

    await _addToSyncQueue('customers', id, 'UPDATE');
  }

  // Delete customer (soft delete)
  Future<void> deleteCustomer(String id) async {
    final now = DateTime.now();

    // Soft delete customer
    await (_db.update(_db.customers)..where((tbl) => tbl.id.equals(id)))
        .write(CustomersCompanion(
      deleted: const Value(true),
      updatedAt: Value(now),
    ));

    // Soft delete all accounts
    await (_db.update(_db.customerAccounts)
          ..where((tbl) => tbl.customerId.equals(id)))
        .write(CustomerAccountsCompanion(
      deleted: const Value(true),
      updatedAt: Value(now),
    ));

    await _addToSyncQueue('customers', id, 'DELETE');
  }

  // Get customer accounts
  Future<List<CustomerAccount>> getCustomerAccounts(String customerId) async {
    return await (_db.select(_db.customerAccounts)
          ..where((tbl) =>
              tbl.customerId.equals(customerId) & tbl.deleted.equals(false))
          ..orderBy([(tbl) => OrderingTerm(expression: tbl.createdAt)]))
        .get();
  }

  // Add account to customer
  Future<String> addAccount({
    required String customerId,
    required String accountName,
    required String currency,
    String? provider,
  }) async {
    final accountId = const Uuid().v4();
    final now = DateTime.now();

    await _db.into(_db.customerAccounts).insert(CustomerAccountsCompanion(
          id: Value(accountId),
          customerId: Value(customerId),
          accountName: Value(accountName),
          currency: Value(currency),
          provider: Value(provider),
          balance: const Value(0.0),
          createdAt: Value(now),
          updatedAt: Value(now),
          deleted: const Value(false),
        ));

    await _addToSyncQueue('customer_accounts', accountId, 'INSERT');

    return accountId;
  }

  // Helper: Add to sync queue
  Future<void> _addToSyncQueue(
      String table, String recordId, String operation) async {
    await _db.into(_db.syncQueue).insert(SyncQueueCompanion(
          table: Value(table),
          recordId: Value(recordId),
          operation: Value(operation),
          payload: Value('{}'), // Will be populated by sync service
          status: const Value('PENDING'),
          createdAt: Value(DateTime.now()),
        ));
  }
}
