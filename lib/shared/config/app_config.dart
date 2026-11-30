/// Runtime config for tfg. Values come from `--dart-define`, never from git.
class AppConfig {
  const AppConfig({
    required this.supabaseUrl,
    required this.supabaseAnonKey,
    this.googleWebClientId = '',
  });

  /// Reads compile-time defines from `--dart-define` / `--dart-define-from-file`.
  factory AppConfig.fromEnvironment() {
    return const AppConfig(
      supabaseUrl: String.fromEnvironment('SUPABASE_URL'),
      supabaseAnonKey: String.fromEnvironment('SUPABASE_ANON_KEY'),
      googleWebClientId: String.fromEnvironment('GOOGLE_WEB_CLIENT_ID'),
    );
  }

  final String supabaseUrl;
  final String supabaseAnonKey;

  /// OAuth **Web** client ID from Google Cloud (required for native Google → Supabase).
  final String googleWebClientId;

  /// True when both URL and anon/publishable key are present.
  bool get hasSupabase =>
      supabaseUrl.trim().isNotEmpty && supabaseAnonKey.trim().isNotEmpty;

  bool get hasGoogleSignIn => googleWebClientId.trim().isNotEmpty;
}
