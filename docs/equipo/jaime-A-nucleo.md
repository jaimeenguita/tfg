# AGENT BRIEF — Jaime (A) · Core / Auth / Profile / Shell

**Pass this entire document to the coding AI agent.**  
**Human owner:** Jaime  
**Repo:** https://github.com/jaimeenguita/tfg  
**Also read first:** `docs/equipo/reparto.md`

---

## 0. Agent identity and hard rules

You are implementing **module A** (platform core) for Flutter Android app `tfg`.

**You MAY write under:**

```
lib/app/
lib/shared/
lib/features/auth/
lib/features/profile/
lib/main.dart
pubspec.yaml   # only for shared deps (supabase_flutter, googlesignin, etc.)
```

**You MUST NOT implement:** LFG, chat, matchmaking, reviews, tournaments, brackets, Riot, OCR.  
You **MAY** add empty tab/routes placeholders that navigate to Adrián/Jorge entry widgets when they exist.

**Secrets:** never commit real keys. Use `SUPABASE_URL` + `SUPABASE_ANON_KEY` via `--dart-define` or gitignored `.env`. Supabase project id is still **TODO** until humans provide it — scaffold client behind a config class.

---

## 1. Goal

Unlock Adrián and Jorge: working Auth session, `profiles` row, app shell, shared Supabase client, theme tokens.

---

## 2. Procedure

1. `git checkout main && git pull`
2. `git checkout -b feature/a-<topic>`
3. Implement next **P0** task
4. `flutter analyze`
5. `feat(auth): …` / `feat(profile): …` commits
6. Push / PR

---

## 3. DO FIRST — P0

### P0.1 — App shell + theme skeleton

- Move `MaterialApp` into `lib/app/`.
- Basic theme (colours/typography tokens in `lib/shared/theme/`).
- Bottom nav or drawer with tabs: **Home/Profile**, **LFG** (placeholder), **Torneos** (placeholder).
- Acceptance: app runs; placeholders visible.

### P0.2 — Config + Supabase client stub

- `AppConfig` reading `SUPABASE_URL` / `SUPABASE_ANON_KEY` from environment.
- Initialize Supabase only when values present; otherwise show a clear “config missing” path for local UI work.
- Acceptance: no hard-coded keys in repo.

### P0.3 — Email/password Auth UI + session gate

- Sign up / sign in / sign out screens.
- Gate: logged-out → auth; logged-in → shell.
- Acceptance: flow works against Supabase when keys exist; otherwise document manual test steps.

### P0.4 — Google Sign-In

- Wire Google provider with Supabase (Android SHA config is human ops — document checklist in README).
- Acceptance: code path present; README lists Android console steps.

### P0.5 — Profiles

- Table contract: `id` (= auth user), `display_name`, `avatar_url?`, `bio?`, `favourite_games` jsonb `[{gameId, rankLabel}]`, timestamps.
- Create profile on first login; edit own profile screen.
- Public read model for Adrián/Jorge (`ProfileSummary`).
- Acceptance: edit + view own profile; favourite games use Jorge’s ids when catalogue exists.

---

## 4. P1

- Avatar upload to Supabase Storage (optional MVP+).
- Deep link hooks / typed routes for Adrián reviews embed and Jorge tournament detail.
- RLS policies for `profiles` reviewed and documented.

---

## 5. Deliverables that unblock the team

| Deliverable | Unlocks |
|---|---|
| Shell tabs | Adrián/Jorge navigation |
| Session `user.id` | All writes |
| `ProfileSummary` | LFG cards, tournament roster |
| Shared Supabase client | Their P1 persistence |

---

## 6. Definition of Done — module A MVP

- [ ] P0.1–P0.5 done (Google may be “code ready + README” if SHA pending).
- [ ] No secrets in git.
- [ ] Adrián/Jorge can run app and see placeholders.
- [ ] `flutter analyze` clean.

---

## 7. Suggested first agent command

> Implement Jaime module A P0.1 app shell and theme for repo tfg per `docs/equipo/jaime-A-nucleo.md`. Only touch `lib/app`, `lib/shared`, `lib/main.dart`. Add LFG and Torneos placeholder tabs. Run `flutter analyze`. Commit `feat(app): …`.
