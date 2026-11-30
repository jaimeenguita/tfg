# Auth (owner: Jaime, module A)

## Run with Supabase

Project ref: `uqwjjegpadswdnppsggr`.

**Team rule (WhatsApp):** Jaime shares `dart_defines.json` on WhatsApp. Download it into the repo root. If you change any value, send the file back on WhatsApp to the other two. Never commit it. Full protocol: `docs/equipo/reparto.md` and `CLAUDE.md`.

```bash
# after receiving dart_defines.json via WhatsApp into the repo root:
flutter run --dart-define-from-file=dart_defines.json
```

Template without secrets: `dart_defines.example.json`.

## Email / password

Enabled via Supabase Auth. For local testing you can disable **Confirm email** in  
Dashboard → Authentication → Providers → Email.

## Google Sign-In (P0.4) — checklist

Code is ready (`AuthRepository.signInWithGoogle`). You still need Google Cloud + Supabase provider config.

### Android values for this app

| Campo | Valor |
|---|---|
| Package name | `com.tfg.app.tfg` |
| Debug SHA-1 | `74:FE:BF:8E:1A:B8:CC:7D:78:13:ED:A6:A5:50:C7:ED:81:52:CB:8A` |

Regenerate SHA-1 if needed:

```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

### Steps (human / once)

1. [Google Cloud Console](https://console.cloud.google.com/) → create/select a project.
2. APIs & Services → Credentials:
   - Create **OAuth client ID → Android** (`com.tfg.app.tfg` + SHA-1 above).
   - Create **OAuth client ID → Web application** (this is `GOOGLE_WEB_CLIENT_ID`).
3. Supabase Dashboard → Authentication → Providers → **Google** → Enable.
   - Paste the **Web** client ID (and secret if the dashboard asks for client secret from the Web client).
   - Add the Web client ID under authorized Client IDs if the UI has that field.
4. Put the Web client ID in local `dart_defines.json`:

```json
{
  "SUPABASE_URL": "https://uqwjjegpadswdnppsggr.supabase.co",
  "SUPABASE_ANON_KEY": "…",
  "GOOGLE_WEB_CLIENT_ID": "xxxxx.apps.googleusercontent.com"
}
```

5. `flutter run --dart-define-from-file=dart_defines.json` → botón **Continuar con Google**.

Until step 4, the Google button stays disabled with a hint on the login screen.

### Troubleshooting

- Emulator must have a **Google account**: Settings → Passwords & accounts → Add account → Google.
- Prefer an AVD with **Google Play** (`google_apis_playstore`). The plugin is pinned to
  `google_sign_in` **6.x** because 7.x Credential Manager often fails on non-Play emulators
  (`No credentials available` even with an account).
- “Error 10 / DEVELOPER_ERROR”: wrong SHA-1 or package on the Android OAuth client.
- Supabase rejects token: Client ID in Supabase must be the **Web** client, not Android.
- Button still disabled: missing `GOOGLE_WEB_CLIENT_ID` or app not launched with `--dart-define-from-file`.

## Without keys

`flutter run` (no defines) → config screen → **Continuar en modo UI**.
