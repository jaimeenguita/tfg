import 'package:material_ui/material_ui.dart';

/// Temporary screen while Adrián / Jorge land their features.
class FeaturePlaceholder extends StatelessWidget {
  const FeaturePlaceholder({
    super.key,
    required this.title,
    required this.owner,
    required this.description,
    required this.icon,
  });

  final String title;
  final String owner;
  final String description;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text('Módulo de $owner', style: theme.textTheme.bodyMedium),
            const Spacer(),
            Center(
              child: Column(
                children: [
                  Icon(icon, size: 72, color: theme.colorScheme.primary),
                  const SizedBox(height: 16),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
