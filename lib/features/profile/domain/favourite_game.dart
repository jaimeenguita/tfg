/// One favourite game entry stored in `profiles.favourite_games` JSON.
class FavouriteGame {
  const FavouriteGame({required this.gameId, required this.rankLabel});

  final String gameId;
  final String rankLabel;

  factory FavouriteGame.fromJson(Map<String, dynamic> json) {
    return FavouriteGame(
      gameId: json['gameId'] as String? ?? '',
      rankLabel: json['rankLabel'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'gameId': gameId,
        'rankLabel': rankLabel,
      };
}
