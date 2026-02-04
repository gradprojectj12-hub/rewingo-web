import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/providers/language_provider.dart';
import '../../../models/machine.dart';

class MachineLocationsScreen extends ConsumerWidget {
  const MachineLocationsScreen({super.key});

  // Mock machine data - In production, this would come from an API
  final List<Machine> _machines = const [
    Machine(
      id: '1',
      name: 'Downtown Mall',
      latitude: 24.7136,
      longitude: 46.6753,
      address: 'King Fahd Road, Riyadh',
      status: MachineStatus.working,
      distance: 2.5,
    ),
    Machine(
      id: '2',
      name: 'Al Nakheel Mall',
      latitude: 24.7236,
      longitude: 46.6853,
      address: 'Al Nakheel District, Riyadh',
      status: MachineStatus.working,
      distance: 5.2,
    ),
    Machine(
      id: '3',
      name: 'Riyadh Park',
      latitude: 24.7336,
      longitude: 46.6953,
      address: 'Northern Ring Road, Riyadh',
      status: MachineStatus.maintenance,
      distance: 8.7,
    ),
    Machine(
      id: '4',
      name: 'Granada Center',
      latitude: 24.7436,
      longitude: 46.7053,
      address: 'Granada District, Riyadh',
      status: MachineStatus.working,
      distance: 12.3,
    ),
    Machine(
      id: '5',
      name: 'Al Faisaliah',
      latitude: 24.7536,
      longitude: 46.7153,
      address: 'Olaya Street, Riyadh',
      status: MachineStatus.outOfService,
      distance: 15.8,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(language == AppLanguage.arabic ? 'مواقع الآلات' : 'Machine Locations'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _machines.length,
        itemBuilder: (context, index) {
          final machine = _machines[index];
          return _buildMachineCard(context, language, machine);
        },
      ),
    );
  }

  Widget _buildMachineCard(
    BuildContext context,
    AppLanguage language,
    Machine machine,
  ) {
    Color statusColor;
    IconData statusIcon;
    String statusText;

    switch (machine.status) {
      case MachineStatus.working:
        statusColor = AppTheme.primaryGreen;
        statusIcon = Icons.check_circle;
        statusText = language == AppLanguage.arabic ? 'يعمل' : 'Working';
        break;
      case MachineStatus.maintenance:
        statusColor = Colors.orange;
        statusIcon = Icons.build;
        statusText = language == AppLanguage.arabic ? 'صيانة' : 'Maintenance';
        break;
      case MachineStatus.outOfService:
        statusColor = Colors.red;
        statusIcon = Icons.error;
        statusText = language == AppLanguage.arabic ? 'خارج الخدمة' : 'Out of Service';
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          // In production, this would open maps or show directions
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(machine.name),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${language == AppLanguage.arabic ? 'العنوان' : 'Address'}: ${machine.address}'),
                  const SizedBox(height: 8),
                  if (machine.distance != null)
                    Text(
                      '${language == AppLanguage.arabic ? 'المسافة' : 'Distance'}: ${machine.distance!.toStringAsFixed(1)} km',
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(language == AppLanguage.arabic ? 'إغلاق' : 'Close'),
                ),
              ],
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.location_on,
                  color: statusColor,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      machine.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      machine.address,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.neutralGray,
                      ),
                    ),
                    if (machine.distance != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.navigation,
                            size: 14,
                            color: AppTheme.primaryGreen,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${machine.distance!.toStringAsFixed(1)} km ${language == AppLanguage.arabic ? 'بعيداً' : 'away'}',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.primaryGreen,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          statusIcon,
                          size: 16,
                          color: statusColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          statusText,
                          style: TextStyle(
                            fontSize: 12,
                            color: statusColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
