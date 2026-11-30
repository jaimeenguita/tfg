import 'package:material_ui/material_ui.dart';
import 'package:tfg/features/games/games.dart';

/// Temporary home/profile tab until Auth + full profile (Jaime P0.3–P0.5).
class ProfileHomeTab extends StatelessWidget {
  const ProfileHomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FutureBuilder<List<Game>>(
      future: const LocalGamesRepository().getGames(),
      builder: (context, snapshot) {
        final games = snapshot.data ?? const <Game>[];

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text('tfg', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                'Perfil e inicio (Jaime). Auth y edición llegan en P0.3–P0.5.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Text('Juegos soportados', style: theme.textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(
                'Catálogo de Jorge (ids congelados).',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              if (snapshot.connectionState == ConnectionState.waiting)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                ...games.map(
                  (game) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      title: Text(game.name),
                      subtitle: Text('id: ${game.id} · team ${game.maxTeamSize}'),
                      trailing: Text(game.shortName),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
