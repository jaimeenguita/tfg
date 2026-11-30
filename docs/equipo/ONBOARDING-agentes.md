# ONBOARDING — Adrián / Jorge (y sus agentes de IA)

**Repo:** https://github.com/jaimeenguita/tfg · rama `main`  
**Leer también:** `docs/equipo/reparto.md` + tu PDF/brief

## Estado del núcleo (Jaime) — ya en `main`

- Shell con tabs: Inicio / LFG / Torneos  
- Auth email/password + Google  
- Tabla `profiles` + editar perfil  
- Catálogo de juegos de Jorge (P0.1) con ids congelados (`GameIds`)

## Arranque (obligatorio)

```bash
git clone https://github.com/jaimeenguita/tfg.git
cd tfg
git checkout main && git pull
flutter pub get
```

1. Jaime envía `dart_defines.json` por **WhatsApp**.
2. Guárdalo en la **raíz del repo** (junto a `pubspec.yaml`). **No lo subas a git.**
3. Arranca:

```bash
flutter run --dart-define-from-file=dart_defines.json
```

4. Si **cambias** ese JSON, reenvíalo por WhatsApp a los otros dos.

Agentes: si falta el archivo → pedir al humano el JSON de WhatsApp; no inventar keys.

## Quién hace qué ahora

| Persona | Brief | Empezar por |
|---|---|---|
| Adrián | `docs/equipo/TFG-Adrian-B-Social-LFG.pdf` | P0.1 LFG (carpetas/modelos/UI). Usar `package:tfg/features/games/games.dart` |
| Jorge | `docs/equipo/TFG-Jorge-C-Torneos.pdf` | **P0.1 hecho.** Seguir con **P0.2** selector → torneos/brackets |

Ramas: `feature/b-…` (Adrián), `feature/c-…` (Jorge). Solo tocar carpetas propias.
