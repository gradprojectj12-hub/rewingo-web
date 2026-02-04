import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import 'admin_providers.dart';

class AdminStatisticsScreen extends ConsumerWidget {
  const AdminStatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adminService = ref.watch(adminServiceProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Statistics & Analytics',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          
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

              return Column(
                children: [
                  // Main Statistics Grid
                  GridView.count(
                    crossAxisCount: MediaQuery.of(context).size.width > 800 ? 3 : 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.2,
                    children: [
                      _buildStatCard(
                        'Total Users',
                        '${stats['totalUsers'] ?? 0}',
                        Icons.people,
                        AppTheme.primaryGreen,
                      ),
                      _buildStatCard(
                        'New Signups Today',
                        '${stats['newSignupsToday'] ?? 0}',
                        Icons.person_add,
                        Colors.blue,
                      ),
                      _buildStatCard(
                        'Total Sessions',
                        '${stats['totalSessions'] ?? 0}',
                        Icons.recycling,
                        AppTheme.darkGreen,
                      ),
                      _buildStatCard(
                        'Total Redemptions',
                        '${stats['totalRedemptions'] ?? 0}',
                        Icons.shopping_bag,
                        Colors.orange,
                      ),
                      _buildStatCard(
                        'Points Earned',
                        '${stats['totalPointsEarned'] ?? 0}',
                        Icons.trending_up,
                        Colors.green,
                      ),
                      _buildStatCard(
                        'Points Spent',
                        '${stats['totalPointsSpent'] ?? 0}',
                        Icons.trending_down,
                        Colors.red,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  // Points Summary Card
                  Card(
                    color: AppTheme.primaryGreen.withOpacity(0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Points Summary',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildPointsItem(
                                'Total Earned',
                                '${stats['totalPointsEarned'] ?? 0}',
                                Colors.green,
                              ),
                              _buildPointsItem(
                                'Total Spent',
                                '${stats['totalPointsSpent'] ?? 0}',
                                Colors.red,
                              ),
                              _buildPointsItem(
                                'In Circulation',
                                '${stats['totalPointsInCirculation'] ?? 0}',
                                AppTheme.primaryGreen,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.neutralGray,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPointsItem(String label, String value, Color color) {
    return Column(
      children: [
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
          label,
          style: TextStyle(
            fontSize: 14,
            color: AppTheme.neutralGray,
          ),
        ),
      ],
    );
  }
}
