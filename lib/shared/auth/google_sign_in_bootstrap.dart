import 'package:google_sign_in/google_sign_in.dart';
import 'package:tfg/shared/config/app_config.dart';

/// Holds a configured [GoogleSignIn] when a Web client ID is present.
abstract final class GoogleSignInBootstrap {
  static GoogleSignIn? _instance;

  static bool get isInitialized => _instance != null;

  static GoogleSignIn get instance {
    final value = _instance;
    if (value == null) {
      throw StateError('GoogleSignIn is not configured.');
    }
    return value;
  }

  static Future<void> init(AppConfig config) async {
    if (!config.hasGoogleSignIn) {
      _instance = null;
      return;
    }

    _instance = GoogleSignIn(
      scopes: const ['email', 'profile'],
      serverClientId: config.googleWebClientId.trim(),
    );
  }
}
