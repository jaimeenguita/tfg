import 'package:flutter_test/flutter_test.dart';
import 'package:tfg/shared/config/app_config.dart';

void main() {
  test('hasSupabase is false when values are empty', () {
    const config = AppConfig(supabaseUrl: '', supabaseAnonKey: '');
    expect(config.hasSupabase, isFalse);
  });

  test('hasSupabase is true when both values are set', () {
    const config = AppConfig(
      supabaseUrl: 'https://example.supabase.co',
      supabaseAnonKey: 'anon-key',
    );
    expect(config.hasSupabase, isTrue);
  });

  test('hasGoogleSignIn follows web client id', () {
    const missing = AppConfig(
      supabaseUrl: 'https://example.supabase.co',
      supabaseAnonKey: 'anon-key',
    );
    const ready = AppConfig(
      supabaseUrl: 'https://example.supabase.co',
      supabaseAnonKey: 'anon-key',
      googleWebClientId: '123.apps.googleusercontent.com',
    );
    expect(missing.hasGoogleSignIn, isFalse);
    expect(ready.hasGoogleSignIn, isTrue);
  });
}
