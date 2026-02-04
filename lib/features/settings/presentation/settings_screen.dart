import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/auth_provider.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/theme/app_theme.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _handleLogout(BuildContext context, WidgetRef ref) async {
    final authService = ref.read(supabaseAuthServiceProvider);
    await authService.signOut();
    
    // Force refresh auth state
    ref.invalidate(authStateProvider);
    ref.invalidate(currentUserProvider);
    
    if (context.mounted) {
      // Navigate to auth gate
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Info Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: userAsync.when(
                    data: (user) {
                      if (user == null) {
                        return const Text('No user data');
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: AppTheme.primaryGreen,
                                child: Text(
                                  user.firstName[0].toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user.fullName,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      user.email,
                                      style: TextStyle(
                                        color: AppTheme.neutralGray,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Divider(),
                          const SizedBox(height: 8),
                          _buildInfoRow('First Name', user.firstName),
                          const SizedBox(height: 8),
                          _buildInfoRow('Last Name', user.lastName),
                          const SizedBox(height: 8),
                          _buildInfoRow('Age', user.age.toString()),
                          const SizedBox(height: 8),
                          _buildInfoRow('Email', user.email),
                        ],
                      );
                    },
                    loading: () => const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    error: (error, stack) => Text('Error: $error'),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Language Section
              const Text(
                'Language',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Consumer(
                  builder: (context, ref, child) {
                    final currentLanguage = ref.watch(languageProvider);
                    return Column(
                      children: [
                        RadioListTile<AppLanguage>(
                          title: const Row(
                            children: [
                              Text('English'),
                              SizedBox(width: 8),
                              Text('🇬🇧', style: TextStyle(fontSize: 20)),
                            ],
                          ),
                          value: AppLanguage.english,
                          groupValue: currentLanguage,
                          onChanged: (value) {
                            if (value != null) {
                              ref.read(languageProvider.notifier).setLanguage(value);
                            }
                          },
                        ),
                        const Divider(height: 1),
                        RadioListTile<AppLanguage>(
                          title: const Row(
                            children: [
                              Text('العربية'),
                              SizedBox(width: 8),
                              Text('🇸🇦', style: TextStyle(fontSize: 20)),
                            ],
                          ),
                          value: AppLanguage.arabic,
                          groupValue: currentLanguage,
                          onChanged: (value) {
                            if (value != null) {
                              ref.read(languageProvider.notifier).setLanguage(value);
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Actions Section
              const Text(
                'Account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.edit),
                      title: const Text('Edit Profile'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 20),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Edit Profile feature coming soon'),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.logout, color: Colors.red),
                      title: const Text(
                        'Logout',
                        style: TextStyle(color: Colors.red),
                      ),
                      onTap: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Logout'),
                            content: const Text('Are you sure you want to logout?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(false),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(true),
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.red,
                                ),
                                child: const Text('Logout'),
                              ),
                            ],
                          ),
                        );
                        
                        if (confirm == true) {
                          await _handleLogout(context, ref);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: TextStyle(
              color: AppTheme.neutralGray,
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
