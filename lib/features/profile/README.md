# Profile (owner: Jaime, module A)

## Public API

```dart
import 'package:tfg/features/profile/profile.dart';

final summary = await ProfileRepository().getById(userId);
```

`ProfileSummary`: `id`, `displayName`, `avatarUrl`, `bio`, `favouriteGames[{gameId, rankLabel}]`.

## Database

- Table `public.profiles` (RLS on). Migration: `supabase/migrations/20261130120000_create_profiles.sql`.
- Trigger creates a row on `auth.users` insert.
- `ProfileRepository.ensureCurrentProfile()` upserts if the trigger missed.

## UI

- Home tab loads the current profile.
- Edit screen updates name, bio, favourite games (Jorge `GameIds`).
