import 'game.dart';

/// Source of supported games. The local seed implements it now;
/// a Supabase implementation will replace it in P1 without API changes.
abstract interface class GamesRepository {
  Future<List<Game>> getGames();

  Future<Game?> getById(String id);
}
