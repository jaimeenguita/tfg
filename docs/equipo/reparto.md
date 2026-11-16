# TFG — Protocolo de equipo (Jaime · Adrián · Jorge)

**Audience:** human teammates AND coding AI agents.  
**Repo:** https://github.com/jaimeenguita/tfg  
**App name:** tfg · **Platform:** Android only · **Stack:** Flutter + Dart + Supabase  

## How an AI agent must use this pack

1. Read **this file** first (global rules).
2. Open **only** your owner brief PDF/MD (Adrián = B, Jorge = C, Jaime = A).
3. Execute tasks in order: **P0 → P1 → P2**. Do not skip P0.
4. Touch **only** owned paths. If a change needs another owner’s folder, STOP and document a request.
5. Prefer small commits: `feat(scope): …` / `fix(scope): …` (English).
6. Never hard-code Supabase service-role keys or commit `.env`.
7. Phase 2 (Riot API, OCR/AI screenshots) is **out of scope** until humans say otherwise.

## People and ownership (do not reassign)

| ID | Person | Owns `lib/` | Owns DB tables |
|---|---|---|---|
| A | Jaime | `app/`, `shared/`, `features/auth/`, `features/profile/` | `profiles` + Auth providers |
| B | Adrián | `features/lfg/`, `features/chat/`, `features/matchmaking/`, `features/reviews/` | `lfg_posts`, `conversations`, `conversation_members`, `messages`, `match_queue`, `reviews` |
| C | Jorge | `features/games/`, `features/tournaments/` | `games`, `tournaments`, `tournament_players`, `bracket_matches` |

Shared read-only: everyone may **read** `profiles` and `games` public fields. Only the owner **writes** schema/migrations for their tables.

## Product rules (frozen MVP)

- Multi-game: LoL, Valorant, EA FC, Fortnite, Rocket League. Reference UI game if needed: **LoL**.
- Matchmaking: (1) LFG list + filters + chat · (2) automatic queue match.
- Reviews: stars 1–5 + text; **recommended, not mandatory**.
- Tournaments: **single-elimination brackets**.
- Auth: email/password + Google (Jaime).
- Supabase project credentials: **TODO** — use env names `SUPABASE_URL`, `SUPABASE_ANON_KEY` when available; until then use **local mocks**.

## Parallel work (start immediately)

| Person | Start now (no Auth required) | Blocked until Jaime Auth |
|---|---|---|
| Adrián | LFG UI + models + filters with mock data; chat UI shell | Persist posts/messages to Supabase; Realtime |
| Jorge | `games` seed + selector widget; tournament list/create UI with mocks | Persist tournaments; RLS; real `host_id` |
| Jaime | Auth + `profiles` + app shell tabs | — |

**Critical path:** Jorge must publish **stable `game_id`s** ASAP (`lol`, `valorant`, `ea_fc`, `fortnite`, `rocket_league`) so Adrián’s filters do not invent IDs.

## Git procedure (every feature)

```bash
git clone https://github.com/jaimeenguita/tfg.git
cd tfg
git checkout main && git pull
git checkout -b feature/<a|b|c>-<short-topic>
flutter pub get
# ... implement owned files only ...
flutter analyze
git add <owned paths>
git commit -m "feat(scope): short reason"
git push -u origin HEAD
```

Branch examples: `feature/b-lfg-list`, `feature/c-games-seed`, `feature/a-auth-email`.

## Cross-module contracts

- **Profile (Jaime):** `id`, `displayName`, `avatarUrl`, `bio`, `favouriteGames[{gameId, rankLabel}]`.
- **Games (Jorge):** stable string ids listed above; `maxTeamSize`.
- **LFG (Adrián):** references `authorId` + `gameId`; opens chat by `conversationId`.
- **Tournaments (Jorge):** `hostId` + `gameId` + bracket matches with `player1Id`/`player2Id`/`winnerId`.
- **Reviews (Adrián):** `reviewerId`, `revieweeId`, `rating`, `comment?`.

## Definition of Done (any task)

- [ ] Only owned files changed (or agreed exception noted in PR).
- [ ] `flutter analyze` clean for touched code.
- [ ] README in the feature folder updated if behaviour/rules changed.
- [ ] No secrets in git.
- [ ] Human or agent leaves a short note of what was done and what is next.

## Brief files

| Person | File |
|---|---|
| Adrián | `docs/equipo/TFG-Adrian-B-Social-LFG.pdf` (+ `.md`) |
| Jorge | `docs/equipo/TFG-Jorge-C-Torneos.pdf` (+ `.md`) |
| Jaime | `docs/equipo/TFG-Jaime-A-Nucleo.pdf` (+ `.md`) |
