# TFG — Reparto de trabajo (3 integrantes)

**App:** tfg (nombre temporal)  
**Stack:** Flutter (Android) + Supabase (Auth, Postgres, Storage)  
**Repo:** https://github.com/jaimeenguita/tfg  
**Idioma código/commits:** English · **Comunicación:** Spanish

## Decisiones de producto (congeladas para MVP)

| Tema | Decisión |
|---|---|
| Plataforma | Solo Android de momento |
| Juegos | Multi-juego (LoL, Valorant, EA FC, Fortnite, Rocket League). Si hay que priorizar UI de un juego: **LoL** |
| Matchmaking | (A) Lista + filtros + chat · (B) Emparejamiento automático |
| Reseñas | Estrellas + texto; **recomendadas**, no obligatorias |
| Torneos | Brackets |
| Auth | Email/password + Google |
| Riot API / stats | **Fase 2** |
| IA / OCR capturas | **Fase 2** |
| Supabase project IDs | **TODO** (no hardcodear secrets) |

## MVP (orden)

1. Auth + perfil  
2. Buscar equipo (lista/filtros) + chat  
3. Emparejamiento automático (v1 simple)  
4. Reseñas  
5. Torneos con brackets  
6. (Después) Riot + OCR

## Integrantes y ownership

| Rol | Persona | Carpetas `lib/` | Tablas Supabase (ownership) |
|---|---|---|---|
| **A — Núcleo / plataforma** | **Jaime** | `app/`, `shared/`, `features/auth/`, `features/profile/` | `profiles`, auth wiring |
| **B — Social / LFG** | Compañero B | `features/lfg/`, `features/chat/`, `features/matchmaking/`, `features/reviews/` | `lfg_posts`, `conversations`, `messages`, `reviews` |
| **C — Torneos** | Compañero C | `features/tournaments/`, `features/games/` | `games`, `tournaments`, `tournament_players`, `bracket_matches` |

Cada uno es **dueño** de su carpeta y tablas: nadie mergea cambios grandes en carpetas ajenas sin avisar.

## Contratos entre módulos (APIs internas)

- **Profile** expone: `userId`, `displayName`, `avatarUrl`, `favouriteGames[]` con `gameId` + `rankLabel` (manual en MVP).
- **LFG** consume Profile + Games; no escribe en `profiles` salvo lectura.
- **Chat** se abre desde un LFG post o un match automático (`conversationId`).
- **Reviews** apuntan a `revieweeId` + opcional `sessionId` / `tournamentId`.
- **Tournaments** usan `games` y listan jugadores por `profileId`.

## Git

- Rama `main` protegida en la práctica: solo merges revisados.
- Ramas: `feature/<inicial>-<tema>` (ej. `feature/b-lfg-filters`).
- Commits cortos en inglés, un tema por commit.
- Nunca subir `.env`, service-role keys, ni `google-services` secrets.

## Sync semanal (recomendado)

1. ¿Qué mergeaste esta semana?  
2. ¿Bloqueos (Auth, schema, UI)?  
3. ¿Cambios de contrato Profile / Games?
