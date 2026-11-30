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
}
