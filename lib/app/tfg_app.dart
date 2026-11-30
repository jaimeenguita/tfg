import 'package:material_ui/material_ui.dart';
import 'package:tfg/features/auth/presentation/auth_gate.dart';
import 'package:tfg/shared/config/app_config.dart';
import 'package:tfg/shared/theme/app_theme.dart';

/// Root [MaterialApp] for tfg (module A).
class TfgApp extends StatelessWidget {
  const TfgApp({super.key, required this.config});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'tfg',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: AuthGate(config: config),
    );
  }
}
