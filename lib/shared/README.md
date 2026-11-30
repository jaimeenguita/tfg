# Shared (owner: Jaime, module A)

- `config/app_config.dart` — `SUPABASE_URL` / `SUPABASE_ANON_KEY` from `--dart-define`.
- `supabase/supabase_bootstrap.dart` — init client only when config is present.
- `theme/` — colour tokens and `AppTheme`.
- `widgets/` — reusable UI (e.g. `FeaturePlaceholder`).
