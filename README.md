# tfg

Flutter **Android** app (team TFG): find teammates for competitive games, reviews, and bracket tournaments.

**Repo:** https://github.com/jaimeenguita/tfg

## Team split

| Role | Owner | Focus |
|---|---|---|
| A — Core | Jaime | Auth, profile, app shell, Supabase client |
| B — Social | Companion B | LFG, chat, auto matchmaking, reviews |
| C — Tournaments | Companion C | Games catalogue, tournaments, brackets |

Brief PDFs: `docs/equipo/TFG-Companero-B-Social-LFG.pdf` and `docs/equipo/TFG-Companero-C-Torneos.pdf`.

## Run

```bash
flutter pub get
flutter run
```

Supabase project IDs and keys: local env only (`SUPABASE_URL`, `SUPABASE_ANON_KEY`). See `CLAUDE.md`.

## MVP order

Auth/profile → LFG + chat → auto match → reviews → bracket tournaments → (later) Riot + OCR.
