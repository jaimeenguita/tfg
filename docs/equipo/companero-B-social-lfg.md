# BRIEF PARA AGENTE — Adrián (B) · Social / LFG / Chat / Match / Reseñas

**Pasa este documento completo al agente de IA de programación.**  
**Dueño humano:** Adrián  
**Repo:** https://github.com/jaimeenguita/tfg  
**Leer antes:** `docs/equipo/ONBOARDING-agentes.md` + `docs/equipo/reparto.md`

### Arranque rápido (WhatsApp + git)

1. `git pull` en `main`.
2. Recibir `dart_defines.json` de Jaime por WhatsApp → guardarlo en la raíz del repo (gitignored).
3. `flutter run --dart-define-from-file=dart_defines.json`
4. Si cambias el JSON → reenviarlo por WhatsApp al equipo.
5. Núcleo listo: Auth, perfiles, tabs LFG/Torneos, `GameIds` en `package:tfg/features/games/games.dart`.

---

## 0. Identidad del agente y reglas duras

Implementas el **módulo B** de la app Flutter Android `tfg`.

**SOLO puedes escribir en:**

```
lib/features/lfg/
lib/features/chat/
lib/features/matchmaking/
lib/features/reviews/
```

**Puedes leer (sin apropiarte del ownership):**

```
lib/features/profile/     # Jaime — campos públicos de perfil
lib/features/games/       # Jorge — ids estables de juegos
lib/shared/               # Jaime — cliente supabase / tema si existe
lib/app/                  # Jaime — rutas si dejó hooks; si no, navegación local de la feature
```

**NO debes:**

- Editar `features/auth/`, el schema de `features/profile/`, `features/tournaments/` ni el catálogo fuente de Jorge.
- Inventar `game_id`. Usa `GameIds` / `LocalGamesRepository` de Jorge (`import 'package:tfg/features/games/games.dart';`).
- Implementar Riot API, OCR, iOS ni sistemas de ban.
- Subir secrets, `dart_defines.json`, service-role keys ni `.env`.
- Reordenar o saltarte las tareas **P0**.

**Idioma:** código/comentarios/commits en **inglés**; textos de UI en **español**.

---

## 1. Objetivo del módulo

Que los jugadores puedan: (1) publicar/buscar anuncios LFG con filtros, (2) chatear, (3) usar una cola de match automático simple, (4) dejar reseñas opcionales (estrellas + texto).

---

## 2. Procedimiento (cada sesión)

1. Confirmar `dart_defines.json` en la raíz (WhatsApp). Si falta → pedirlo; no inventar keys.
2. `git checkout main && git pull`
3. `git checkout -b feature/b-<tema>` (un tema por rama)
4. `flutter pub get`
5. Implementar la **siguiente tarea P0 pendiente** (luego P1, luego P2)
6. `flutter analyze`
7. Commit solo de tus rutas: `feat(lfg): …` / `feat(chat): …` / etc.
8. Push; PR o merge tras revisión de Adrián
9. Indicar en la descripción del PR qué ítems de la checklist quedan hechos

Auth/Supabase del núcleo **ya existen**. Puedes usar sesión real. Para P0 de UI sigue siendo válido mockear *tus* tablas detrás de interfaces (`LfgRepository`, etc.) hasta que hagas migraciones P1.

---

## 3. HACER YA — P0 (inmediato, desbloquea demo)

Ejecutar en este orden exacto. Una rama por tarea si es posible.

### P0.1 — Esqueletos de features + contratos en README

- Crear bajo cada feature propia: `data/`, `domain/`, `presentation/` (placeholders OK).
- En `lib/features/lfg/README.md`: filtros, campos del post, estado `open|closed`.
- Hecho si: existen carpetas; READMEs indican dueño = Adrián.

### P0.2 — Modelos de dominio (Dart puro)

- Modelos: `LfgPost`, `Conversation`, `ChatMessage`, `MatchQueueEntry`, `Review`.
- Campos alineados con la sección 5 (aunque aún no haya persistencia).
- Hecho si: compilan; no hace falta UI.

### P0.3 — UI lista LFG + filtros con datos mock

- Pantalla lista (5–10 posts mock de varios juegos).
- Filtros: `gameId`, `rankLabel` (texto), `roleLabel` (texto), estado open.
- Estados vacío / carga / error.
- Hecho si: corre en emulador Android; los filtros cambian la lista; **sin Supabase**.

### P0.4 — UI crear post LFG (guardado mock)

- Formulario: juego (dropdown con ids de Jorge), rango, rol, mensaje, slotsNeeded.
- Guardar en repo mock; aparece en la lista.
- Hecho si: crear → la lista se actualiza en la sesión.

