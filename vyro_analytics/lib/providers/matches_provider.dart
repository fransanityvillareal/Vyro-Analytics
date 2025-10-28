import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/match.dart';

const uuid = Uuid();

final matchesProvider = Provider<List<Match>>((ref) {
  final now = DateTime.now();
  return [
    Match(
      id: uuid.v4(),
      date: now.subtract(const Duration(hours: 2)),
      heroName: 'Fanny',
      result: 'Win',
      kills: 12,
      deaths: 3,
      assists: 8,
      gold: 12500,
      damage: 85000,
      duration: '18:45',
      gameMode: 'Ranked',
    ),
    Match(
      id: uuid.v4(),
      date: now.subtract(const Duration(hours: 5)),
      heroName: 'Ling',
      result: 'Win',
      kills: 15,
      deaths: 2,
      assists: 6,
      gold: 14200,
      damage: 92000,
      duration: '21:30',
      gameMode: 'Ranked',
    ),
    Match(
      id: uuid.v4(),
      date: now.subtract(const Duration(days: 1, hours: 3)),
      heroName: 'Gusion',
      result: 'Loss',
      kills: 8,
      deaths: 7,
      assists: 5,
      gold: 9800,
      damage: 68000,
      duration: '25:15',
      gameMode: 'Ranked',
    ),
    Match(
      id: uuid.v4(),
      date: now.subtract(const Duration(days: 1, hours: 6)),
      heroName: 'Valentina',
      result: 'Win',
      kills: 10,
      deaths: 4,
      assists: 12,
      gold: 11500,
      damage: 78000,
      duration: '22:40',
      gameMode: 'Ranked',
    ),
    Match(
      id: uuid.v4(),
      date: now.subtract(const Duration(days: 2)),
      heroName: 'Chou',
      result: 'Loss',
      kills: 6,
      deaths: 8,
      assists: 9,
      gold: 8900,
      damage: 55000,
      duration: '28:20',
      gameMode: 'Classic',
    ),
    Match(
      id: uuid.v4(),
      date: now.subtract(const Duration(days: 2, hours: 4)),
      heroName: 'Benedetta',
      result: 'Win',
      kills: 14,
      deaths: 5,
      assists: 7,
      gold: 13800,
      damage: 88000,
      duration: '19:55',
      gameMode: 'Ranked',
    ),
  ];
});
