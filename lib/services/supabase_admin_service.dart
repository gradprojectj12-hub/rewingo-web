import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/admin_user.dart';
import '../models/user.dart' as app_models;
import '../models/login_log.dart';

class SupabaseAdminService {
  SupabaseClient get _client => Supabase.instance.client;

  Future<bool> adminLogin(String email, String password) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) return false;

      // Check if user is in admins table
      final admin = await _client
          .from('admins')
          .select()
          .eq('id', response.user!.id)
          .maybeSingle();

      if (admin == null) {
        await _client.auth.signOut();
        return false;
      }

      await _client.from('admins').update({
        'last_login': DateTime.now().toIso8601String(),
      }).eq('id', response.user!.id);

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> adminLogout() async {
    await _client.auth.signOut();
  }

  bool get isAdminLoggedIn => _client.auth.currentUser != null;

  String? get currentAdminId => _client.auth.currentUser?.id;

  Future<AdminUser?> getCurrentAdmin() async {
    final userId = currentAdminId;
    if (userId == null) return null;

    try {
      final response = await _client
          .from('admins')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (response == null) return null;
      return AdminUser.fromSupabase(Map<String, dynamic>.from(response));
    } catch (e) {
      return null;
    }
  }

  Future<List<app_models.User>> getUsersList() async {
    try {
      final response = await _client
          .from('profiles')
          .select()
          .order('created_at', ascending: false);

      final list = response as List<dynamic>;
      return list
          .map((e) => app_models.User.fromSupabase(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  Future<app_models.User?> getUserById(String userId) async {
    try {
      final response = await _client
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (response == null) return null;
      return app_models.User.fromSupabase(Map<String, dynamic>.from(response));
    } catch (e) {
      return null;
    }
  }

  Future<void> updateUserPoints(String userId, int newPoints) async {
    await _client.from('profiles').update({
      'points': newPoints,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', userId);
  }

  Future<void> deleteUser(String userId) async {
    await _client.from('profiles').delete().eq('id', userId);
  }

  Future<List<LoginLog>> getLoginLogs({int limit = 100}) async {
    try {
      final response = await _client
          .from('login_logs')
          .select()
          .order('created_at', ascending: false)
          .limit(limit);

      final list = response as List<dynamic>;
      return list
          .map((e) => LoginLog.fromSupabase(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<Map<String, dynamic>> getStatistics() async {
    try {
      final profiles = await _client.from('profiles').select();
      final profilesList = profiles as List;

      int totalPoints = 0;
      for (final p in profilesList) {
        final m = Map<String, dynamic>.from(p);
        totalPoints += (m['points'] as num?)?.toInt() ?? 0;
      }

      return {
        'totalUsers': profilesList.length,
        'newSignups': profilesList.length,
        'totalSessions': 0,
        'totalRedemptions': 0,
        'pointsEarned': totalPoints,
        'pointsSpent': 0,
      };
    } catch (e) {
      return {
        'totalUsers': 0,
        'newSignups': 0,
        'totalSessions': 0,
        'totalRedemptions': 0,
        'pointsEarned': 0,
        'pointsSpent': 0,
      };
    }
  }
}
