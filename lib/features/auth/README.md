# Auth (owner: Jaime, module A)

## P0.2–P0.3

- `AppConfig` + `SupabaseBootstrap` live under `lib/shared/`.
- Email/password via `AuthRepository`.
- `AuthGate`: missing config → login → shell.

## Run with Supabase

Project ref: `uqwjjegpadswdnppsggr`.

```bash
cp dart_defines.example.json dart_defines.json
# put URL + publishable/anon key in dart_defines.json (gitignored)
flutter run --dart-define-from-file=dart_defines.json
```

Never commit real keys.

## Without keys

`flutter run` shows **Configuración pendiente**. Use **Continuar en modo UI (sin Auth)** for local UI work.

## Dashboard checklist (when project exists)

1. Create Supabase project.
2. Auth → Providers → Email enabled.
3. For local/dev, optionally disable “Confirm email” while testing.
4. Pass URL + anon/publishable key via `--dart-define`.

## Next

- P0.4 Google Sign-In
- P0.5 `profiles` table + edit screen
