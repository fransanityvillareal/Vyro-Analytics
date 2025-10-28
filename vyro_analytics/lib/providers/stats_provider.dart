import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/player_stats.dart';
import 'matches_provider.dart';

final playerStatsProvider = Provider<PlayerStats>((ref) {
  final matches = ref.watch(matchesProvider);

  final totalMatches = matches.length;
  final wins = matches.where((m) => m.result == 'Win').length;
  final losses = totalMatches - wins;
  final winRate = totalMatches > 0 ? (wins / totalMatches * 100) : 0.0;

  final totalKills = matches.fold<int>(0, (sum, m) => sum + m.kills);
  final totalDeaths = matches.fold<int>(0, (sum, m) => sum + m.deaths);
  final totalAssists = matches.fold<int>(0, (sum, m) => sum + m.assists);

  final averageKDA =
      matches.isNotEmpty
          ? matches.map((m) => m.kda).reduce((a, b) => a + b) / matches.length
          : 0.0;

  return PlayerStats(
    totalMatches: totalMatches,
    wins: wins,
    losses: losses,
    winRate: winRate,
    averageKDA: averageKDA,
    totalKills: totalKills,
    totalDeaths: totalDeaths,
    totalAssists: totalAssists,
    mvpCount: 12,
    rank: 'Mythic',
    stars: 45,
  );
});
