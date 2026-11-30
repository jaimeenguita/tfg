import 'package:material_ui/material_ui.dart';
import 'package:tfg/app/tfg_app.dart';
import 'package:tfg/shared/auth/google_sign_in_bootstrap.dart';
import 'package:tfg/shared/config/app_config.dart';
import 'package:tfg/shared/supabase/supabase_bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final config = AppConfig.fromEnvironment();
  await SupabaseBootstrap.init(config);
  await GoogleSignInBootstrap.init(config);

  runApp(TfgApp(config: config));
}
