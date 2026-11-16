# TFG — Guía integrante B · Social / LFG / Chat / Reseñas

**Para:** Compañero B (sustituye este nombre por el tuyo)  
**App:** tfg · Flutter Android + Supabase  
**Repo:** https://github.com/jaimeenguita/tfg  
**Dueño del núcleo (Auth, Profile, shell):** Jaime  

Lee también `docs/equipo/reparto.md` (visión global).

---

## 1. Tu responsabilidad

Eres dueño de la parte **social / búsqueda de equipo**:

1. **LFG (Looking For Group):** lista de anuncios + filtros (juego, rango, rol, modo).
2. **Chat** ligado a un anuncio LFG o a un emparejamiento.
3. **Emparejamiento automático (v1):** cola simple que empareja por juego + rango aproximado.
4. **Reseñas:** estrellas (1–5) + texto; recomendadas, no obligatorias.

No implementas Auth, Profile ni Torneos (salvo consumir datos públicos de perfil/juegos).

---

## 2. Setup (hazlo el día 1)

### Requisitos

- Git + cuenta GitHub con acceso al repo
- Flutter SDK (misma major que el equipo; preguntad a Jaime la versión)
- Android Studio / emulador o móvil en modo desarrollador
- VS Code o Cursor + extensión Dart/Flutter
- Acceso al proyecto Supabase del equipo (Jaime os pasa URL + anon key por canal privado, **nunca por Discord público ni commits**)

### Clonar y arrancar

```bash
git clone https://github.com/jaimeenguita/tfg.git
cd tfg
flutter pub get
flutter run
```

Crea tu rama:

```bash
git checkout -b feature/b-lfg-list
```

### Variables de entorno

Usad el mismo método que acuerde Jaime (`--dart-define` o `.env` local ignorado por git):

- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`

No copies keys a capturas de pantalla de la memoria del TFG.

---

## 3. Carpetas que te pertenecen

```
lib/features/lfg/
lib/features/chat/
lib/features/matchmaking/
lib/features/reviews/
```

Podéis crear subcarpetas `data/`, `domain/`, `presentation/` si os ayuda, pero **mantened el prefijo `features/<modulo>/`**.

Consumís (solo lectura / APIs públicas del núcleo):

```
lib/features/profile/   # modelos públicos de usuario
lib/features/games/     # catálogo (dueño: integrante C); si aún no existe, mock acordado
lib/shared/             # cliente Supabase, theme, widgets comunes
```

---

## 4. Pantallas MVP (checklist)

### LFG

- [ ] Lista de posts LFG (pull-to-refresh)
- [ ] Filtros: juego, rango, rol (texto libre o enum), “busca duo/trio/full”
- [ ] Crear post (juego, rango propio, mensaje, slots)
- [ ] Detalle del post + botón “Contactar” → abre / crea chat
- [ ] Mis posts (editar / cerrar)

### Chat

- [ ] Lista de conversaciones del usuario
- [ ] Hilo de mensajes en tiempo real (Supabase Realtime o polling al inicio)
- [ ] Enviar texto
- [ ] Estado vacío y error claros

### Emparejamiento automático

- [ ] Pantalla “Match automático”: elegir juego + rango + rol
- [ ] Entrar en cola / cancelar
- [ ] Al emparejar: crear conversación grupal o 1:1 según tamaño
- [ ] v1 puede ser **FIFO + mismo juego + rango ±1**; documentad la regla en un README de la feature

### Reseñas

- [ ] Formulario: estrellas + comentario (opcional el texto si hay estrellas, o ambos recomendados)
- [ ] Lista de reseñas en perfil ajeno (coordinar UI con Jaime)
- [ ] No obligar al cerrar chat; mostrar CTA “¿Cómo fue jugar con X?”

---

## 5. Modelo de datos (propuesta — validar con Jaime antes de migrar)

### `lfg_posts`

| Columna | Tipo | Notas |
|---|---|---|
| id | uuid PK | |
| author_id | uuid → profiles | |
| game_id | text/uuid | |
| rank_label | text | manual MVP |
| role_label | text | |
| message | text | |
| slots_needed | int | |
| status | text | open / closed |
| created_at | timestamptz | |

### `conversations`

| Columna | Tipo | Notas |
|---|---|---|
| id | uuid PK | |
| kind | text | lfg / auto_match |
| created_by | uuid | |
| created_at | timestamptz | |

### `conversation_members`

| Columna | Tipo |
|---|---|
| conversation_id | uuid |
| user_id | uuid |

### `messages`

| Columna | Tipo |
|---|---|
| id | uuid PK |
| conversation_id | uuid |
| sender_id | uuid |
| body | text |
| created_at | timestamptz |

### `match_queue` (auto)

| Columna | Tipo | Notas |
|---|---|---|
| id | uuid PK | |
| user_id | uuid | |
| game_id | text | |
| rank_label | text | |
| role_label | text | |
| status | text | waiting / matched / cancelled |
| matched_conversation_id | uuid nullable | |
| created_at | timestamptz | |

### `reviews`

| Columna | Tipo | Notas |
|---|---|---|
| id | uuid PK | |
| reviewer_id | uuid | |
| reviewee_id | uuid | |
| rating | int 1–5 | |
| comment | text nullable | |
| created_at | timestamptz | |
| Unique(reviewer_id, reviewee_id, context?) | | Evitar spam; definir con el equipo |

**RLS:** cada usuario lee lo necesario; escribe solo sus posts/mensajes/reseñas. Pedid a Jaime revisión de policies antes de producción.

---

## 6. Contratos con el resto

| Necesitas de… | Qué |
|---|---|
| Jaime (A) | Login funcionando, `profiles` con nombre/avatar, cliente Supabase, navegación (tabs/routes) |
| Compañero C | Tabla/catálogo `games` (ids estables). Si no está listo: mock local con los 5 juegos y sustituir después |

| Tú entregas a… | Qué |
|---|---|
| Jaime | Widget o ruta “Reseñas del usuario X”, rating medio si lo calculáis |
| C | Opcional: reseñar tras torneo (fase posterior); no bloquea su MVP de brackets |

---

## 7. Criterios de “hecho” (MVP B)

1. Usuario logueado publica un LFG, otro lo filtra y lo contacta por chat.  
2. Dos usuarios en cola auto del mismo juego reciben una conversación.  
3. Un usuario puede dejar estrellas + texto a otro; se ve en perfil.  
4. `flutter analyze` sin errores nuevos en tus carpetas.  
5. README corto en `lib/features/lfg/README.md` explicando filtros y regla del match automático.

---

## 8. Fuera de alcance (no lo hagáis aún)

- Riot API / stats en vivo  
- OCR / IA de capturas  
- iOS  
- Torneos / brackets (integrante C)

---

## 9. Comunicación

- Avisad en el grupo al abrir PR hacia `main`.  
- Si necesitáis cambiar columnas de `profiles` o `games`, **issue + acuerdo** antes.  
- Dudas de Flutter/Supabase: documentad la pregunta; Jaime centraliza el núcleo.

**Orden sugerido de trabajo:** LFG lista → crear post → chat → reseñas → match automático.
