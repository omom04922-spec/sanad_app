import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/constants/app_constants.dart';

class SupabaseService {
  static SupabaseClient? _client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConstants.supabaseUrl,
      anonKey: AppConstants.supabaseAnonKey,
    );
    _client = Supabase.instance.client;
  }

  static SupabaseClient get client {
    if (_client == null) {
      throw Exception('Supabase not initialized. Call initialize() first.');
    }
    return _client!;
  }

  // Auth Methods
  static Future<AuthResponse> signUp(String email, String password) async {
    return await client.auth.signUp(
      email: email,
      password: password,
    );
  }

  static Future<AuthResponse> signIn(String email, String password) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> signOut() async {
    await client.auth.signOut();
  }

  static User? get currentUser => client.auth.currentUser;

  static bool get isAuthenticated => currentUser != null;

  // Sync Methods
  static Future<List<Map<String, dynamic>>> fetchTable(
    String tableName, {
    DateTime? lastSyncTime,
  }) async {
    var query = client.from(tableName).select();
    
    if (lastSyncTime != null) {
      query = query.gt('updated_at', lastSyncTime.toIso8601String());
    }
    
    return await query;
  }

  static Future<void> upsertRecord(
    String tableName,
    Map<String, dynamic> data,
  ) async {
    await client.from(tableName).upsert(data);
  }

  static Future<void> deleteRecord(
    String tableName,
    String id,
  ) async {
    await client.from(tableName).update({'deleted': true}).eq('id', id);
  }
}
