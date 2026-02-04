import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/auth_provider.dart';
import '../../../core/providers/points_provider.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/theme/app_theme.dart';

class HomeScreen extends ConsumerWidget {
  final VoidCallback? onRecycleTap;
  
  const HomeScreen({
    super.key,
    this.onRecycleTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);
    final pointsAsync = ref.watch(pointsProvider);
    final language = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ReWinGo'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              userAsync.when(
                data: (user) => Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        language == AppLanguage.arabic ? 'مرحباً بعودتك،' : 'Welcome back,',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppTheme.neutralGray,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.firstName ?? 'User',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                loading: () => const SizedBox(
                  height: 60,
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (_, __) => const Text('Welcome'),
              ),
              
              // Points Balance Card
              pointsAsync.when(
                data: (points) => Card(
                  color: AppTheme.primaryGreen,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          language == AppLanguage.arabic ? 'رصيد نقاطك' : 'Your Points Balance',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$points',
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          language == AppLanguage.arabic ? 'نقطة' : 'points',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                loading: () => const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
                error: (_, __) => const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Text('Error loading points'),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Quick Actions
              Text(
                language == AppLanguage.arabic ? 'الإجراءات السريعة' : 'Quick Actions',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: Card(
                  child: InkWell(
                    onTap: onRecycleTap ?? () {
                      context.push('/recycle/scan');
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.qr_code_scanner,
                            size: 48,
                            color: AppTheme.primaryGreen,
                          ),
                          const SizedBox(width: 16),
                          Text(
                            language == AppLanguage.arabic ? 'امسح رمز QR' : 'Scan QR Code',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: Card(
                  child: InkWell(
                    onTap: () {
                      context.push('/machines/locations');
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 48,
                            color: AppTheme.darkGreen,
                          ),
                          const SizedBox(width: 16),
                          Text(
                            language == AppLanguage.arabic ? 'مواقع الآلات' : 'Find Machines',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Recent Activity
              Text(
                language == AppLanguage.arabic ? 'النشاط الأخير' : 'Recent Activity',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildActivityItem(
                        icon: Icons.recycling,
                        title: 'Recycling Session',
                        subtitle: 'Earned 50 points',
                        time: '2 hours ago',
                        color: AppTheme.primaryGreen,
                      ),
                      const Divider(),
                      _buildActivityItem(
                        icon: Icons.shopping_bag,
                        title: 'Redeemed Snack',
                        subtitle: 'Spent 30 points',
                        time: '1 day ago',
                        color: Colors.orange,
                      ),
                      const Divider(),
                      _buildActivityItem(
                        icon: Icons.recycling,
                        title: 'Recycling Session',
                        subtitle: 'Earned 40 points',
                        time: '3 days ago',
                        color: AppTheme.primaryGreen,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
    required Color color,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.2),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(subtitle),
      trailing: Text(
        time,
        style: TextStyle(
          fontSize: 12,
          color: AppTheme.neutralGray,
        ),
      ),
      contentPadding: EdgeInsets.zero,
    );
  }
}
