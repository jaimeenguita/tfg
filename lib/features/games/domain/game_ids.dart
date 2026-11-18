/// Frozen game ids shared by the whole app (LFG filters, profiles, tournaments).
///
/// Do not rename, remove or reuse any of these values.
abstract final class GameIds {
  static const lol = 'lol';
  static const valorant = 'valorant';
  static const eaFc = 'ea_fc';
  static const fortnite = 'fortnite';
  static const rocketLeague = 'rocket_league';

  static const all = [lol, valorant, eaFc, fortnite, rocketLeague];
}
