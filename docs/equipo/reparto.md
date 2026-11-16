# TFG — Protocolo de equipo (Jaime · Adrián · Jorge)

**Para:** compañeros y agentes de IA de programación.  
**Repo:** https://github.com/jaimeenguita/tfg  
**App:** tfg · **Plataforma:** solo Android · **Stack:** Flutter + Dart + Supabase  

## Cómo debe usar este pack un agente de IA

1. Leer **este archivo** primero (reglas globales).
2. Abrir **solo** el brief de su dueño (Adrián = B, Jorge = C, Jaime = A).
3. Ejecutar tareas en orden: **P0 → P1 → P2**. No saltarse la P0.
4. Tocar **solo** las rutas de su ownership. Si hace falta otra carpeta: PARAR y documentar la petición.
5. Commits pequeños en inglés: `feat(scope): …` / `fix(scope): …`.
6. Nunca hardcodear la service-role key de Supabase ni subir `.env`.
7. Fase 2 (API Riot, OCR/IA de capturas) **fuera de alcance** hasta que lo diga el equipo.

## Personas y ownership (no reasignar)

| ID | Persona | Dueño de `lib/` | Tablas BD |
|---|---|---|---|
| A | Jaime | `app/`, `shared/`, `features/auth/`, `features/profile/` | `profiles` + Auth |
| B | Adrián | `features/lfg/`, `features/chat/`, `features/matchmaking/`, `features/reviews/` | `lfg_posts`, `conversations`, `conversation_members`, `messages`, `match_queue`, `reviews` |
| C | Jorge | `features/games/`, `features/tournaments/` | `games`, `tournaments`, `tournament_players`, `bracket_matches` |

Lectura compartida: todos pueden **leer** campos públicos de `profiles` y `games`. Solo el dueño **escribe** el schema/migraciones de sus tablas.

## Reglas de producto (MVP congelado)

- Multi-juego: LoL, Valorant, EA FC, Fortnite, Rocket League. Si hace falta un juego de referencia en UI: **LoL**.
- Matchmaking: (1) lista LFG + filtros + chat · (2) cola de emparejamiento automático.
- Reseñas: estrellas 1–5 + texto; **recomendadas, no obligatorias**.
- Torneos: **brackets de eliminación simple**.
- Auth: email/password + Google (Jaime).
- Credenciales Supabase: **TODO** — nombres de env `SUPABASE_URL`, `SUPABASE_ANON_KEY`; hasta entonces usar **mocks locales**.

## Trabajo en paralelo (empezar ya)

| Persona | Empezar ahora (sin Auth) | Bloqueado hasta Auth de Jaime |
|---|---|---|
| Adrián | UI LFG + modelos + filtros con mock; shell de chat | Persistencia Supabase; Realtime |
| Jorge | Seed `games` + selector; lista/crear torneo con mocks | Persistencia; RLS; `host_id` real |
| Jaime | Auth + `profiles` + shell con tabs | — |

**Ruta crítica:** Jorge debe publicar **ids estables de juego** cuanto antes (`lol`, `valorant`, `ea_fc`, `fortnite`, `rocket_league`) para que Adrián no invente ids en los filtros.

## Procedimiento Git (cada feature)

```bash
git clone https://github.com/jaimeenguita/tfg.git
cd tfg
git checkout main && git pull
git checkout -b feature/<a|b|c>-<tema-corto>
flutter pub get
# ... solo archivos propios ...
flutter analyze
git add <rutas propias>
git commit -m "feat(scope): motivo corto"
git push -u origin HEAD
```

Ejemplos: `feature/b-lfg-list`, `feature/c-games-seed`, `feature/a-auth-email`.

## Contratos entre módulos

- **Profile (Jaime):** `id`, `displayName`, `avatarUrl`, `bio`, `favouriteGames[{gameId, rankLabel}]`.
- **Games (Jorge):** ids de texto estables de arriba; `maxTeamSize`.
- **LFG (Adrián):** `authorId` + `gameId`; abre chat con `conversationId`.
- **Tournaments (Jorge):** `hostId` + `gameId` + matches con `player1Id`/`player2Id`/`winnerId`.
- **Reviews (Adrián):** `reviewerId`, `revieweeId`, `rating`, `comment?`.

## Definition of Done (cualquier tarea)

- [ ] Solo archivos propios (o excepción acordada en el PR).
- [ ] `flutter analyze` limpio en el código tocado.
- [ ] README de la feature actualizado si cambian reglas.
- [ ] Sin secrets en git.
- [ ] Nota breve de qué se hizo y qué sigue.

## Archivos brief

| Persona | Archivo |
|---|---|
| Adrián | `docs/equipo/TFG-Adrian-B-Social-LFG.pdf` (+ `.md`) |
| Jorge | `docs/equipo/TFG-Jorge-C-Torneos.pdf` (+ `.md`) |
| Jaime | `docs/equipo/TFG-Jaime-A-Nucleo.pdf` (+ `.md`) |
