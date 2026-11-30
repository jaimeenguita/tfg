import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tfg/shared/auth/google_sign_in_bootstrap.dart';
import 'package:tfg/shared/supabase/supabase_bootstrap.dart';

/// Auth against Supabase (Jaime module A): email/password + Google.
class AuthRepository {
  AuthRepository({SupabaseClient? client})
      : _client = client ?? SupabaseBootstrap.client;

  final SupabaseClient _client;

  static const _googleScopes = ['email', 'profile'];

  User? get currentUser => _client.auth.currentUser;

  Stream<AuthState> get onAuthStateChange => _client.auth.onAuthStateChange;

  bool get isGoogleConfigured => GoogleSignInBootstrap.isInitialized;

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) {
    return _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) {
    return _client.auth.signUp(email: email, password: password);
  }

  /// Native Google Sign-In → Supabase session via ID token.
  Future<AuthResponse> signInWithGoogle() async {
    if (!GoogleSignInBootstrap.isInitialized) {
      throw const AuthException(
        'Google Sign-In no configurado. Añade GOOGLE_WEB_CLIENT_ID '
        'a dart_defines.json (ver lib/features/auth/README.md).',
      );
    }

    final googleUser = await GoogleSignIn.instance.authenticate();
    final idToken = googleUser.authentication.idToken;
    if (idToken == null) {
      throw const AuthException('Google no devolvió un ID token.');
    }

    final authorization =
        await googleUser.authorizationClient.authorizationForScopes(
              _googleScopes,
            ) ??
            await googleUser.authorizationClient.authorizeScopes(_googleScopes);

    return _client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: authorization.accessToken,
    );
  }

  Future<void> signOut() async {
    if (GoogleSignInBootstrap.isInitialized) {
      await GoogleSignIn.instance.signOut();
    }
    await _client.auth.signOut();
  }
}
