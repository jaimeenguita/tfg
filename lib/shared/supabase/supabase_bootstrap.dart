import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tfg/shared/config/app_config.dart';

/// Initializes Supabase only when [AppConfig.hasSupabase] is true.
abstract final class SupabaseBootstrap {
  static bool _initialized = false;

  static bool get isInitialized => _initialized;

  static Future<void> init(AppConfig config) async {
    if (!config.hasSupabase) {
      _initialized = false;
      return;
    }

    await Supabase.initialize(
      url: config.supabaseUrl,
      // Current supabase_flutter prefers publishableKey; anon key still works.
      publishableKey: config.supabaseAnonKey,
    );
    _initialized = true;
  }

  /// Shared client. Throws if Supabase was not initialized.
  static SupabaseClient get client {
    if (!_initialized) {
      throw StateError(
        'Supabase is not initialized. Pass SUPABASE_URL and SUPABASE_ANON_KEY.',
      );
    }
    return Supabase.instance.client;
  }
}
