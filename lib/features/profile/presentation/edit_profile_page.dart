import 'package:material_ui/material_ui.dart';
import 'package:tfg/features/games/games.dart';
import 'package:tfg/features/profile/data/profile_repository.dart';
import 'package:tfg/features/profile/domain/favourite_game.dart';
import 'package:tfg/features/profile/domain/profile_summary.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({
    super.key,
    required this.initial,
    this.repository,
  });

  final ProfileSummary initial;
  final ProfileRepository? repository;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late final ProfileRepository _repository;
  late final TextEditingController _nameController;
  late final TextEditingController _bioController;
  late final TextEditingController _rankController;
  String? _selectedGameId;
  late List<FavouriteGame> _favourites;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? ProfileRepository();
    _nameController = TextEditingController(text: widget.initial.displayName);
    _bioController = TextEditingController(text: widget.initial.bio ?? '');
    _rankController = TextEditingController();
    _favourites = List.of(widget.initial.favouriteGames);
    _selectedGameId = GameIds.lol;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _rankController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('El nombre no puede estar vacío')),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      await _repository.updateCurrent(
        displayName: name,
        bio: _bioController.text,
        favouriteGames: _favourites,
      );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo guardar el perfil')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _addFavourite() {
    final gameId = _selectedGameId;
    final rank = _rankController.text.trim();
    if (gameId == null || rank.isEmpty) return;
    setState(() {
      _favourites.removeWhere((g) => g.gameId == gameId);
      _favourites.add(FavouriteGame(gameId: gameId, rankLabel: rank));
      _rankController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar perfil')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Nombre visible',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _bioController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Bio',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          Text('Juegos favoritos', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ..._favourites.map(
            (game) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(game.gameId),
              subtitle: Text(game.rankLabel),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => setState(
                  () => _favourites.removeWhere((g) => g.gameId == game.gameId),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          DropdownMenu<String>(
            initialSelection: _selectedGameId,
            label: const Text('Juego'),
            dropdownMenuEntries: GameIds.all
                .map((id) => DropdownMenuEntry(value: id, label: id))
                .toList(),
            onSelected: (value) => setState(() => _selectedGameId = value),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _rankController,
            decoration: const InputDecoration(
              labelText: 'Rango (manual)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _addFavourite,
            child: const Text('Añadir juego'),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
