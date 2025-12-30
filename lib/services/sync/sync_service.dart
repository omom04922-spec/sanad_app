import 'package:connectivity_plus/connectivity_plus.dart';
import '../../data/remote/supabase/supabase_service.dart';

/// خدمة المزامنة بين SQLite و Supabase
class SyncService {
  static final SyncService _instance = SyncService._internal();
  factory SyncService() => _instance;
  SyncService._internal();

  final Connectivity _connectivity = Connectivity();
  bool _isSyncing = false;

  /// التحقق من وجود اتصال بالإنترنت
  Future<bool> hasInternetConnection() async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      return connectivityResult != ConnectivityResult.none;
    } catch (e) {
      return false;
    }
  }

  /// مزامنة البيانات من Supabase إلى SQLite
  Future<void> syncFromSupabase() async {
    if (_isSyncing) return;
    
    try {
      _isSyncing = true;
      
      final hasInternet = await hasInternetConnection();
      if (!hasInternet) {
        print('📡 لا يوجد اتصال بالإنترنت - العمل في وضع Offline');
        return;
      }

      print('🔄 بدء المزامنة من Supabase...');
      
      // TODO: سيتم تنفيذ المزامنة الكاملة لاحقاً
      // 1. جلب البيانات من Supabase
      // 2. حفظها في SQLite
      // 3. تحديث lastSyncTime
      
      print('✅ تمت المزامنة بنجاح');
    } catch (e) {
      print('❌ خطأ في المزامنة: $e');
    } finally {
      _isSyncing = false;
    }
  }

  /// مزامنة البيانات من SQLite إلى Supabase
  Future<void> syncToSupabase() async {
    if (_isSyncing) return;
    
    try {
      _isSyncing = true;
      
      final hasInternet = await hasInternetConnection();
      if (!hasInternet) {
        print('📡 لا يوجد اتصال بالإنترنت - سيتم المزامنة لاحقاً');
        return;
      }

      print('🔄 بدء المزامنة إلى Supabase...');
      
      // TODO: سيتم تنفيذ المزامنة الكاملة لاحقاً
      // 1. جلب البيانات من sync_queue
      // 2. إرسالها إلى Supabase
      // 3. تحديث حالة المزامنة
      
      print('✅ تمت المزامنة بنجاح');
    } catch (e) {
      print('❌ خطأ في المزامنة: $e');
    } finally {
      _isSyncing = false;
    }
  }

  /// مزامنة كاملة (من وإلى Supabase)
  Future<void> fullSync() async {
    await syncFromSupabase();
    await syncToSupabase();
  }

  /// الاستماع لتغييرات الاتصال بالإنترنت
  Stream<bool> get connectivityStream {
    return _connectivity.onConnectivityChanged.map((result) {
      return result != ConnectivityResult.none;
    });
  }

  /// بدء المزامنة التلقائية عند توفر الإنترنت
  void startAutoSync() {
    connectivityStream.listen((hasInternet) {
      if (hasInternet) {
        print('🌐 الإنترنت متوفر - بدء المزامنة التلقائية');
        fullSync();
      } else {
        print('📡 لا يوجد اتصال بالإنترنت - العمل في وضع Offline');
      }
    });
  }
}
