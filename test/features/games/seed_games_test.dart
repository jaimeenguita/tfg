import 'package:flutter_test/flutter_test.dart';
import 'package:tfg/features/games/games.dart';

void main() {
  test('game ids are frozen', () {
    expect(
      seedGames.map((game) => game.id).toList(),
      ['lol', 'valorant', 'ea_fc', 'fortnite', 'rocket_league'],
    );
  });

  test('GameIds.all matches the seed', () {
    expect(GameIds.all, seedGames.map((game) => game.id).toList());
  });

  test('ids are unique and team sizes positive', () {
    final ids = seedGames.map((game) => game.id).toSet();
    expect(ids.length, seedGames.length);
    expect(seedGames.every((game) => game.maxTeamSize > 0), isTrue);
  });

  test('repository returns games and finds by id', () async {
    const repository = LocalGamesRepository();
    expect((await repository.getGames()).length, 5);
    expect((await repository.getById(GameIds.eaFc))?.maxTeamSize, 1);
    expect(await repository.getById('unknown'), isNull);
  });
}
