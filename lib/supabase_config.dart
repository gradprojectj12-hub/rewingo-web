/// Supabase configuration - REPLACE with your project credentials
/// Get these from: https://supabase.com/dashboard → Your Project → Settings → API
class SupabaseConfig {
  // TODO: Replace with your Supabase project URL and anon key
  static const String url = 'YOUR_SUPABASE_URL';
  static const String anonKey = 'YOUR_SUPABASE_ANON_KEY';

  static bool get isConfigured =>
      url.isNotEmpty &&
      url != 'YOUR_SUPABASE_URL' &&
      anonKey.isNotEmpty &&
      anonKey != 'YOUR_SUPABASE_ANON_KEY';
}
