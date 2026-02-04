import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../supabase_config.dart';

class SupabaseInitializer {
  static Future<void> initialize() async {
    if (!SupabaseConfig.isConfigured) {
      if (kDebugMode) {
        debugPrint('⚠️ Supabase not configured. Add URL and anon key in lib/supabase_config.dart');
      }
      return;
    }

    try {
      await Supabase.initialize(
        url: SupabaseConfig.url,
        anonKey: SupabaseConfig.anonKey,
      );
      if (kDebugMode) {
        debugPrint('✅ Supabase initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('⚠️ Supabase init failed: $e');
      }
    }
  }
}
