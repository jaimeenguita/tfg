import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tfg/features/profile/domain/favourite_game.dart';
import 'package:tfg/features/profile/domain/profile_summary.dart';
import 'package:tfg/shared/supabase/supabase_bootstrap.dart';

class ProfileRepository {
  ProfileRepository({SupabaseClient? client})
      : _client = client ?? SupabaseBootstrap.client;

  final SupabaseClient _client;

  Future<ProfileSummary?> getById(String userId) async {
    final row = await _client
        .from('profiles')
        .select(
          'id, display_name, avatar_url, bio, favourite_games',
        )
        .eq('id', userId)
        .maybeSingle();

    if (row == null) return null;
    return ProfileSummary.fromJson(row);
  }

  Future<ProfileSummary?> getCurrent() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    return getById(user.id);
  }

  /// Creates a row if the Auth trigger did not run (or failed).
  Future<ProfileSummary> ensureCurrentProfile() async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw StateError('No authenticated user');
    }

    final existing = await getById(user.id);
    if (existing != null) return existing;

    final displayName =
        user.email?.split('@').first ?? 'player';
    await _client.from('profiles').insert({
      'id': user.id,
      'display_name': displayName,
    });
    return (await getById(user.id))!;
  }

  Future<ProfileSummary> updateCurrent({
    required String displayName,
    String? bio,
    List<FavouriteGame>? favouriteGames,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw StateError('No authenticated user');
    }

    final payload = <String, dynamic>{
      'display_name': displayName.trim(),
      'bio': bio?.trim().isEmpty == true ? null : bio?.trim(),
    };
    if (favouriteGames != null) {
      payload['favourite_games'] =
          favouriteGames.map((g) => g.toJson()).toList();
    }

    await _client.from('profiles').update(payload).eq('id', user.id);
    return (await getById(user.id))!;
  }
}
