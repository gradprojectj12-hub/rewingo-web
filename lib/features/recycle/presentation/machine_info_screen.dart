import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/providers/language_provider.dart';

class MachineInfoScreen extends ConsumerWidget {
  const MachineInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(language == AppLanguage.arabic ? 'دليل استخدام الآلة' : 'Machine Usage Guide'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Icon(
                  Icons.info_outline,
                  size: 64,
                  color: AppTheme.primaryGreen,
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  language == AppLanguage.arabic
                      ? 'دليل استخدام الآلة'
                      : 'Machine Usage Guide',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),

              // Instructions
              _buildSection(
                context,
                language,
                icon: Icons.qr_code_scanner,
                title: language == AppLanguage.arabic ? 'الخطوة 1: امسح رمز QR' : 'Step 1: Scan QR Code',
                content: language == AppLanguage.arabic
                    ? 'افتح التطبيق وامسح رمز QR الموجود على شاشة الآلة الذكية'
                    : 'Open the app and scan the QR code displayed on the smart machine screen',
              ),
              const SizedBox(height: 24),

              _buildSection(
                context,
                language,
                icon: Icons.touch_app,
                title: language == AppLanguage.arabic ? 'الخطوة 2: اختر العملية' : 'Step 2: Select Operation',
                content: language == AppLanguage.arabic
                    ? 'اختر العملية المطلوبة على شاشة الآلة الذكية (إعادة التدوير أو الشراء)'
                    : 'Select your desired operation on the smart machine screen (Recycling or Shopping)',
              ),
              const SizedBox(height: 24),

              _buildSection(
                context,
                language,
                icon: Icons.recycling,
                title: language == AppLanguage.arabic ? 'الخطوة 3: ابدأ الجلسة' : 'Step 3: Start Session',
                content: language == AppLanguage.arabic
                    ? 'اتبع التعليمات على شاشة الآلة لإيداع المواد وإكمال العملية'
                    : 'Follow the instructions on the machine screen to deposit materials and complete the operation',
              ),
              const SizedBox(height: 32),

              // Recycling Section
              Card(
                color: AppTheme.primaryGreen.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.recycling,
                            color: AppTheme.darkGreen,
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            language == AppLanguage.arabic ? 'إعادة التدوير' : 'Recycling',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.darkGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        language == AppLanguage.arabic
                            ? 'ضع المواد القابلة لإعادة التدوير في الآلة لكسب النقاط'
                            : 'Deposit recyclable materials in the machine to earn points',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.neutralGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Vending Section
              Card(
                color: Colors.orange.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.shopping_bag,
                            color: Colors.orange.shade700,
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            language == AppLanguage.arabic ? 'الشراء' : 'Vending',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        language == AppLanguage.arabic
                            ? 'استخدم نقاطك لشراء منتجات صحية من الآلة'
                            : 'Use your points to purchase healthy products from the machine',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.neutralGray,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        language == AppLanguage.arabic
                            ? 'اختر المنتج المطلوب على شاشة الآلة واستخدم النقاط للشراء'
                            : 'Select your desired product on the machine screen and use points to purchase',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.neutralGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Points Information
              Card(
                color: AppTheme.primaryGreen.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.stars,
                            color: AppTheme.darkGreen,
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            language == AppLanguage.arabic ? 'نقاط المواد' : 'Points per Item',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.darkGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildPointsRow(
                        context,
                        language,
                        icon: Icons.water_drop,
                        item: language == AppLanguage.arabic ? 'زجاجة صغيرة' : 'Small Bottle',
                        points: 4,
                      ),
                      const SizedBox(height: 16),
                      _buildPointsRow(
                        context,
                        language,
                        icon: Icons.water_drop,
                        item: language == AppLanguage.arabic ? 'زجاجة كبيرة' : 'Large Bottle',
                        points: 8,
                      ),
                      const SizedBox(height: 16),
                      _buildPointsRow(
                        context,
                        language,
                        icon: Icons.inventory_2,
                        item: language == AppLanguage.arabic ? 'علبة' : 'Can',
                        points: 10,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Tips
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.lightbulb_outline,
                            color: Colors.amber,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            language == AppLanguage.arabic ? 'نصائح مهمة' : 'Important Tips',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildTip(
                        language,
                        language == AppLanguage.arabic
                            ? 'تأكد من أن المواد نظيفة وجافة قبل الإيداع'
                            : 'Make sure materials are clean and dry before depositing',
                      ),
                      const SizedBox(height: 12),
                      _buildTip(
                        language,
                        language == AppLanguage.arabic
                            ? 'النقاط تُضاف تلقائياً إلى حسابك بعد إكمال العملية'
                            : 'Points are automatically added to your account after completing the operation',
                      ),
                      const SizedBox(height: 12),
                      _buildTip(
                        language,
                        language == AppLanguage.arabic
                            ? 'يمكنك استخدام النقاط لشراء منتجات صحية من المتجر'
                            : 'You can use points to purchase healthy products from the shop',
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

  Widget _buildSection(
    BuildContext context,
    AppLanguage language, {
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: AppTheme.darkGreen,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    content,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.neutralGray,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPointsRow(
    BuildContext context,
    AppLanguage language, {
    required IconData icon,
    required String item,
    required int points,
  }) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.darkGreen),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            item,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.primaryGreen,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$points ${language == AppLanguage.arabic ? 'نقطة' : 'points'}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTip(AppLanguage language, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 6),
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: AppTheme.primaryGreen,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.neutralGray,
            ),
          ),
        ),
      ],
    );
  }
}
