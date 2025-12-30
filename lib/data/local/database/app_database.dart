import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

// Business Settings Table
class BusinessSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get businessName => text()();
  TextColumn get logoPath => text().nullable()();
  TextColumn get phone => text()();
  TextColumn get defaultCurrency => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Customers Table
class Customers extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get phone => text()();
  TextColumn get address => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Customer Accounts Table (Multi-Currency)
class CustomerAccounts extends Table {
  TextColumn get id => text()();
  TextColumn get customerId => text()();
  TextColumn get accountName => text()();
  TextColumn get currency => text()();
  TextColumn get provider => text().nullable()();
  RealColumn get balance => real().withDefault(const Constant(0.0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Transactions Table
class Transactions extends Table {
  TextColumn get id => text()();
  TextColumn get serialNumber => text()();
  TextColumn get transactionType => text()();
  TextColumn get customerId => text()();
  TextColumn get accountId => text()();
  RealColumn get amount => real()();
  TextColumn get currency => text()();
  RealColumn get oldBalance => real()();
  RealColumn get newBalance => real()();
  TextColumn get reference => text().nullable()();
  RealColumn get exchangeRate => real().nullable()();
  DateTimeColumn get transactionDate => dateTime()();
  DateTimeColumn get undoUntil => dateTime().nullable()();
  BoolColumn get isUndone => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get hash => text().nullable()();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Message Logs Table
class MessageLogs extends Table {
  TextColumn get id => text()();
  TextColumn get transactionId => text()();
  TextColumn get customerId => text()();
  TextColumn get channel => text()();
  TextColumn get content => text()();
  TextColumn get status => text()();
  DateTimeColumn get sentAt => dateTime().nullable()();
  DateTimeColumn get deliveredAt => dateTime().nullable()();
  DateTimeColumn get readAt => dateTime().nullable()();
  RealColumn get cost => real().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  
  @override
  Set<Column> get primaryKey => {id};
}

// Sync Queue Table
class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get table => text()();
  TextColumn get recordId => text()();
  TextColumn get operation => text()();
  TextColumn get payload => text()();
  TextColumn get status => text().withDefault(const Constant('PENDING'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// App Settings Table
class AppSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  DateTimeColumn get lastSyncTime => dateTime().nullable()();
  TextColumn get deviceId => text().nullable()();
}

// Subscription Status Table
class SubscriptionStatus extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get planName => text()();
  IntColumn get messagesLimit => integer()();
  IntColumn get usedMessages => integer().withDefault(const Constant(0))();
  DateTimeColumn get expiresAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [
  BusinessSettings,
  Customers,
  CustomerAccounts,
  Transactions,
  MessageLogs,
  SyncQueue,
  AppSettings,
  SubscriptionStatus,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'sanad_db.sqlite'));
      return NativeDatabase(file);
    });
  }

  // Singleton pattern
  static AppDatabase? _instance;
  static AppDatabase get instance {
    _instance ??= AppDatabase();
    return _instance!;
  }
}
