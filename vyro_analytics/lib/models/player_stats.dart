class PlayerStats {
  final int totalMatches;
  final int wins;
  final int losses;
  final double winRate;
  final double averageKDA;
  final int totalKills;
  final int totalDeaths;
  final int totalAssists;
  final int mvpCount;
  final String rank;
  final int stars;

  PlayerStats({
    required this.totalMatches,
    required this.wins,
    required this.losses,
    required this.winRate,
    required this.averageKDA,
    required this.totalKills,
    required this.totalDeaths,
    required this.totalAssists,
    required this.mvpCount,
    required this.rank,
    required this.stars,
  });
}
