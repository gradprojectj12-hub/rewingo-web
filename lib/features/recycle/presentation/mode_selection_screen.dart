import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import 'session_started_screen.dart';

class ModeSelectionScreen extends StatelessWidget {
  const ModeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final qrData = GoRouterState.of(context).extra as String?;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Mode'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (qrData != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: Card(
                  color: AppTheme.lightGreen.withOpacity(0.3),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: AppTheme.darkGreen),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'QR Code scanned successfully',
                            style: TextStyle(
                              color: AppTheme.darkGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const Text(
              'Choose Your Mode',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Select one mode per session',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.neutralGray,
              ),
            ),
            const SizedBox(height: 48),
            // Recycling Mode
            Card(
              elevation: 4,
              child: InkWell(
                onTap: () => _handleModeSelection(
                  context,
                  ModeType.recycling,
                  qrData ?? '',
                ),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryGreen.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.recycling,
                          size: 40,
                          color: AppTheme.darkGreen,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Recycling Mode',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Recycle materials and earn points',
                              style: TextStyle(
                                color: AppTheme.neutralGray,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 20),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Vending Mode
            Card(
              elevation: 4,
              child: InkWell(
                onTap: () => _handleModeSelection(
                  context,
                  ModeType.vending,
                  qrData ?? '',
                ),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.shopping_bag,
                          size: 40,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Vending Mode',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Redeem points for snacks',
                              style: TextStyle(
                                color: AppTheme.neutralGray,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleModeSelection(
    BuildContext context,
    ModeType modeType,
    String qrData,
  ) {
    context.push(
      '/recycle/session-started',
      extra: {
        'mode': modeType,
        'qrData': qrData,
      },
    );
  }
}

enum ModeType {
  recycling,
  vending,
}
