import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tfg/shared/auth/google_sign_in_bootstrap.dart';
import 'package:tfg/shared/supabase/supabase_bootstrap.dart';

/// Auth against Supabase (Jaime module A): email/password + Google.
class AuthRepository {
  AuthRepository({SupabaseClient? client})
      : _client = client ?? SupabaseBootstrap.client;

  final SupabaseClient _client;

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

    final googleUser = await GoogleSignInBootstrap.instance.signIn();
    if (googleUser == null) {
      throw const AuthException('Inicio con Google cancelado.');
    }

    final googleAuth = await googleUser.authentication;
    final idToken = googleAuth.idToken;
    final accessToken = googleAuth.accessToken;

    if (idToken == null) {
      throw const AuthException('Google no devolvió un ID token.');
    }
    if (accessToken == null) {
      throw const AuthException('Google no devolvió un access token.');
    }

    return _client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
  }

  Future<void> signOut() async {
    if (GoogleSignInBootstrap.isInitialized) {
      await GoogleSignInBootstrap.instance.signOut();
    }
    await _client.auth.signOut();
  }
}
