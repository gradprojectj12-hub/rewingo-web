import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/user.dart';
import 'admin_providers.dart';
import 'admin_users_screen.dart';
import 'admin_statistics_screen.dart';
import 'admin_login_logs_screen.dart';
import 'admin_feedback_screen.dart';
import 'admin_settings_screen.dart';

final adminDashboardIndexProvider = StateProvider<int>((ref) => 0);

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(adminDashboardIndexProvider);
    final adminService = ref.watch(adminServiceProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: AppTheme.darkGreen,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await adminService.adminLogout();
              if (context.mounted) {
                context.go('/admin/login');
              }
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Row(
        children: [
          // Sidebar Navigation
          NavigationRail(
            selectedIndex: currentIndex,
            onDestinationSelected: (index) {
              ref.read(adminDashboardIndexProvider.notifier).state = index;
            },
            labelType: NavigationRailLabelType.all,
            extended: MediaQuery.of(context).size.width > 800,
            backgroundColor: Colors.white,
            selectedIconTheme: const IconThemeData(
              color: AppTheme.primaryGreen,
            ),
            selectedLabelTextStyle: const TextStyle(
              color: AppTheme.primaryGreen,
              fontWeight: FontWeight.bold,
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: Text('Dashboard'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people_outlined),
                selectedIcon: Icon(Icons.people),
                label: Text('Users'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart),
                label: Text('Statistics'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.login_outlined),
                selectedIcon: Icon(Icons.login),
                label: Text('Login Logs'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.feedback_outlined),
                selectedIcon: Icon(Icons.feedback),
                label: Text('Feedback'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text('Settings'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          // Main Content
          Expanded(
            child: IndexedStack(
              index: currentIndex,
              children: const [
                AdminOverviewScreen(),
                AdminUsersScreen(),
                AdminStatisticsScreen(),
                AdminLoginLogsScreen(),
                AdminFeedbackScreen(),
                AdminSettingsScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AdminOverviewScreen extends ConsumerWidget {
  const AdminOverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adminService = ref.watch(adminServiceProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dashboard Overview',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          
          // Statistics Cards
          FutureBuilder<Map<String, dynamic>>(
            future: adminService.getStatistics(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text('Error: ${snapshot.error}'),
                );
              }

              final stats = snapshot.data ?? {};

              return GridView.count(
                crossAxisCount: MediaQuery.of(context).size.width > 800 ? 4 : 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.5,
                children: [
                  _buildStatCard(
                    context,
                    'Total Users',
                    '${stats['totalUsers'] ?? 0}',
                    Icons.people,
                    AppTheme.primaryGreen,
                  ),
                  _buildStatCard(
                    context,
                    'New Signups',
                    '${stats['newSignups'] ?? 0}',
                    Icons.person_add,
                    Colors.blue,
                  ),
                  _buildStatCard(
                    context,
                    'Total Sessions',
                    '${stats['totalSessions'] ?? 0}',
                    Icons.recycling,
                    AppTheme.darkGreen,
                  ),
                  _buildStatCard(
                    context,
                    'Total Redemptions',
                    '${stats['totalRedemptions'] ?? 0}',
                    Icons.shopping_bag,
                    Colors.orange,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 32),
          
          // Recent Activity Section
          const Text(
            'Recent Activity',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          // Recent Signups
          FutureBuilder<List<User>>(
            future: adminService.getUsersList(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final users = snapshot.data ?? [];
              if (users.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text('No recent signups'),
                  ),
                );
              }

              return Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person_add, color: Colors.blue),
                      title: const Text(
                        'Recent User Signups',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      trailing: Chip(
                        label: Text('${users.length}'),
                        backgroundColor: Colors.blue.withOpacity(0.2),
                      ),
                    ),
                    const Divider(),
                    ...users.take(5).map((user) {
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.primaryGreen.withOpacity(0.2),
                          child: const Icon(
                            Icons.person,
                            color: AppTheme.primaryGreen,
                          ),
                        ),
                        title: Text(user.fullName),
                        subtitle: Text(user.email),
                        trailing: Text(
                          user.createdAt != null
                              ? _formatTime(user.createdAt!)
                              : 'Just now',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.neutralGray,
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: color, size: 32),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.neutralGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
