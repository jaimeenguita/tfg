# AGENT BRIEF — Jorge (C) · Games / Tournaments / Brackets

**Pass this entire document to the coding AI agent.**  
**Human owner:** Jorge  
**Repo:** https://github.com/jaimeenguita/tfg  
**Also read first:** `docs/equipo/reparto.md`

---

## 0. Agent identity and hard rules

You are implementing **module C** for the Flutter Android app `tfg`.

**You MAY write only under:**

```
lib/features/games/
lib/features/tournaments/
```

**You MAY read (not take ownership of):**

```
lib/features/profile/   # Jaime — show host/player names
lib/shared/             # Jaime — theme / supabase client when present
lib/app/                # Jaime — route hooks if provided
```

**You MUST NOT:**

- Edit Auth, Profile schema, LFG, chat, matchmaking, or reviews.
- Implement Riot API, OCR/AI screenshot verification, or ban pipelines (leave `// TODO(phase2): …` only).
- Change Adrián’s LFG tables.
- Commit secrets or `.env`.
- Skip **P0** — especially the games seed (Adrián is blocked without stable ids).

**Language:** code/comments/commits in **English**; UI strings may be Spanish.

---

## 1. Goal of your module

(1) Single source of truth for supported games. (2) Create/list/join tournaments. (3) Generate and play out **single-elimination brackets** until a champion.

---

## 2. Procedure (every session)

1. `git checkout main && git pull`
2. `git checkout -b feature/c-<topic>`
3. `flutter pub get`
4. Next unfinished **P0** task (then P1, P2)
5. `flutter analyze`
6. Commit owned paths only: `feat(games): …` / `feat(tournaments): …`
7. Push; PR / human merge
8. After P0.1, **notify Adrián** that game ids are stable

Until Auth/Supabase exists: mock repositories behind interfaces (`GamesRepository`, `TournamentRepository`).

---

## 3. DO FIRST — P0 (immediate)

### P0.1 — Games seed + stable IDs (**highest priority for the whole team**)

Create catalogue with **exactly** these ids (do not rename):

| `id` | `name` | `maxTeamSize` (MVP hint) |
|---|---|---|
| `lol` | League of Legends | 5 |
| `valorant` | Valorant | 5 |
| `ea_fc` | EA FC | 1 or 11 (pick one; document) |
| `fortnite` | Fortnite | 4 |
| `rocket_league` | Rocket League | 3 |

- Put seed in `lib/features/games/` (const list + optional later Supabase sync).
- Export a simple `Game` model + `GamesRepository` / `getGames()`.
- Acceptance: Adrián can import your games list (or copy ids safely). Document ids in `lib/features/games/README.md`.

### P0.2 — Game selector widget

- Reusable widget: dropdown or bottom sheet to pick a game (icon optional).
- Acceptance: usable from a demo screen inside `features/games/` or tournaments create form.

### P0.3 — Tournament domain models

- Models: `Tournament`, `TournamentPlayer`, `BracketMatch`.
- Status enum/strings: `open` | `in_progress` | `finished` | `cancelled`.
- `bracketSize`: 4 | 8 | 16.
- Acceptance: compiles; documented in README.

### P0.4 — Tournament list + create + join (mock)

- List tournaments (filter by game + status).
- Create: title, game, bracketSize, description.
- Join / leave while `open` (mock current user id if no Auth).
- Detail screen: roster + status.
- Acceptance: full flow works with mocks on emulator.

### P0.5 — Bracket generator + UI (mock)

- When host starts tournament (`open` → `in_progress`): build round-1 matches.
- Rules: single elimination; pad to `bracketSize` with **byes**; document seeding (registration order OR shuffle — pick one and write it in README).
- Mobile-friendly bracket view (horizontal scroll OK).
- Host sets match winner → winner advances.
- Finish tournament → show champion.
- Acceptance: play a size-4 mock tournament end-to-end.

**Stop and sync after P0:** demo brackets; confirm Adrián uses your game ids.

---

## 4. P1 — Supabase persistence (after Jaime Auth + keys)

### P1.1 — Migrations for your tables only

- Implement SQL for `games`, `tournaments`, `tournament_players`, `bracket_matches` (section 6).
- Seed `games` rows to match P0.1 ids.
- RLS: public read for active games/open tournaments; writes constrained to host/player as designed.

### P1.2 — Repositories → Supabase

- Swap mocks; keep the same interfaces.
- `host_id` / `user_id` from real Auth session.

### P1.3 — Start tournament safety

- Only host can start.
- Refuse start if player count is 0; allow start with fewer than `bracketSize` via byes.

---

## 5. P2 — Hardening

- Cancel tournament (host).
- Better empty states / errors (Spanish UI).
- Prevent editing finished brackets.
- Optional: export bracket state as readable summary for TFG memory screenshots.
- Leave stubs only: `// TODO(phase2): OCR verify result screenshot`

---

## 6. Data model (your tables)

### `games`

`id text PK`, `name text`, `short_name text`, `max_team_size int`, `active bool`

### `tournaments`

`id uuid PK`, `game_id text`, `host_id uuid`, `title text`, `description text?`, `bracket_size int`, `status text`, `created_at timestamptz`

### `tournament_players`

`tournament_id uuid`, `user_id uuid`, `seed int?`, `joined_at timestamptz`, unique `(tournament_id, user_id)`

### `bracket_matches`

`id uuid PK`, `tournament_id uuid`, `round int`, `position int`, `player1_id uuid?`, `player2_id uuid?`, `winner_id uuid?`, `status text` (`pending`|`done`)

---

## 7. Bracket algorithm (MVP — implement exactly)

1. Single elimination only.
2. `bracket_size` ∈ {4, 8, 16}.
3. On start: take joined players (order = join time OR shuffle — document). If `count < bracket_size`, remaining slots are byes (`null` opponent → auto-advance).
4. Round numbering: `1` = first round, then `2`, … until one match crowns champion.
5. Setting `winner_id` on a match fills the parent slot; when final has winner → tournament `finished`.

Pseudo-check for agents: write a pure Dart function `List<BracketMatch> generateBracket({required List<String> playerIds, required int bracketSize})` with unit tests if possible.

---

## 8. Dependencies

| Need | From | If missing |
|---|---|---|
| Auth user id | Jaime | Mock `local-jorge-dev` |
| Display names | Jaime profiles | Placeholders |
| Reviews after match | Adrián | Not required for C MVP |

| You deliver | To |
|---|---|
| **Stable game ids + catalogue (P0.1)** | Adrián filters / whole app |
| Game selector widget | Adrián + Jaime |
| Bracket tournament MVP | Team demo / TFG memory |

---

## 9. Definition of Done — module C MVP

- [ ] P0.1 shipped and documented (ids frozen).
- [ ] Create/list/join tournament (mock then real).
- [ ] Size 4 or 8 bracket completable to champion.
- [ ] `flutter analyze` clean on your folders.
- [ ] `lib/features/tournaments/README.md` states bracket rules + statuses.
- [ ] No Riot/OCR implementation (stubs only).

---

## 10. Out of scope

LFG/chat/reviews/Auth UI, Riot, OCR bans, iOS, redesigning Adrián’s schema.

---

## 11. Suggested first agent command (copy-paste)

> Implement Jorge module C P0.1 then P0.2 for repo tfg. Follow `docs/equipo/companero-C-torneos.md` strictly. Only touch `lib/features/games` and later tournaments. Freeze game ids lol/valorant/ea_fc/fortnite/rocket_league. Run `flutter analyze`. Commit with `feat(games): …`.
