class Match {
  final String id;
  final DateTime date;
  final String heroName;
  final String result; // 'Win' or 'Loss'
  final int kills;
  final int deaths;
  final int assists;
  final int gold;
  final int damage;
  final String duration;
  final String gameMode;

  Match({
    required this.id,
    required this.date,
    required this.heroName,
    required this.result,
    required this.kills,
    required this.deaths,
    required this.assists,
    required this.gold,
    required this.damage,
    required this.duration,
    required this.gameMode,
  });

  double get kda =>
      deaths == 0 ? (kills + assists).toDouble() : (kills + assists) / deaths;
}
