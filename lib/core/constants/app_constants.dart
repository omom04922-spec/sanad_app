class AppConstants {
  // App Info
  static const String appName = 'سند | SANAD';
  static const String appNameEn = 'SANAD';
  
  // Supabase Configuration
  static const String supabaseUrl = 'https://edctjgocqdsyxieosruu.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVkY3RqZ29jcWRzeXhpZW9zcnV1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY5MTM4MDYsImV4cCI6MjA4MjQ4OTgwNn0.LI0HbH1FL2IYJby3TfPCbFkCorM0Qob_n168kvjm8Fs';
  
  // Transaction Types
  static const String transactionTypeReceipt = 'RECEIPT';
  static const String transactionTypePayment = 'PAYMENT';
  
  // Serial Prefixes
  static const String receiptPrefix = 'RCP';
  static const String paymentPrefix = 'PYM';
  
  // Currencies
  static const String currencyYemeni = 'YER';
  static const String currencySaudi = 'SAR';
  static const String currencyUSD = 'USD';
  
  // Exchange Rates (Fixed for SAR/USD)
  static const double sarToUsdRate = 3.75;
  
  // Undo Time Limit (in seconds)
  static const int undoTimeLimit = 60;
  
  // Sync Settings
  static const int syncIntervalMinutes = 15;
  
  // Theme Modes
  static const String themeModeLight = 'light';
  static const String themeModeDark = 'dark';
  static const String themeModeSystem = 'system';
}
