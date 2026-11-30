import 'package:google_sign_in/google_sign_in.dart';
import 'package:tfg/shared/config/app_config.dart';

/// Initializes [GoogleSignIn] once when a Web client ID is configured.
abstract final class GoogleSignInBootstrap {
  static bool _initialized = false;

  static bool get isInitialized => _initialized;

  static Future<void> init(AppConfig config) async {
    if (!config.hasGoogleSignIn) {
      _initialized = false;
      return;
    }

    await GoogleSignIn.instance.initialize(
      serverClientId: config.googleWebClientId.trim(),
    );
    _initialized = true;
  }
}
