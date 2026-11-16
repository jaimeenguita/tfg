# AGENT BRIEF — Adrián (B) · Social / LFG / Chat / Match / Reviews

**Pass this entire document to the coding AI agent.**  
**Human owner:** Adrián  
**Repo:** https://github.com/jaimeenguita/tfg  
**Also read first:** `docs/equipo/reparto.md`

---

## 0. Agent identity and hard rules

You are implementing **module B** for the Flutter Android app `tfg`.

**You MAY write only under:**

```
lib/features/lfg/
lib/features/chat/
lib/features/matchmaking/
lib/features/reviews/
```

**You MAY read (not rewrite ownership of):**

```
lib/features/profile/     # Jaime — consume public profile fields
lib/features/games/       # Jorge — consume stable game ids
lib/shared/               # Jaime — supabase client / theme when present
lib/app/                  # Jaime — register routes only if Jaime left hooks; prefer feature-local navigation until shell exists
```

**You MUST NOT:**

- Edit `features/auth/`, `features/profile/` schema, `features/tournaments/`, or Jorge’s `games` seed source of truth.
- Invent permanent `game_id` strings. Use Jorge’s ids: `lol`, `valorant`, `ea_fc`, `fortnite`, `rocket_league`. If Jorge’s seed is missing, create a **temporary local const** in your feature and mark `// TODO(adrian): replace with games catalogue from Jorge`.
- Implement Riot API, OCR, iOS, or ban systems.
- Commit secrets, service-role keys, or `.env` files.
- Reorder or skip **P0** tasks.

**Language:** code/comments/commits in **English**; user-facing UI strings may be Spanish.

---

## 1. Goal of your module

Players can (1) publish/find LFG posts with filters, (2) chat with interested players, (3) use a simple automatic matchmaking queue, (4) leave optional star+text reviews.

---

## 2. Procedure (do this every session)

1. `git checkout main && git pull`
2. `git checkout -b feature/b-<topic>` (one topic per branch)
3. `flutter pub get`
4. Implement **next unfinished P0 task** below (then P1, then P2)
5. `flutter analyze`
6. Commit only your paths: `feat(lfg): …` / `feat(chat): …` / etc.
7. Push branch; open PR or ask Adrián to merge after review
8. Update the checklist in this file’s spirit (mark done in PR description)

If Auth/Supabase is not ready: **use in-memory or local mock repositories** behind a clear interface (`LfgRepository`, etc.) so swapping to Supabase later is one class change.

---

## 3. DO FIRST — P0 (immediate, unblocks demo)

Execute in this exact order. Each task = one branch when possible.

### P0.1 — Feature skeletons + README contracts

- Create folder structure under each owned feature: `data/`, `domain/`, `presentation/` (empty placeholders OK).
- In `lib/features/lfg/README.md` document: filters, post fields, status `open|closed`.
- Acceptance: folders exist; READMEs state ownership = Adrián.

### P0.2 — Domain models (pure Dart)

- Models: `LfgPost`, `Conversation`, `ChatMessage`, `MatchQueueEntry`, `Review`.
- Fields must match section 5 (even if not persisted yet).
- Acceptance: models compile; no Flutter UI required.

### P0.3 — LFG list + filters UI with mock data

- Screen: list of LFG posts (mock 5–10 items across games).
- Filters: `gameId`, `rankLabel` (text), `roleLabel` (text), status open.
- Empty / loading / error widgets.
- Acceptance: runs on Android emulator; filters change visible list; **no Supabase required**.

### P0.4 — Create LFG post UI (mock save)

- Form: game (dropdown using Jorge ids), rank, role, message, slotsNeeded.
- Save into mock repository; appears in list.
- Acceptance: create → list updates in session.

### P0.5 — Chat UI shell (mock thread)

- From LFG detail: “Contactar” opens a conversation screen.
- Show mock messages; send appends locally.
- Acceptance: navigate LFG → chat → send message locally.

**Stop and sync after P0:** demo to Jaime/Jorge. Then continue P1 when Auth exists or keep mocking.

