# TFG — Guía integrante A · Núcleo (Jaime)

**Rol:** Plataforma / Auth / Profile / shell de la app  
**App:** tfg · Flutter Android + Supabase  
**Repo:** https://github.com/jaimeenguita/tfg  

Adrián (B) y Jorge (C) dependen de tu base. Prioriza desbloquearles.

---

## 1. Tu responsabilidad

1. Proyecto Flutter (Android), tema, navegación (tabs/routes).
2. Cliente Supabase + env (`SUPABASE_URL`, `SUPABASE_ANON_KEY`) sin secrets en git.
3. Auth: email/password + Google.
4. Profile: avatar, bio, juegos favoritos + rango manual (MVP).
5. Tabla `profiles` + RLS base; coordinación de migraciones.
6. Contratos públicos para Adrián y Jorge (modelos de perfil).
7. Mantener `CLAUDE.md` y convenciones de ramas.

Fuera de tu ownership diario: LFG/chat/reviews (B), torneos/brackets (C). Sí revisas PRs que toquen `shared/` o Auth.

---

## 2. Carpetas

```
lib/app/
lib/shared/
lib/features/auth/
lib/features/profile/
```

---

## 3. Checklist MVP A

- [ ] `flutter create` + Android run OK
- [ ] Login / registro email
- [ ] Google sign-in (config Android + Supabase provider)
- [ ] Pantalla perfil propia (editar)
- [ ] Ver perfil ajeno (mínimo: nombre, avatar, bio, juegos)
- [ ] Shell con rutas/tabs hacia módulos de Adrián y Jorge (placeholders OK)
- [ ] Documentar cómo B/C leen `profiles`

---

## 4. Tabla `profiles` (propuesta)

| Columna | Tipo |
|---|---|
| id | uuid PK (= auth.users.id) |
| display_name | text |
| avatar_url | text nullable |
| bio | text nullable |
| favourite_games | jsonb (lista `{game_id, rank_label}`) |
| created_at / updated_at | timestamptz |

RLS: cada user CRUD su fila; lectura pública de campos de perfil necesarios para LFG/torneos.

---

## 5. Desbloqueos para el equipo

| Entrega | Para quién |
|---|---|
| Auth estable + sesión | Adrián y Jorge |
| Seed/contrato de perfil | Adrián y Jorge |
| Tab placeholders LFG / Torneos | Adrián y Jorge pueden mergear UI |
| Decisión env (dart-define vs dotenv) | todos |

---

## 6. Fase 2 (no ahora)

Riot API, OCR/IA, iOS, ban pipeline.
