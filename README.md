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

With Auth (local file, gitignored):

```bash
cp dart_defines.example.json dart_defines.json
# fill SUPABASE_URL, SUPABASE_ANON_KEY, optional GOOGLE_WEB_CLIENT_ID
flutter run --dart-define-from-file=dart_defines.json
```

Google setup checklist: `lib/features/auth/README.md`.  
Never commit real keys (`dart_defines.json` / `.env` are ignored).

## MVP order

Auth/profile → LFG + chat → auto match → reviews → bracket tournaments → (later) Riot + OCR.
