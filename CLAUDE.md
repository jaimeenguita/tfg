# TFG — tfg (competitive gaming social app)

## Product

Temporary name: **tfg**. Flutter **Android-only** (for now) app that helps competitive
players find teammates, avoid toxic randoms, and run tournaments.

Users can:

- Find teammates via **LFG list + filters + chat** and via **automatic matchmaking**
- Leave **optional** reviews (stars + text; recommended, not required)
- Host/join **single-elimination bracket** tournaments
- Keep a profile (avatar, bio, favourite games + manual ranks in MVP)

Games: LoL, Valorant, EA FC, Fortnite, Rocket League (multi-game). If one game must
lead UI/examples: **League of Legends**.

Inspired by FACEIT + social discovery + Wallapop-style reviews.

**Team project** (3 people). Repo: https://github.com/jaimeenguita/tfg

## Team ownership (equal thirds)

| Role | Owner | `lib/` folders | Supabase tables (owner) |
|---|---|---|---|
| **A — Core** | **Jaime** | `app/`, `shared/`, `features/auth/`, `features/profile/` | `profiles` + Auth wiring |
| **B — Social** | **Adrián** | `features/lfg/`, `features/chat/`, `features/matchmaking/`, `features/reviews/` | `lfg_posts`, `conversations`, `conversation_members`, `messages`, `match_queue`, `reviews` |
| **C — Tournaments** | **Jorge** | `features/games/`, `features/tournaments/` | `games`, `tournaments`, `tournament_players`, `bracket_matches` |

Agent-ready briefs (pass the matching PDF / MD to each person’s AI agent):

- Onboarding: `docs/equipo/ONBOARDING-agentes.md` (WhatsApp `dart_defines.json` + current status)
- Global protocol: `docs/equipo/reparto.md`
- Adrián: `docs/equipo/TFG-Adrian-B-Social-LFG.pdf` (start P0.1 LFG)
- Jorge: `docs/equipo/TFG-Jorge-C-Torneos.pdf` (P0.1 done → start P0.2)
- Jaime: `docs/equipo/TFG-Jaime-A-Nucleo.pdf` (P0 core done on `main`)

Each brief lists hard path ownership, P0→P2 ordered tasks, schemas, DoD, and a copy-paste first agent prompt.

Do not merge large changes into someone else’s folders without agreement.

## Data & backend

- **Supabase** for Auth, Postgres, Storage (later screenshots).
  Project ref: `uqwjjegpadswdnppsggr` (URL host only; keys stay local).
- Client: `supabase_flutter` with publishable/anon key only via
  `--dart-define-from-file=dart_defines.json` (file gitignored — never hard-code).
- Never commit service-role keys. Never weaken RLS “to make it work”.
- **Riot / live stats:** phase 2.
- **AI / OCR result screenshots:** phase 2.

## Stack

| Layer | Choice | Notes |
|---|---|---|
| App | Flutter + Dart | Android only for now |
| Backend | Supabase | Auth email/password + Google |
| DB | Postgres (Supabase) | |
| Storage | Supabase Storage | Phase 2 OCR uploads |
| VCS | GitHub `jaimeenguita/tfg` | `main` + `feature/<who>-<topic>` |

Exact package versions: see `pubspec.lock` after first `flutter pub get`.

## Folder map

```
TFG/
├── CLAUDE.md
├── docs/equipo/          # team split + PDFs for B and C
├── lib/                  # Flutter app (after create)
│   ├── app/              # A — MaterialApp, router, theme
│   ├── shared/           # A — supabase client, widgets
│   └── features/
│       ├── auth/         # A
│       ├── profile/      # A
│       ├── lfg/          # B
│       ├── chat/         # B
│       ├── matchmaking/  # B
│       ├── reviews/      # B
│       ├── games/        # C
│       └── tournaments/  # C
├── supabase/             # TODO migrations
└── android/
```

## Commands

```bash
flutter pub get
flutter run
flutter analyze
flutter test
flutter build apk
```

## Conventions

- User-facing agent replies: Spanish. Code, comments, commits, this file: English.
- Feature-first under `lib/features/<name>/`.
- Small widgets; no giant screens in `main.dart`.
- Reference file: `lib/app/shell/home_shell.dart` (app navigation shell).

## Design system

- TODO: tokens (colour, type, spacing) under `lib/shared/theme/`.
- Android mobile-first; WCAG-minded contrast and touch targets.

## Environment (names only)

- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`
- `GOOGLE_WEB_CLIENT_ID`
- Riot / OCR keys: TODO when needed

### Team workflow for `dart_defines.json` (agents must follow)

Secrets are **not** in git. The shared local file is `dart_defines.json` (gitignored).
Template only: `dart_defines.example.json`.

1. **Jaime** sends the current `dart_defines.json` to Adrián and Jorge on **WhatsApp**.
2. Each person **downloads** it into the repo root as `dart_defines.json` (same folder as `pubspec.yaml`).
3. Run the app with:
   `flutter run --dart-define-from-file=dart_defines.json`
4. **Do not commit** `dart_defines.json`, `.env`, service-role keys, or Google client secrets.
5. If anyone **changes** a value in `dart_defines.json` (new key, rotated anon key, new Google Web client id), they must **send the updated file back on WhatsApp** to the other two so everyone stays in sync.
6. AI agents: never invent keys; never paste real key values into commits, PRs, or docs. If `dart_defines.json` is missing, tell the human to get it from WhatsApp / Jaime.

## Git

- `main` + `feature/<a|b|c>-<topic>` (examples: `feature/a-auth-email`, `feature/b-lfg-list`).
- Short imperative English commits.
- No secrets in git.

## MVP order

1. Auth + profile (A)  
2. LFG list/filters + chat (B)  
3. Auto matchmaking v1 (B)  
4. Reviews stars + text (B)  
5. Games catalogue + bracket tournaments (C)  
6. Later: Riot + OCR  

## Known risks

1. Scope vs Flutter beginners → vertical slices, stick to ownership.  
2. Hard-coded keys → env only; rotate if leaked in chat.  
3. Game APIs / OCR postponed → manual ranks and host-reported bracket winners in MVP.  
4. Schema drift → agree table contracts in `docs/equipo/` before migrating.  
5. RLS mistakes → every new table ships with policies.
