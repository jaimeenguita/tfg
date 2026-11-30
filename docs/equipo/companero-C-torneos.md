# BRIEF PARA AGENTE — Jorge (C) · Juegos / Torneos / Brackets

**Pasa este documento completo al agente de IA de programación.**  
**Dueño humano:** Jorge  
**Repo:** https://github.com/jaimeenguita/tfg  
**Leer antes:** `docs/equipo/ONBOARDING-agentes.md` + `docs/equipo/reparto.md`

### Arranque rápido (WhatsApp + git)

1. `git pull` en `main`.
2. Recibir `dart_defines.json` de Jaime por WhatsApp → raíz del repo (gitignored).
3. `flutter run --dart-define-from-file=dart_defines.json`
4. Si cambias el JSON → reenviarlo por WhatsApp.
5. **P0.1 (seed de juegos) YA ESTÁ EN `main`.** Empieza en **P0.2** (selector) y sigue P0.3–P0.5.

---

## 0. Identidad del agente y reglas duras

Implementas el **módulo C** de la app Flutter Android `tfg`.

**SOLO puedes escribir en:**

```
lib/features/games/
lib/features/tournaments/
```

**Puedes leer (sin ownership):**

```
lib/features/profile/   # Jaime — nombres de host/jugadores
lib/shared/             # Jaime — tema / cliente supabase si existe
lib/app/                # Jaime — hooks de rutas si existen
```

**NO debes:**

- Editar Auth, schema de Profile, LFG, chat, matchmaking ni reseñas.
- Implementar Riot API, OCR/IA de capturas ni bans (solo `// TODO(phase2): …`).
- Cambiar tablas de Adrián.
- Subir secrets, `dart_defines.json` o `.env`.
- Renombrar los `GameIds` ya congelados en `main`.
- Rehacer P0.1 si ya está mergeado; continúa en P0.2+.

**Idioma:** código/comentarios/commits en **inglés**; UI en **español**.

---

## 1. Objetivo del módulo

(1) Fuente única de juegos soportados. (2) Crear/listar/unirse a torneos. (3) Generar y jugar **brackets de eliminación simple** hasta un campeón.

---

## 2. Procedimiento (cada sesión)

1. Confirmar `dart_defines.json` (WhatsApp). Si falta → pedirlo; no inventar keys.
2. `git checkout main && git pull`
3. `git checkout -b feature/c-<tema>`
4. `flutter pub get`
5. Siguiente tarea **P0** pendiente empezando en **P0.2** (luego P1, P2)
6. `flutter analyze`
7. Commit solo rutas propias: `feat(games): …` / `feat(tournaments): …`
8. Push; PR / merge humano

Auth/Supabase del núcleo **ya existen**. Puedes usar `auth.uid()` real en P1. Para UI de torneos en P0, mocks detrás de interfaces siguen OK.

---

## 3. HACER YA — P0 (inmediato)

### P0.1 — Seed de juegos + IDs estables — **HECHO en `main`**

No reimplementar. Usar `package:tfg/features/games/games.dart` (`GameIds`, `LocalGamesRepository`, `seedGames`).  
Ids congelados: `lol`, `valorant`, `ea_fc`, `fortnite`, `rocket_league`.

### P0.2 — Widget selector de juego (**empezar aquí**)

- Dropdown o bottom sheet reutilizable (icono opcional).
- Hecho si: usable desde demo en `features/games/` o formulario crear torneo.

### P0.3 — Modelos de dominio de torneo

- Modelos: `Tournament`, `TournamentPlayer`, `BracketMatch`.
- Estados: `open` | `in_progress` | `finished` | `cancelled`.
- `bracketSize`: 4 | 8 | 16.
- Hecho si: compilan; documentados en README.

### P0.4 — Lista + crear + unirse a torneo (mock)

- Lista (filtro juego + estado).
- Crear: título, juego, bracketSize, descripción.
- Unirse / salir mientras `open` (user id mock si no hay Auth).
- Detalle: inscritos + estado.
- Hecho si: flujo completo con mocks en emulador.

### P0.5 — Generador de bracket + UI (mock)

