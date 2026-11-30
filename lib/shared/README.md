# Shared (owner: Jaime, module A)

- `config/app_config.dart` — `SUPABASE_*` + `GOOGLE_WEB_CLIENT_ID` from `--dart-define`.
- `supabase/supabase_bootstrap.dart` — init client only when config is present.
- `auth/google_sign_in_bootstrap.dart` — init Google Sign-In when web client id is set.
- `theme/` — colour tokens and `AppTheme`.
- `widgets/` — reusable UI (e.g. `FeaturePlaceholder`).