### P0.5 — Shell de chat (hilo mock)

- Desde detalle LFG: “Contactar” abre conversación.
- Mensajes mock; enviar añade en local.
- Hecho si: LFG → chat → enviar mensaje en local.

**Parar y sincronizar tras P0:** demo a Jaime/Jorge. Luego P1 cuando exista Auth, o seguir con mocks.

---

## 4. P1 — Backend real (tras Auth de Jaime + keys Supabase)

### P1.1 — Repositorios Supabase

- Sustituir mocks para `lfg_posts` y tablas de chat.
- Cliente compartido de `lib/shared/` si Jaime lo añadió; si no, inyectar sin hardcodear secrets (`String.fromEnvironment` / dotenv ignorado por git).

### P1.2 — Mensajes Realtime o polling

- Preferir Realtime en `messages`; alternativa: poll cada pocos segundos.

### P1.3 — Reseñas

- Formulario: 1–5 estrellas + comentario opcional; CTA “recomendado”, nunca bloqueante.
- Lista en perfil ajeno: widget embebible o ruta `/reviews/:userId`.
- Anti-spam básico: una reseña por pareja y día (documentar).

### P1.4 — Match automático v1

- Pantalla: juego + rango + rol → entrar en `match_queue`.
- Regla (documentar en README): mismo `gameId`, rango igual o adyacente (o exacto en v1), FIFO.
- Al emparejar: crear conversación + miembros; cerrar filas de cola.
- Botón cancelar cola.

---

## 5. P2 — Endurecimiento

- Pull-to-refresh, paginación si hace falta.
- Cerrar/archivar posts propios.
- Validación + errores visibles en español.
- Tests unitarios de filtros y regla de match (valioso, opcional).

---

## 6. Modelo de datos (tus tablas)

### `lfg_posts`

`id uuid PK`, `author_id uuid`, `game_id text`, `rank_label text`, `role_label text`, `message text`, `slots_needed int`, `status text`, `created_at timestamptz`

### `conversations`

`id uuid PK`, `kind text` (`lfg`|`auto_match`), `created_by uuid`, `created_at timestamptz`

### `conversation_members`

`conversation_id uuid`, `user_id uuid` (par único)

### `messages`

`id uuid PK`, `conversation_id uuid`, `sender_id uuid`, `body text`, `created_at timestamptz`

### `match_queue`

`id uuid PK`, `user_id uuid`, `game_id text`, `rank_label text`, `role_label text`, `status text` (`waiting`|`matched`|`cancelled`), `matched_conversation_id uuid?`, `created_at timestamptz`

### `reviews`

`id uuid PK`, `reviewer_id uuid`, `reviewee_id uuid`, `rating int 1..5`, `comment text?`, `created_at timestamptz`

**RLS:** cada usuario inserta/actualiza lo suyo; lectura según producto; nunca desactivar RLS.

---

## 7. Dependencias

| Necesitas | De | Si falta |
|---|---|---|
| Sesión / `user id` | Jaime | Mock `currentUserId = 'local-adrian-dev'` |
| Avatar/nombre | Jaime `profiles` | Placeholder |
| `game_id` estable | Jorge | Const temporal + TODO |
| Reseña post-torneo | Jorge | Fuera del MVP B |

| Entregas | A |
|---|---|
| LFG + chat + match + reseñas (mock → real) | Demo de equipo |
| Widget/API lista de reseñas | Pantalla perfil de Jaime |

---

## 8. Definition of Done — MVP módulo B

- [ ] P0.1–P0.5 hechos y demostrables con mock.
- [ ] Usuario A crea LFG; B filtra y abre chat (real o historia con dos users mock).
- [ ] Auto-match crea conversación (P1).
- [ ] Reseña estrellas+texto se envía y lista (P1).
- [ ] `flutter analyze` limpio en tus carpetas.
- [ ] READMEs de feature describen filtros + regla de match.

---

## 9. Fuera de alcance

Riot, OCR, brackets de torneo, UI de Auth, editar catálogo de Jorge, iOS.

---

## 10. Primer prompt para el agente (copiar/pegar)

> Lee `docs/equipo/ONBOARDING-agentes.md` y `docs/equipo/companero-B-social-lfg.md`. Confirma que existe `dart_defines.json` (WhatsApp; no inventes keys). Implementa Adrián módulo B P0.1 → P0.2 → P0.3. Solo toca `lib/features/lfg|chat|matchmaking|reviews`. Usa `GameIds` de Jorge. Ejecuta `flutter analyze`. Commit con `feat(lfg): …`.
