import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_provider.dart';

/// Points come from the logged-in user's profile in Supabase.
final pointsProvider = FutureProvider<int>((ref) async {
  final user = await ref.watch(currentUserProvider.future);
  return user?.points ?? 120;
});
