# Games (owner: Jorge, module C)

Single source of truth for the supported games. Ids are **frozen** since P0.1.

## Frozen ids

| `id` | `name` | `maxTeamSize` |
|---|---|---|
| `lol` | League of Legends | 5 |
| `valorant` | Valorant | 5 |
| `ea_fc` | EA FC | 1 |
| `fortnite` | Fortnite | 4 |
| `rocket_league` | Rocket League | 3 |

Decision: `ea_fc` uses `maxTeamSize = 1` because tournaments are single elimination
between individual players (`player1Id` vs `player2Id`).

Never rename, remove or reuse an id. If a game must go away, set `active = false`.

## Usage (other features)

```dart
import 'package:tfg/features/games/games.dart';

GameIds.lol;                                    // 'lol'
final games = await const LocalGamesRepository().getGames();
```

Use `GameIds.*` instead of string literals in filters and models.

## Structure

- `domain/`: `Game`, `GameIds`, `GamesRepository`.
- `data/`: `seedGames` and `LocalGamesRepository` (replaced by Supabase in P1.2).
- `games.dart`: public exports.

## Next

P0.2 game selector widget, then tournaments (P0.3 onwards).
