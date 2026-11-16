# TFG — Guía integrante C · Juegos / Torneos / Brackets

**Para:** Compañero C (sustituye este nombre por el tuyo)  
**App:** tfg · Flutter Android + Supabase  
**Repo:** https://github.com/jaimeenguita/tfg  
**Dueño del núcleo (Auth, Profile, shell):** Jaime  

Lee también `docs/equipo/reparto.md` (visión global).

---

## 1. Tu responsabilidad

Eres dueño de **catálogo de juegos** y **torneos con brackets**:

1. **Games:** listado de juegos soportados (multi-juego; plantilla de referencia = League of Legends).
2. **Torneos:** crear, listar, unirse, ver detalle.
3. **Brackets:** generación y visualización de eliminatorias (single elimination en MVP).
4. **Huecos fase 2:** stubs comentados para OCR de resultados y Riot (sin implementar aún).

No implementas Auth, Profile, LFG, Chat ni Reseñas (salvo leer perfil para mostrar inscritos).

---

## 2. Setup (hazlo el día 1)

### Requisitos

- Git + GitHub con acceso al repo
- Flutter SDK (misma versión que el equipo)
- Android Studio / emulador o dispositivo
- VS Code o Cursor + Dart/Flutter
- Credenciales Supabase (URL + anon key) por canal privado vía Jaime

### Clonar y arrancar

```bash
git clone https://github.com/jaimeenguita/tfg.git
cd tfg
flutter pub get
flutter run
```

Rama de trabajo:

```bash
git checkout -b feature/c-tournaments-list
```

### Variables

- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`

Sin secrets en el repo ni en la memoria del TFG en claro.

---

## 3. Carpetas que te pertenecen

```
lib/features/games/
lib/features/tournaments/
```

Estructura sugerida por feature:

```
lib/features/tournaments/
  data/
  domain/
  presentation/
  README.md
```

Consumís:

```
lib/features/profile/   # nombre/avatar de inscritos
lib/shared/             # Supabase client, theme, routing hooks
```

El integrante B (LFG) **depende** de tus `game_id` estables: publica pronto un seed de los 5 juegos.

---

## 4. Pantallas MVP (checklist)

### Games

- [ ] Fuente única de verdad: tabla `games` o constante versionada + sync
- [ ] Seed inicial: LoL, Valorant, EA FC, Fortnite, Rocket League
- [ ] Campos útiles: `id`, `name`, `short_name`, `icon_url` (opcional), `max_team_size` (ej. LoL 5)
- [ ] Pantalla o selector reutilizable “Elegir juego” (para que B y A lo usen)

### Torneos

- [ ] Lista de torneos (filtros: juego, estado open/in_progress/finished)
- [ ] Crear torneo (host): juego, nombre, tamaño bracket (4/8/16), fechas opcionales, descripción
- [ ] Unirse / abandonar (si open)
- [ ] Detalle: inscritos, estado, CTA “Ver bracket”
- [ ] Solo el host (o admin) puede pasar de `open` → `in_progress` (genera bracket)

### Brackets

- [ ] Al iniciar: generar emparejamientos round 1 (bye si número impar / rellenar a potencia de 2)
- [ ] UI de bracket legible en móvil (scroll horizontal OK)
- [ ] Registrar ganador de un match (host en MVP)
- [ ] Avance automático al siguiente round
- [ ] Marcar torneo `finished` y mostrar campeón

---

## 5. Modelo de datos (propuesta — validar con Jaime)

### `games`

| Columna | Tipo | Notas |
|---|---|---|
| id | text PK | ej. `lol`, `valorant` |
| name | text | |
| short_name | text | |
| max_team_size | int | |
| active | bool | |

### `tournaments`

| Columna | Tipo | Notas |
|---|---|---|
| id | uuid PK | |
| game_id | text → games | |
| host_id | uuid → profiles | |
| title | text | |
| description | text nullable | |
| bracket_size | int | 4 / 8 / 16 |
| status | text | open / in_progress / finished / cancelled |
| created_at | timestamptz | |

### `tournament_players`

| Columna | Tipo | Notas |
|---|---|---|
| tournament_id | uuid | |
| user_id | uuid | |
| seed | int nullable | |
| joined_at | timestamptz | |
| Unique(tournament_id, user_id) | | |

### `bracket_matches`

| Columna | Tipo | Notas |
|---|---|---|
| id | uuid PK | |
| tournament_id | uuid | |
| round | int | 1 = primera ronda |
| position | int | orden en el round |
| player1_id | uuid nullable | bye = null |
| player2_id | uuid nullable | |
| winner_id | uuid nullable | |
| status | text | pending / done |

**RLS:** lectura amplia de torneos públicos; escritura de creación/join acotada al usuario; reportar ganador solo host en MVP.

---

## 6. Reglas de bracket (MVP)

1. Single elimination.  
2. `bracket_size` potencia de 2; si hay menos inscritos al iniciar, **byes** en round 1.  
3. No reordenar seeds de forma compleja al inicio (orden de inscripción o aleatorio documentado).  
4. El host marca el ganador de cada `bracket_match`; eso rellena el slot del siguiente round.  
5. Fase 2: validación por captura/OCR — dejad un TODO en código (`// TODO(phase2): OCR verify`) sin bloquear el MVP.

---

## 7. Contratos con el resto

| Necesitas de… | Qué |
|---|---|
| Jaime (A) | Auth, `profiles`, navegación, tema, cliente Supabase |
| Compañero B | Nada bloqueante para tu MVP; más adelante enlace “reseñar rival de torneo” |

| Tú entregas a… | Qué |
|---|---|
| B (y A) | IDs estables de `games` + widget/selector de juego |
| Memoria TFG | Capturas de lista, detalle y bracket |

---

## 8. Criterios de “hecho” (MVP C)

1. Existen los 5 juegos en catálogo con ids estables.  
2. Host crea torneo de tamaño 4 u 8, otros se unen.  
3. Al iniciar se genera bracket visible.  
4. Se puede completar el torneo hasta un campeón.  
5. `flutter analyze` limpio en tus carpetas.  
6. `lib/features/tournaments/README.md` con reglas de bracket y estados.

---

## 9. Fuera de alcance (aún)

- Riot ID / stats en vivo  
- OCR / IA de capturas y bans  
- Chat dentro del torneo (podéis reutilizar chat de B más adelante)  
- iOS  
- LFG / reseñas (integrante B)

---

## 10. Orden sugerido de trabajo

1. Seed `games` + selector  
2. CRUD lista/crear/unirse torneo  
3. Generación bracket + UI  
4. Reportar ganadores + cerrar torneo  
5. Pulido móvil (scroll, estados vacíos)

**Primera entrega útil para el equipo:** el seed de juegos (B lo necesita para filtros LFG).
