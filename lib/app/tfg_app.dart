import 'package:material_ui/material_ui.dart';
import 'package:tfg/app/shell/home_shell.dart';
import 'package:tfg/shared/theme/app_theme.dart';

/// Root [MaterialApp] for tfg (module A).
class TfgApp extends StatelessWidget {
  const TfgApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'tfg',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const HomeShell(),
    );
  }
}
