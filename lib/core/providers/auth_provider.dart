import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user.dart';
import '../../services/supabase_auth_service.dart';
import '../../supabase_config.dart';

final supabaseAuthServiceProvider = Provider<SupabaseAuthService>((ref) {
  return SupabaseAuthService();
});

final authStateProvider = StreamProvider<User?>((ref) async* {
  if (!SupabaseConfig.isConfigured) {
    yield null;
    return;
  }
  final authService = ref.read(supabaseAuthServiceProvider);
  await for (final state in authService.authStateChanges) {
    if (state.session?.user != null) {
      final user = await authService.getCurrentUserData(state.session!.user.id);
      yield user;
    } else {
      yield null;
    }
  }
});

final currentUserProvider = FutureProvider<User?>((ref) async {
  if (!SupabaseConfig.isConfigured) return null;
  final authService = ref.read(supabaseAuthServiceProvider);
  final userId = authService.currentUserId;
  if (userId != null) {
    return await authService.getCurrentUserData(userId);
  }
  return null;
});
