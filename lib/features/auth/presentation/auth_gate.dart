import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tfg/app/shell/home_shell.dart';
import 'package:tfg/features/auth/data/auth_repository.dart';
import 'package:tfg/features/auth/presentation/config_missing_page.dart';
import 'package:tfg/features/auth/presentation/login_page.dart';
import 'package:tfg/shared/config/app_config.dart';
import 'package:tfg/shared/supabase/supabase_bootstrap.dart';

/// Routes to config missing, login, or the main shell based on Auth state.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key, required this.config});

  final AppConfig config;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _uiOnlyMode = false;
  User? _user;
  StreamSubscription<AuthState>? _subscription;
  AuthRepository? _authRepository;

  @override
  void initState() {
    super.initState();
    if (SupabaseBootstrap.isInitialized) {
      _authRepository = AuthRepository();
      _user = _authRepository!.currentUser;
      _subscription = _authRepository!.onAuthStateChange.listen(
        (data) {
          if (!mounted) return;
          setState(() => _user = data.session?.user);
        },
        onError: (_, _) {},
      );
    }
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.config.hasSupabase && !_uiOnlyMode) {
      return ConfigMissingPage(
        onContinueWithoutBackend: () => setState(() => _uiOnlyMode = true),
      );
    }

    if (_uiOnlyMode || !SupabaseBootstrap.isInitialized) {
      return const HomeShell();
    }

    if (_user == null) {
      return LoginPage(authRepository: _authRepository!);
    }

    return const HomeShell();
  }
}