- Al iniciar (`open` → `in_progress`): generar partidos round 1.
- Reglas: eliminación simple; rellenar hasta `bracketSize` con **byes**; documentar seeding (orden de inscripción O shuffle — elige uno y escríbelo en README).
- Vista de bracket usable en móvil (scroll horizontal OK).
- Host marca ganador → avanza.
- Cerrar torneo → mostrar campeón.
- Hecho si: torneo mock tamaño 4 completo de punta a punta.

**Parar y sincronizar tras P0:** demo de brackets; confirmar que Adrián usa tus ids.

---

## 4. P1 — Persistencia Supabase (tras Auth de Jaime + keys)

### P1.1 — Migraciones solo de tus tablas

- SQL de `games`, `tournaments`, `tournament_players`, `bracket_matches` (sección 6).
- Seed de `games` con los ids de P0.1.
- RLS: lectura pública de juegos activos/torneos abiertos; escrituras acotadas a host/jugador.

### P1.2 — Repositorios → Supabase

- Sustituir mocks; mismas interfaces.
- `host_id` / `user_id` de sesión real.

### P1.3 — Seguridad al iniciar torneo

- Solo el host inicia.
- Rechazar si 0 jugadores; permitir menos que `bracketSize` con byes.

---

## 5. P2 — Endurecimiento

- Cancelar torneo (host).
- Mejores vacíos/errores (UI en español).
- No editar brackets terminados.
- Opcional: resumen legible del bracket para capturas de la memoria TFG.
- Solo stubs: `// TODO(phase2): OCR verify result screenshot`

---

## 6. Modelo de datos (tus tablas)

### `games`

`id text PK`, `name text`, `short_name text`, `max_team_size int`, `active bool`

### `tournaments`

`id uuid PK`, `game_id text`, `host_id uuid`, `title text`, `description text?`, `bracket_size int`, `status text`, `created_at timestamptz`

### `tournament_players`

`tournament_id uuid`, `user_id uuid`, `seed int?`, `joined_at timestamptz`, unique `(tournament_id, user_id)`

### `bracket_matches`

`id uuid PK`, `tournament_id uuid`, `round int`, `position int`, `player1_id uuid?`, `player2_id uuid?`, `winner_id uuid?`, `status text` (`pending`|`done`)

---

## 7. Algoritmo de bracket (MVP — implementar tal cual)

1. Solo eliminación simple.
2. `bracket_size` ∈ {4, 8, 16}.
3. Al iniciar: jugadores (orden = join time O shuffle — documentar). Si `count < bracket_size`, el resto son byes (`null` → auto-avance).
4. Rondas: `1` = primera, luego `2`, … hasta campeón.
5. `winner_id` rellena el siguiente slot; final con ganador → torneo `finished`.

Para agentes: función pura Dart `List<BracketMatch> generateBracket({required List<String> playerIds, required int bracketSize})` + tests si es posible.

---

## 8. Dependencias

| Necesitas | De | Si falta |
|---|---|---|
| Auth user id | Jaime | Mock `local-jorge-dev` |
| Nombres | Jaime profiles | Placeholders |
| Reseñas post-partido | Adrián | No bloquea MVP C |

| Entregas | A |
|---|---|
| **Ids de juego estables + catálogo (P0.1)** | Filtros de Adrián / app entera |
| Widget selector | Adrián + Jaime |
| Torneo con bracket MVP | Demo / memoria TFG |

---

## 9. Definition of Done — MVP módulo C

- [ ] P0.1 publicado y documentado (ids congelados).
- [ ] Crear/listar/unirse (mock y luego real).
- [ ] Bracket 4 u 8 completable hasta campeón.
- [ ] `flutter analyze` limpio en tus carpetas.
- [ ] `lib/features/tournaments/README.md` con reglas y estados.
- [ ] Sin Riot/OCR (solo stubs).

---

## 10. Fuera de alcance

LFG/chat/reseñas/Auth UI, Riot, OCR, iOS, schema de Adrián.

---

## 11. Primer prompt para el agente (copiar/pegar)

> Lee `docs/equipo/ONBOARDING-agentes.md` y `docs/equipo/companero-C-torneos.md`. Confirma `dart_defines.json` (WhatsApp; no inventes keys). P0.1 ya está en main: implementa Jorge P0.2 (selector) y luego P0.3. Solo toca `lib/features/games` y `lib/features/tournaments`. Ejecuta `flutter analyze`. Commit con `feat(games): …` / `feat(tournaments): …`.
