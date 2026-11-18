import '../domain/game.dart';
import '../domain/games_repository.dart';
import 'seed_games.dart';

/// In-memory [GamesRepository] backed by [seedGames].
class LocalGamesRepository implements GamesRepository {
  const LocalGamesRepository();

  @override
  Future<List<Game>> getGames() async =>
      seedGames.where((game) => game.active).toList(growable: false);

  @override
  Future<Game?> getById(String id) async {
    for (final game in seedGames) {
      if (game.id == id) return game;
    }
    return null;
  }
}
