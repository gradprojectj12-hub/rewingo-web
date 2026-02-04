import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/providers/language_provider.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(language == AppLanguage.arabic ? 'سجل النشاط' : 'Activity History'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildActivityItem(
            context,
            language,
            icon: Icons.recycling,
            title: language == AppLanguage.arabic ? 'جلسة إعادة التدوير' : 'Recycling Session',
            subtitle: language == AppLanguage.arabic ? 'كسبت 50 نقطة' : 'Earned 50 points',
            time: language == AppLanguage.arabic ? 'منذ ساعتين' : '2 hours ago',
            color: AppTheme.primaryGreen,
          ),
          const Divider(),
          _buildActivityItem(
            context,
            language,
            icon: Icons.shopping_bag,
            title: language == AppLanguage.arabic ? 'استبدال وجبة خفيفة' : 'Redeemed Snack',
            subtitle: language == AppLanguage.arabic ? 'أنفقت 30 نقطة' : 'Spent 30 points',
            time: language == AppLanguage.arabic ? 'منذ يوم' : '1 day ago',
            color: Colors.orange,
          ),
          const Divider(),
          _buildActivityItem(
            context,
            language,
            icon: Icons.recycling,
            title: language == AppLanguage.arabic ? 'جلسة إعادة التدوير' : 'Recycling Session',
            subtitle: language == AppLanguage.arabic ? 'كسبت 40 نقطة' : 'Earned 40 points',
            time: language == AppLanguage.arabic ? 'منذ 3 أيام' : '3 days ago',
            color: AppTheme.primaryGreen,
          ),
          const Divider(),
          _buildActivityItem(
            context,
            language,
            icon: Icons.shopping_bag,
            title: language == AppLanguage.arabic ? 'استبدال وجبة خفيفة' : 'Redeemed Snack',
            subtitle: language == AppLanguage.arabic ? 'أنفقت 25 نقطة' : 'Spent 25 points',
            time: language == AppLanguage.arabic ? 'منذ أسبوع' : '1 week ago',
            color: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(
    BuildContext context,
    AppLanguage language, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
    required Color color,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.2),
        child: Icon(icon, color: color, size: 24),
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
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
    );
  }
}
