import 'package:material_ui/material_ui.dart';

/// Shown when Supabase env defines are missing.
class ConfigMissingPage extends StatelessWidget {
  const ConfigMissingPage({super.key, required this.onContinueWithoutBackend});

  final VoidCallback onContinueWithoutBackend;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Configuración pendiente', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 12),
              Text(
                'No hay SUPABASE_URL / SUPABASE_ANON_KEY. '
                'Auth real necesita un proyecto Supabase del equipo.',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              Text('Cómo lanzar con keys', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              SelectableText(
                'flutter run \\\n'
                '  --dart-define=SUPABASE_URL=https://xxx.supabase.co \\\n'
                '  --dart-define=SUPABASE_ANON_KEY=tu_anon_key',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontFamily: 'monospace',
                ),
              ),
              const Spacer(),
              FilledButton(
                onPressed: onContinueWithoutBackend,
                child: const Text('Continuar en modo UI (sin Auth)'),
              ),
              const SizedBox(height: 8),
              Text(
                'Útil para Adrián/Jorge mientras llega el backend.',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
