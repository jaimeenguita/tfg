/// A game supported by the app. Mirrors the `games` table.
///
/// Ids are frozen (see `game_ids.dart`): never rename or reuse them.
class Game {
  const Game({
    required this.id,
    required this.name,
    required this.shortName,
    required this.maxTeamSize,
    this.active = true,
  });

  final String id;
  final String name;
  final String shortName;
  final int maxTeamSize;
  final bool active;

  @override
  String toString() => 'Game($id)';
}
