import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/providers/points_provider.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/snack.dart';

class ShopScreen extends ConsumerStatefulWidget {
  const ShopScreen({super.key});

  @override
  ConsumerState<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends ConsumerState<ShopScreen> {
  // Healthy products catalog with images
  final List<Snack> _snacks = [
    Snack(
      id: '1',
      name: 'Protein Bar',
      pointsCost: 40,
      imageUrl: 'https://images.unsplash.com/photo-1606312619070-d48f4f377e49?w=400',
    ),
    Snack(
      id: '2',
      name: 'Balance Chips',
      pointsCost: 35,
      imageUrl: 'https://images.unsplash.com/photo-1599490659213-e2b9527bd087?w=400',
    ),
    Snack(
      id: '3',
      name: 'Forno Chips',
      pointsCost: 35,
      imageUrl: 'https://images.unsplash.com/photo-1625246333195-78d9c38ad449?w=400',
    ),
    Snack(
      id: '4',
      name: 'Dark Chocolate',
      pointsCost: 45,
      imageUrl: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=400',
    ),
  ];

  // Product-specific icons as fallback
  IconData _getProductIcon(String name) {
    if (name.toLowerCase().contains('protein')) {
      return Icons.fitness_center;
    } else if (name.toLowerCase().contains('chips')) {
      return Icons.fastfood;
    } else if (name.toLowerCase().contains('chocolate')) {
      return Icons.cake;
    }
    return Icons.restaurant;
  }

  Color _getProductColor(String name) {
    if (name.toLowerCase().contains('protein')) {
      return Colors.orange.shade300;
    } else if (name.toLowerCase().contains('balance')) {
      return Colors.green.shade300;
    } else if (name.toLowerCase().contains('forno')) {
      return Colors.amber.shade300;
    } else if (name.toLowerCase().contains('chocolate')) {
      return Colors.brown.shade300;
    }
    return AppTheme.lightNeutral;
  }

  Future<void> _handleRedeem(
    Snack snack,
    int currentPoints, {
    required AppLanguage language,
  }) async {
    // Public/demo behavior: do NOT deduct points.
    // Just show the price so customers can browse and give feedback.
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(language == AppLanguage.arabic ? 'المنتج' : 'Product'),
        content: Text(
          language == AppLanguage.arabic
              ? 'سعر المنتج: ${snack.pointsCost} نقطة'
              : 'Product cost: ${snack.pointsCost} points',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(language == AppLanguage.arabic ? 'حسناً' : 'OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pointsAsync = ref.watch(pointsProvider);
    final language = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(language == AppLanguage.arabic ? 'المنتجات' : 'Products'),
      ),
      body: Column(
        children: [
          // Points display
          pointsAsync.when(
            data: (points) => Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: AppTheme.primaryGreen,
              child: Column(
                children: [
                  Text(
                    language == AppLanguage.arabic ? 'نقاطك' : 'Your Points',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    '$points',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const SizedBox(height: 80),
          ),
          
          // Snack catalog
          Expanded(
            child: pointsAsync.when(
              data: (points) => GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _snacks.length,
                itemBuilder: (context, index) {
                  final snack = _snacks[index];
                  final canAfford = points >= snack.pointsCost;
                  
                  return Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Smaller image area (doesn't take the whole card)
                          SizedBox(
                            height: 110,
                            width: double.infinity,
                            child: Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: _getProductColor(snack.name),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: snack.imageUrl.isNotEmpty
                                      ? ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: CachedNetworkImage(
                                            imageUrl: snack.imageUrl,
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) => Container(
                                              color: _getProductColor(snack.name),
                                              child: const Center(
                                                child: SizedBox(
                                                  height: 18,
                                                  width: 18,
                                                  child: CircularProgressIndicator(strokeWidth: 2),
                                                ),
                                              ),
                                            ),
                                            errorWidget: (context, url, error) => Center(
                                              child: Icon(
                                                _getProductIcon(snack.name),
                                                size: 42,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        )
                                      : Center(
                                          child: Icon(
                                            _getProductIcon(snack.name),
                                            size: 42,
                                            color: Colors.white,
                                          ),
                                        ),
                                ),
                                // Price badge (show only points price)
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.65),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      '${snack.pointsCost} pts',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            snack.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => _handleRedeem(
                                snack,
                                points,
                                language: language,
                              ),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                backgroundColor: AppTheme.primaryGreen,
                              ),
                              child: Text(
                                language == AppLanguage.arabic ? 'عرض' : 'View',
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) => const Center(child: Text('Error loading shop')),
            ),
          ),
        ],
      ),
    );
  }
}
