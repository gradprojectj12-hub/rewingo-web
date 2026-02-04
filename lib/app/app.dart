import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/presentation/auth_gate.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/signup_screen.dart';
import '../features/recycle/presentation/qr_scanner_screen.dart';
import '../features/recycle/presentation/mode_selection_screen.dart';
import '../features/recycle/presentation/session_started_screen.dart';
import '../features/recycle/presentation/machine_info_screen.dart';
import '../features/home/presentation/machine_locations_screen.dart';
import '../features/admin/presentation/admin_gate.dart';
import '../features/admin/presentation/admin_login_screen.dart';
import '../features/admin/presentation/admin_dashboard_screen.dart';

class RewingoApp extends StatelessWidget {
  const RewingoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ReWinGo',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: _router,
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    // Auth Gate (root - handles auth state)
    GoRoute(
      path: '/',
      name: 'auth-gate',
      builder: (context, state) => const AuthGate(),
    ),
    // Auth Routes
    GoRoute(
      path: '/auth/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/auth/signup',
      name: 'signup',
      builder: (context, state) => const SignUpScreen(),
    ),
    // Recycle Routes
    GoRoute(
      path: '/recycle/scan',
      name: 'qr-scanner',
      builder: (context, state) => const QRScannerScreen(),
    ),
    GoRoute(
      path: '/recycle/mode-selection',
      name: 'mode-selection',
      builder: (context, state) => const ModeSelectionScreen(),
    ),
    GoRoute(
      path: '/recycle/session-started',
      name: 'session-started',
      builder: (context, state) => const SessionStartedScreen(),
    ),
    GoRoute(
      path: '/recycle/info',
      name: 'machine-info',
      builder: (context, state) => const MachineInfoScreen(),
    ),
    // Machine Locations
    GoRoute(
      path: '/machines/locations',
      name: 'machine-locations',
      builder: (context, state) => const MachineLocationsScreen(),
    ),
    // Admin Routes
    GoRoute(
      path: '/admin',
      name: 'admin-gate',
      builder: (context, state) => const AdminGate(),
    ),
    GoRoute(
      path: '/admin/login',
      name: 'admin-login',
      builder: (context, state) => const AdminLoginScreen(),
    ),
    GoRoute(
      path: '/admin/dashboard',
      name: 'admin-dashboard',
      builder: (context, state) => const AdminDashboardScreen(),
    ),
  ],
);
