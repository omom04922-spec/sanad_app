import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'data/remote/supabase/supabase_service.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/screens/dashboard/dashboard_screen.dart';
import 'presentation/screens/business_setup/business_setup_screen.dart';
import 'presentation/screens/settings/settings_screen.dart';
import 'presentation/screens/customers/customers_screen.dart';
import 'presentation/screens/customers/customer_form_screen.dart';
import 'presentation/screens/transaction/transaction_entry_screen.dart';
import 'presentation/screens/transaction/transactions_list_screen.dart';
import 'presentation/screens/messages/messages_log_screen.dart';
import 'test_supabase_connection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  print('═══════════════════════════════════════════════════════');
  print('🚀 بدء تشغيل تطبيق سند | SANAD');
  print('═══════════════════════════════════════════════════════');
  
  // Initialize Supabase
  print('\n📡 جاري الاتصال بـ Supabase...');
  try {
    await SupabaseService.initialize();
    print('✅ تم الاتصال بـ Supabase بنجاح');
    print('🌐 URL: ${AppConstants.supabaseUrl}');
    
    // Test connection by fetching customers count
    try {
      final response = await SupabaseService.client
          .from('customers')
          .select('id')
          .eq('deleted', false);
      
      print('📊 عدد العملاء في قاعدة البيانات: ${response.length}');
      
      // Fetch accounts count
      final accountsResponse = await SupabaseService.client
          .from('customer_accounts')
          .select('id')
          .eq('deleted', false);
      
      print('💰 عدد الحسابات في قاعدة البيانات: ${accountsResponse.length}');
      
    } catch (e) {
      print('⚠️ تحذير: لم يتم جلب البيانات - $e');
    }
    
  } catch (e) {
    print('❌ خطأ في الاتصال بـ Supabase: $e');
  }
  
  print('\n═══════════════════════════════════════════════════════');
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(const SanadApp());
}

class SanadApp extends StatelessWidget {
  const SanadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/business-setup': (context) => const BusinessSetupScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/customers': (context) => const CustomersScreen(),
        '/customer/add': (context) => const CustomerFormScreen(),
        '/transactions': (context) => const TransactionsListScreen(),
        '/messages': (context) => const MessagesLogScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/transaction/receipt': (context) => const TransactionEntryScreen(
              transactionType: AppConstants.transactionTypeReceipt,
            ),
        '/transaction/payment': (context) => const TransactionEntryScreen(
              transactionType: AppConstants.transactionTypePayment,
            ),
        '/test-supabase': (context) => const TestSupabaseConnectionScreen(),
      },
    );
  }
}
