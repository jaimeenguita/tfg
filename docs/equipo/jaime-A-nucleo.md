# BRIEF PARA AGENTE — Jaime (A) · Núcleo / Auth / Perfil / Shell

**Pasa este documento completo al agente de IA de programación.**  
**Dueño humano:** Jaime  
**Repo:** https://github.com/jaimeenguita/tfg  
**Leer antes:** `docs/equipo/reparto.md`

---

## 0. Identidad del agente y reglas duras

Implementas el **módulo A** (núcleo) de la app Flutter Android `tfg`.

**Puedes escribir en:**

```
lib/app/
lib/shared/
lib/features/auth/
lib/features/profile/
lib/main.dart
pubspec.yaml   # solo deps compartidas (supabase_flutter, google_sign_in, etc.)
```

**NO implementes:** LFG, chat, matchmaking, reseñas, torneos, brackets, Riot, OCR.  
**SÍ puedes** dejar tabs/rutas placeholder hacia widgets de Adrián/Jorge cuando existan.

**Secrets:** nunca subir keys reales. Usar `SUPABASE_URL` + `SUPABASE_ANON_KEY` con `--dart-define` o `.env` ignorado. El proyecto Supabase sigue en **TODO** hasta que haya keys — stub de cliente detrás de una clase de config.

---

## 1. Objetivo

Desbloquear a Adrián y Jorge: sesión Auth, fila `profiles`, shell de la app, cliente Supabase compartido, tokens de tema.

---

## 2. Procedimiento

1. `git checkout main && git pull`
2. `git checkout -b feature/a-<tema>`
3. Siguiente tarea **P0**
4. `flutter analyze`
5. Commits `feat(auth): …` / `feat(profile): …`
6. Push / PR

---

## 3. HACER YA — P0

### P0.1 — Shell de app + esqueleto de tema

- Mover `MaterialApp` a `lib/app/`.
- Tema básico en `lib/shared/theme/`.
- Navegación inferior o drawer: **Inicio/Perfil**, **LFG** (placeholder), **Torneos** (placeholder).
- Hecho si: la app arranca; se ven los placeholders.

### P0.2 — Config + stub cliente Supabase

- `AppConfig` lee `SUPABASE_URL` / `SUPABASE_ANON_KEY` del entorno.
- Inicializar Supabase solo si hay valores; si no, camino claro de “config missing”.
- Hecho si: no hay keys hardcodeadas en el repo.

### P0.3 — Auth email/password + puerta de sesión

- Pantallas registro / login / logout.
- Gate: sin sesión → auth; con sesión → shell.
- Hecho si: flujo OK contra Supabase con keys; si no, documentar pasos de prueba.

### P0.4 — Google Sign-In

- Proveedor Google con Supabase (SHA de Android = ops humana — checklist en README).
- Hecho si: código listo; README con pasos de consola Android.

### P0.5 — Profiles

- Contrato: `id` (= auth user), `display_name`, `avatar_url?`, `bio?`, `favourite_games` jsonb `[{gameId, rankLabel}]`, timestamps.
- Crear perfil en primer login; pantalla editar propio.
- Modelo público `ProfileSummary` para Adrián/Jorge.
- Hecho si: editar/ver perfil; juegos favoritos usan ids de Jorge cuando exista catálogo.

---

## 4. P1

- Subida de avatar a Storage (opcional MVP+).
- Hooks/rutas tipadas para reseñas de Adrián y detalle de torneo de Jorge.
- RLS de `profiles` revisada y documentada.

---

## 5. Entregas que desbloquean al equipo

| Entrega | Desbloquea |
|---|---|
| Tabs del shell | Navegación Adrián/Jorge |
| Sesión `user.id` | Todas las escrituras |
| `ProfileSummary` | Cards LFG, roster de torneo |
| Cliente Supabase compartido | Su persistencia P1 |

---

## 6. Definition of Done — MVP módulo A

- [ ] P0.1–P0.5 hechos (Google puede ser “código + README” si falta SHA).
- [ ] Sin secrets en git.
- [ ] Adrián/Jorge pueden ejecutar la app y ver placeholders.
- [ ] `flutter analyze` limpio.

---

## 7. Primer prompt para el agente (copiar/pegar)

> Implementa el módulo A de Jaime P0.1 (shell y tema) del repo tfg según `docs/equipo/jaime-A-nucleo.md`. Solo toca `lib/app`, `lib/shared`, `lib/main.dart`. Añade tabs placeholder LFG y Torneos. Ejecuta `flutter analyze`. Commit `feat(app): …`.
