import 'package:tfg/features/profile/domain/favourite_game.dart';

/// Public profile shape for Adrián / Jorge (and own profile UI).
class ProfileSummary {
  const ProfileSummary({
    required this.id,
    required this.displayName,
    this.avatarUrl,
    this.bio,
    this.favouriteGames = const [],
  });

  final String id;
  final String displayName;
  final String? avatarUrl;
  final String? bio;
  final List<FavouriteGame> favouriteGames;

  factory ProfileSummary.fromJson(Map<String, dynamic> json) {
    final rawGames = json['favourite_games'];
    final games = <FavouriteGame>[];
    if (rawGames is List) {
      for (final item in rawGames) {
        if (item is Map<String, dynamic>) {
          games.add(FavouriteGame.fromJson(item));
        } else if (item is Map) {
          games.add(FavouriteGame.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }

    return ProfileSummary(
      id: json['id'] as String,
      displayName: (json['display_name'] as String?) ?? '',
      avatarUrl: json['avatar_url'] as String?,
      bio: json['bio'] as String?,
      favouriteGames: games,
    );
  }
}
