import 'package:flutter_test/flutter_test.dart';
import 'package:tfg/features/profile/domain/profile_summary.dart';

void main() {
  test('parses favourite_games json', () {
    final profile = ProfileSummary.fromJson({
      'id': 'abc',
      'display_name': 'Jaime',
      'avatar_url': null,
      'bio': 'hola',
      'favourite_games': [
        {'gameId': 'lol', 'rankLabel': 'Gold'},
      ],
    });

    expect(profile.displayName, 'Jaime');
    expect(profile.favouriteGames.single.gameId, 'lol');
    expect(profile.favouriteGames.single.rankLabel, 'Gold');
  });
}
