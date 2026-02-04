import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/user.dart';
import 'admin_providers.dart';

final adminUsersRefreshProvider = StateProvider<int>((ref) => 0);

class AdminUsersScreen extends ConsumerWidget {
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adminService = ref.watch(adminServiceProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'User Management',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(adminUsersRefreshProvider.notifier).state++;
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Refresh'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryGreen,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Users List
          Consumer(
            builder: (context, ref, _) {
              ref.watch(adminUsersRefreshProvider);
              return FutureBuilder<List<User>>(
                future: adminService.getUsersList(),
                builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text('Error: ${snapshot.error}'),
                );
              }

              final users = snapshot.data ?? [];

              if (users.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(
                      child: Text('No users found'),
                    ),
                  ),
                );
              }

              return Card(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          const Icon(Icons.people, color: AppTheme.primaryGreen),
                          const SizedBox(width: 8),
                          Text(
                            'Total Users: ${users.length}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];
                        final isNew = user.createdAt != null &&
                            DateTime.now()
                                .difference(user.createdAt!)
                                .inDays < 1;

                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor:
                                AppTheme.primaryGreen.withOpacity(0.2),
                            child: user.profilePictureUrl != null
                                ? ClipOval(
                                    child: Image.network(
                                      user.profilePictureUrl!,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          const Icon(Icons.person),
                                    ),
                                  )
                                : const Icon(
                                    Icons.person,
                                    color: AppTheme.primaryGreen,
                                  ),
                          ),
                          title: Text(
                            user.fullName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(user.email),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Chip(
                                    label: Text('${user.points} points'),
                                    backgroundColor:
                                        AppTheme.primaryGreen.withOpacity(0.2),
                                    labelStyle: const TextStyle(fontSize: 12),
                                    padding: EdgeInsets.zero,
                                  ),
                                  if (isNew) ...[
                                    const SizedBox(width: 8),
                                    Chip(
                                      label: const Text('NEW'),
                                      backgroundColor: Colors.blue.withOpacity(0.2),
                                      labelStyle: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                          trailing: PopupMenuButton(
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                child: const Row(
                                  children: [
                                    Icon(Icons.edit, size: 20),
                                    SizedBox(width: 8),
                                    Text('Edit Points'),
                                  ],
                                ),
                                onTap: () => _showEditPointsDialog(
                                  context,
                                  ref,
                                  user,
                                ),
                              ),
                              PopupMenuItem(
                                child: const Row(
                                  children: [
                                    Icon(Icons.delete, size: 20, color: Colors.red),
                                    SizedBox(width: 8),
                                    Text('Delete User', style: TextStyle(color: Colors.red)),
                                  ],
                                ),
                                onTap: () => _showDeleteUserDialog(
                                  context,
                                  ref,
                                  user,
                                ),
                              ),
                            ],
                          ),
                          isThreeLine: true,
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          );
            },
          ),
        ],
      ),
    );
  }

  void _showEditPointsDialog(
    BuildContext context,
    WidgetRef ref,
    User user,
  ) {
    final pointsController = TextEditingController(text: user.points.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Points for ${user.fullName}'),
        content: TextField(
          controller: pointsController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Points',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final newPoints = int.tryParse(pointsController.text) ?? user.points;
              final adminService = ref.read(adminServiceProvider);
              
              try {
                await adminService.updateUserPoints(user.id, newPoints);
                if (context.mounted) {
                  ref.read(adminUsersRefreshProvider.notifier).state++;
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Points updated successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteUserDialog(
    BuildContext context,
    WidgetRef ref,
    User user,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete User'),
        content: Text('Are you sure you want to delete ${user.fullName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final adminService = ref.read(adminServiceProvider);
              
              try {
                await adminService.deleteUser(user.id);
                if (context.mounted) {
                  ref.read(adminUsersRefreshProvider.notifier).state++;
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('User deleted successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
