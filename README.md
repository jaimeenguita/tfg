# tfg

Flutter **Android** app (team TFG): find teammates for competitive games, reviews, and bracket tournaments.

**Repo:** https://github.com/jaimeenguita/tfg

## Team split

| Role | Owner | Focus |
|---|---|---|
| A — Core | Jaime | Auth, profile, app shell, Supabase client |
| B — Social | Adrián | LFG, chat, auto matchmaking, reviews |
| C — Tournaments | Jorge | Games catalogue, tournaments, brackets |

Brief PDFs: `docs/equipo/TFG-Adrian-B-Social-LFG.pdf` and `docs/equipo/TFG-Jorge-C-Torneos.pdf`.

## Run

```bash
flutter pub get
flutter run
```

Without Supabase keys the app opens a config screen; you can continue in **UI-only** mode.

With Auth: get `dart_defines.json` from Jaime on **WhatsApp**, put it in the repo root, then:

```bash
flutter run --dart-define-from-file=dart_defines.json
```

If you change that file, send it again on WhatsApp to the team. Never commit it.  
See `CLAUDE.md` / `docs/equipo/reparto.md`. Google checklist: `lib/features/auth/README.md`.

## MVP order

Auth/profile → LFG + chat → auto match → reviews → bracket tournaments → (later) Riot + OCR.