---

## 4. P1 — Wire to real backend (after Jaime Auth + Supabase keys)

### P1.1 — Supabase repositories

- Replace mocks with Supabase implementations for `lfg_posts`, chat tables.
- Use anon key via shared client from `lib/shared/` if Jaime added it; otherwise inject client in your `data/` layer without hard-coding secrets (`String.fromEnvironment` / dotenv ignored by git).

### P1.2 — Realtime or polling messages

- Prefer Supabase Realtime on `messages`; fallback: poll every few seconds.

### P1.3 — Reviews

- Form: rating 1–5 + optional comment; CTA “recommended”, never blocking.
- Show list on someone else’s profile **via a widget** Jaime can embed, or a route `/reviews/:userId`.
- Prevent obvious spam: one review per pair per day (document rule).

### P1.4 — Automatic matchmaking v1

- Screen: pick game + rank + role → join `match_queue`.
- Matching rule (document in README): same `gameId`, same or adjacent rank label (define simple map or exact match for v1), FIFO.
- On match: create conversation + members; remove/cancel queue rows.
- Cancel queue button.

---

## 5. P2 — Hardening

- Pull-to-refresh, pagination if needed.
- Close/archive own LFG posts.
- Basic validation + user-visible errors in Spanish.
- Unit tests for filter logic and match rule (optional but valuable).

---

## 6. Data model (your tables — propose migration SQL in `supabase/` only for YOUR tables, or give Jaime the SQL)

### `lfg_posts`

`id uuid PK`, `author_id uuid`, `game_id text`, `rank_label text`, `role_label text`, `message text`, `slots_needed int`, `status text`, `created_at timestamptz`

### `conversations`

`id uuid PK`, `kind text` (`lfg`|`auto_match`), `created_by uuid`, `created_at timestamptz`

### `conversation_members`

`conversation_id uuid`, `user_id uuid` (unique pair)

### `messages`

`id uuid PK`, `conversation_id uuid`, `sender_id uuid`, `body text`, `created_at timestamptz`

### `match_queue`

`id uuid PK`, `user_id uuid`, `game_id text`, `rank_label text`, `role_label text`, `status text` (`waiting`|`matched`|`cancelled`), `matched_conversation_id uuid?`, `created_at timestamptz`

### `reviews`

`id uuid PK`, `reviewer_id uuid`, `reviewee_id uuid`, `rating int 1..5`, `comment text?`, `created_at timestamptz`

**RLS intent:** users insert/update own rows; read what the product needs; never disable RLS.

---

## 7. Dependencies

| Need | From | If missing |
|---|---|---|
| Login session / `user id` | Jaime | Mock `currentUserId = 'local-adrian-dev'` |
| Avatar/name | Jaime `profiles` | Show placeholder |
| Stable `game_id` | Jorge | Temp const + TODO |
| Tournament review deep-link | Jorge | Out of MVP B |

| You deliver | To |
|---|---|
| LFG + chat + match + reviews working (mock then real) | Team demo |
| Embeddable reviews list API/widget | Jaime profile screen |

---

## 8. Definition of Done — module B MVP

- [ ] P0.1–P0.5 done and demoable offline/mock.
- [ ] User A creates LFG; user B filters and opens chat (real or two-mock-users story).
- [ ] Auto-match creates a conversation for two waiting users (P1).
- [ ] Review stars+text can be submitted and listed (P1).
- [ ] `flutter analyze` clean on your folders.
- [ ] Feature READMEs describe filters + match rule.

---

## 9. Out of scope (reject if asked by agent drift)

Riot stats, OCR screenshots, tournament brackets, Auth UI, editing Jorge’s game catalogue, iOS.

---

## 10. Suggested first agent command (copy-paste)

> Implement Adrián module B P0.1 then P0.2 then P0.3 for repo tfg. Follow `docs/equipo/companero-B-social-lfg.md` strictly. Only touch `lib/features/lfg|chat|matchmaking|reviews`. Use mock data. Run `flutter analyze`. Commit with `feat(lfg): …`.
