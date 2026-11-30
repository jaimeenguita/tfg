import 'package:material_ui/material_ui.dart';
import 'package:tfg/features/auth/data/auth_repository.dart';
import 'package:tfg/features/games/games.dart';
import 'package:tfg/features/profile/data/profile_repository.dart';
import 'package:tfg/features/profile/domain/profile_summary.dart';
import 'package:tfg/features/profile/presentation/edit_profile_page.dart';
import 'package:tfg/shared/supabase/supabase_bootstrap.dart';

/// Home/profile tab. Loads `profiles` when Auth is active.
class ProfileHomeTab extends StatefulWidget {
  const ProfileHomeTab({super.key});

  @override
  State<ProfileHomeTab> createState() => _ProfileHomeTabState();
}

class _ProfileHomeTabState extends State<ProfileHomeTab> {
  ProfileSummary? _profile;
  Object? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (SupabaseBootstrap.isInitialized &&
        SupabaseBootstrap.client.auth.currentUser != null) {
      _loadProfile();
    }
  }

  Future<void> _loadProfile() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final profile = await ProfileRepository().ensureCurrentProfile();
      if (!mounted) return;
      setState(() => _profile = profile);
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _openEditor() async {
    final profile = _profile;
    if (profile == null) return;
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => EditProfilePage(initial: profile),
      ),
    );
    if (saved == true) await _loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = SupabaseBootstrap.isInitialized
        ? SupabaseBootstrap.client.auth.currentUser
        : null;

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
              if (user == null)
                Text(
                  'Modo UI sin sesión.',
                  style: theme.textTheme.bodyMedium,
                )
              else ...[
                Text(
                  _profile?.displayName.isNotEmpty == true
                      ? _profile!.displayName
                      : (user.email ?? user.id),
                  style: theme.textTheme.titleLarge,
                ),
                if (_profile?.bio?.isNotEmpty == true) ...[
                  const SizedBox(height: 4),
                  Text(_profile!.bio!, style: theme.textTheme.bodyMedium),
                ],
                const SizedBox(height: 4),
                Text(user.email ?? '', style: theme.textTheme.bodyMedium),
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: LinearProgressIndicator(),
                  ),
                if (_error != null)
                  Text(
                    'No se pudo cargar el perfil. ¿Está la tabla profiles?',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: _profile == null ? null : _openEditor,
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Editar perfil'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () async {
                        await AuthRepository().signOut();
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('Cerrar sesión'),
                    ),
                  ],
                ),
                if (_profile?.favouriteGames.isNotEmpty == true) ...[
                  const SizedBox(height: 16),
                  Text('Mis rangos', style: theme.textTheme.titleMedium),
                  ..._profile!.favouriteGames.map(
                    (g) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(g.gameId),
                      subtitle: Text(g.rankLabel),
                    ),
                  ),
                ],
              ],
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
                      subtitle:
                          Text('id: ${game.id} · team ${game.maxTeamSize}'),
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
