# Auth (owner: Jaime, module A)

## P0.2–P0.3

- `AppConfig` + `SupabaseBootstrap` live under `lib/shared/`.
- Email/password via `AuthRepository`.
- `AuthGate`: missing config → login → shell.

## Run with Supabase

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_ANON_OR_PUBLISHABLE_KEY
```

Never commit real keys. Project id is still team TODO.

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
