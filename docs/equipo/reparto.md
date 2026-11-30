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
6. Nunca hardcodear la service-role key de Supabase ni subir `.env` / `dart_defines.json`.
7. Fase 2 (API Riot, OCR/IA de capturas) **fuera de alcance** hasta que lo diga el equipo.

## Credenciales locales (`dart_defines.json`) — obligatorio para agentes

Las keys **no están en GitHub**. Se comparten por **WhatsApp** entre Jaime, Adrián y Jorge.

### Qué hacer al clonar / al empezar

1. Pedir a Jaime (o al último que lo actualizó) el archivo `dart_defines.json` por WhatsApp.
2. Descargarlo en la **raíz del repo** (junto a `pubspec.yaml`), con ese nombre exacto.
3. Lanzar siempre así:

```bash
flutter run --dart-define-from-file=dart_defines.json
```

4. El archivo está en `.gitignore`. **Nunca** hacer `git add dart_defines.json`.

### Si alguien cambia una key

- Actualiza su `dart_defines.json` local.
- **Vuelve a enviarlo por WhatsApp** a los otros dos.
- Los demás sustituyen su copia local por la nueva.

### Qué hay dentro (nombres, no valores)

- `SUPABASE_URL`
- `SUPABASE_ANON_KEY` (publishable/anon — nunca `service_role`)
- `GOOGLE_WEB_CLIENT_ID` (cliente OAuth **Web**, no el Android)

Plantilla sin secretos: `dart_defines.example.json`.

### Agentes de IA

- Si falta `dart_defines.json` → indicar al humano que lo baje de WhatsApp; no inventar keys.
- No pegar valores reales en commits, PRs, README ni chats de código.
- No pedir ni escribir el Client Secret de Google en el repo (solo en el dashboard de Supabase).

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
- Auth: email/password + Google (Jaime) ya en `main`.
- Credenciales: ver sección **Credenciales locales (`dart_defines.json`)** arriba (WhatsApp).

## Trabajo en paralelo (estado actual)

| Persona | Siguiente |
|---|---|
| Jaime (A) | P0 núcleo hecho (shell, auth, Google, profiles) |
| Adrián (B) | P0 LFG / chat / match / reseñas (usar `GameIds` + Auth real con `dart_defines.json`) |
| Jorge (C) | P0.2+ selector y torneos/brackets (`games` seed ya en `main`) |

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
