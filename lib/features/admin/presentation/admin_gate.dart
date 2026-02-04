import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../supabase_config.dart';
import '../../auth/presentation/auth_gate.dart';
import 'admin_providers.dart';
import 'admin_login_screen.dart';
import 'admin_dashboard_screen.dart';

class AdminGate extends ConsumerWidget {
  const AdminGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!SupabaseConfig.isConfigured) {
      return const SupabaseSetupScreen();
    }
    final adminService = ref.watch(adminServiceProvider);
    final isLoggedIn = adminService.isAdminLoggedIn;

    if (isLoggedIn) {
      return const AdminDashboardScreen();
    } else {
      return const AdminLoginScreen();
    }
  }
}
