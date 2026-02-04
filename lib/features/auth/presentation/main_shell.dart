import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/providers/language_provider.dart';
import '../../home/presentation/home_screen.dart';
import '../../home/presentation/client_home_screen.dart';
import '../../shop/presentation/shop_screen.dart';
import '../../recycle/presentation/machine_info_screen.dart';
import '../../settings/presentation/settings_screen.dart';
import '../presentation/history_screen.dart';

// Provider to manage tab index
final tabIndexProvider = StateProvider<int>((ref) => 0);

class MainShell extends ConsumerWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(tabIndexProvider);
    final language = ref.watch(languageProvider);

    final screens = [
      ClientHomeScreen(
        onRecycleTap: () => ref.read(tabIndexProvider.notifier).state = 0,
      ),
      const HistoryScreen(),
      const ShopScreen(),
      const MachineInfoScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          ref.read(tabIndexProvider.notifier).state = index;
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: language == AppLanguage.arabic ? 'الرئيسية' : 'Home',
          ),
          NavigationDestination(
            icon: const Icon(Icons.history_outlined),
            selectedIcon: const Icon(Icons.history),
            label: language == AppLanguage.arabic ? 'السجل' : 'History',
          ),
          NavigationDestination(
            icon: const Icon(Icons.shopping_bag_outlined),
            selectedIcon: const Icon(Icons.shopping_bag),
            label: language == AppLanguage.arabic ? 'المنتجات' : 'Products',
          ),
          NavigationDestination(
            icon: const Icon(Icons.info_outline),
            selectedIcon: const Icon(Icons.info),
            label: language == AppLanguage.arabic ? 'المرجع' : 'Reference',
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: language == AppLanguage.arabic ? 'الإعدادات' : 'Settings',
          ),
        ],
      ),
    );
  }
}
