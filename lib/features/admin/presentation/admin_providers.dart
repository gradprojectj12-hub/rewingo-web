import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/supabase_admin_service.dart';

/// Global provider for AdminService used across all admin screens.
final adminServiceProvider = Provider<SupabaseAdminService>((ref) {
  return SupabaseAdminService();
});

