import 'package:supabase_flutter/supabase_flutter.dart';

/// Test Supabase Connection
/// Run this file to verify connection to Supabase
Future<void> main() async {
  print('🔄 Testing Supabase Connection...\n');

  try {
    // Initialize Supabase
    await Supabase.initialize(
      url: 'https://edctjgocqdsyxieosruu.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVkY3RqZ29jcWRzeXhpZW9zcnV1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY5MTM4MDYsImV4cCI6MjA4MjQ4OTgwNn0.LI0HbH1FL2IYJby3TfPCbFkCorM0Qob_n168kvjm8Fs',
    );

    final supabase = Supabase.instance.client;
    print('✅ Supabase initialized successfully!\n');

    // Test 1: Check if tables exist by querying customers
    print('📊 Test 1: Checking customers table...');
    try {
      final customers = await supabase
          .from('customers')
          .select()
          .limit(5);
      
      print('✅ Customers table accessible');
      print('   Found ${customers.length} customers\n');
      
      if (customers.isNotEmpty) {
        print('   Sample customer:');
        print('   - Name: ${customers[0]['name']}');
        print('   - Phone: ${customers[0]['phone']}\n');
      }
    } catch (e) {
      print('❌ Error accessing customers table: $e\n');
    }

    // Test 2: Check customer_accounts table
    print('📊 Test 2: Checking customer_accounts table...');
    try {
      final accounts = await supabase
          .from('customer_accounts')
          .select()
          .limit(5);
      
      print('✅ Customer accounts table accessible');
      print('   Found ${accounts.length} accounts\n');
      
      if (accounts.isNotEmpty) {
        print('   Sample account:');
        print('   - Name: ${accounts[0]['account_name']}');
        print('   - Currency: ${accounts[0]['currency']}');
        print('   - Balance: ${accounts[0]['balance']}\n');
      }
    } catch (e) {
      print('❌ Error accessing customer_accounts table: $e\n');
    }

    // Test 3: Check transactions table
    print('📊 Test 3: Checking transactions table...');
    try {
      final transactions = await supabase
          .from('transactions')
          .select()
          .limit(5);
      
      print('✅ Transactions table accessible');
      print('   Found ${transactions.length} transactions\n');
      
      if (transactions.isNotEmpty) {
        print('   Sample transaction:');
        print('   - Serial: ${transactions[0]['serial_number']}');
        print('   - Type: ${transactions[0]['transaction_type']}');
        print('   - Amount: ${transactions[0]['amount']} ${transactions[0]['currency']}\n');
      }
    } catch (e) {
      print('❌ Error accessing transactions table: $e\n');
    }

    // Test 4: Check message_logs table
    print('📊 Test 4: Checking message_logs table...');
    try {
      final messages = await supabase
          .from('message_logs')
          .select()
          .limit(5);
      
      print('✅ Message logs table accessible');
      print('   Found ${messages.length} messages\n');
    } catch (e) {
      print('❌ Error accessing message_logs table: $e\n');
    }

    // Test 5: Check subscription_status table
    print('📊 Test 5: Checking subscription_status table...');
    try {
      final subscriptions = await supabase
          .from('subscription_status')
          .select()
          .limit(1);
      
      print('✅ Subscription status table accessible');
      print('   Found ${subscriptions.length} subscriptions\n');
      
      if (subscriptions.isNotEmpty) {
        print('   Subscription info:');
        print('   - Plan: ${subscriptions[0]['plan_name']}');
        print('   - Messages: ${subscriptions[0]['used_messages']}/${subscriptions[0]['messages_limit']}\n');
      }
    } catch (e) {
      print('❌ Error accessing subscription_status table: $e\n');
    }

    // Test 6: Test authentication status
    print('📊 Test 6: Checking authentication...');
    final user = supabase.auth.currentUser;
    if (user != null) {
      print('✅ User is authenticated');
      print('   User ID: ${user.id}');
      print('   Email: ${user.email}\n');
    } else {
      print('⚠️  No user authenticated (this is normal for initial setup)\n');
    }

    print('═══════════════════════════════════════');
    print('✅ Connection test completed successfully!');
    print('═══════════════════════════════════════\n');

  } catch (e) {
    print('❌ Fatal error: $e\n');
    print('Please check:');
    print('1. Supabase URL is correct');
    print('2. Anon key is correct');
    print('3. Internet connection is available');
    print('4. Tables are created in Supabase dashboard\n');
  }
}
