import '../domain/game.dart';
import '../domain/game_ids.dart';

/// Game catalogue seed. Same rows must be inserted in the `games` table (P1.1).
const seedGames = <Game>[
  Game(id: GameIds.lol, name: 'League of Legends', shortName: 'LoL', maxTeamSize: 5),
  Game(id: GameIds.valorant, name: 'Valorant', shortName: 'VAL', maxTeamSize: 5),
  // EA FC is played 1v1 in tournaments (player1Id vs player2Id), so team size is 1.
  Game(id: GameIds.eaFc, name: 'EA FC', shortName: 'EA FC', maxTeamSize: 1),
  Game(id: GameIds.fortnite, name: 'Fortnite', shortName: 'FN', maxTeamSize: 4),
  Game(id: GameIds.rocketLeague, name: 'Rocket League', shortName: 'RL', maxTeamSize: 3),
];
