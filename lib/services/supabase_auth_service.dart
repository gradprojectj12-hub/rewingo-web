import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user.dart' as app_models;

class SupabaseAuthService {
  SupabaseClient get _client => Supabase.instance.client;

  User? get currentUser => _client.auth.currentUser;

  String? get currentUserId => _client.auth.currentUser?.id;

  bool get isLoggedIn => _client.auth.currentUser != null;

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  /// Sign up with email and password
  Future<app_models.User> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required int age,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Failed to create account');
      }

      // Create profile in profiles table
      await _client.from('profiles').insert({
        'id': response.user!.id,
        'first_name': firstName,
        'last_name': lastName,
        'age': age,
        'email': email,
        'points': 120,
      });

      return (await getCurrentUserData(response.user!.id))!;
    } on AuthException catch (e) {
      throw Exception(_handleAuthError(e));
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  /// Sign in with email and password
  Future<app_models.User> signIn(String email, String password) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Sign in failed');
      }

      final user = await getCurrentUserData(response.user!.id);
      if (user == null) {
        await _client.auth.signOut();
        throw Exception('Account incomplete. Please sign up again with this email.');
      }

      // Log the login
      await _logLogin(user);

      return user;
    } on AuthException catch (e) {
      throw Exception(_handleAuthError(e));
    } catch (e) {
      throw Exception('Sign in failed: $e');
    }
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<app_models.User?> getCurrentUserData(String userId) async {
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

  Future<void> _logLogin(app_models.User user) async {
    try {
      await _client.from('login_logs').insert({
        'user_id': user.id,
        'email': user.email,
        'user_name': user.fullName,
        'device_info': 'Web',
      });
    } catch (_) {}
  }

  String _handleAuthError(AuthException e) {
    switch (e.message) {
      case 'Invalid login credentials':
        return 'Invalid email or password.';
      case 'User already registered':
        return 'This email is already registered. Try logging in instead.';
      default:
        return e.message;
    }
  }
}
