# tfg

Flutter **Android** app (team TFG): find teammates for competitive games, reviews, and bracket tournaments.

**Repo:** https://github.com/jaimeenguita/tfg

## Team split

| Role | Owner | Focus |
|---|---|---|
| A — Core | Jaime | Auth, profile, app shell, Supabase client |
| B — Social | Adrián | LFG, chat, auto matchmaking, reviews |
| C — Tournaments | Jorge | Games catalogue, tournaments, brackets |

**Start here (Adrián / Jorge + AI agents):** `docs/equipo/ONBOARDING-agentes.md`  
Briefs: `docs/equipo/TFG-Adrian-B-Social-LFG.pdf` · `docs/equipo/TFG-Jorge-C-Torneos.pdf`  
Rules: `docs/equipo/reparto.md`

## Run

```bash
git pull
flutter pub get
# put dart_defines.json from WhatsApp in the repo root (never commit it)
flutter run --dart-define-from-file=dart_defines.json
```

If you change `dart_defines.json`, send it again on WhatsApp to the team.  
Without the file, the app shows a config screen / UI-only mode.

## MVP order

Auth/profile → LFG + chat → auto match → reviews → bracket tournaments → (later) Riot + OCR.
