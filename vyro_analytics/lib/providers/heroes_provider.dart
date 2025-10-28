import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/hero.dart';

const uuid = Uuid();

final heroesProvider = Provider<List<Hero>>((ref) {
  return [
    Hero(
      id: uuid.v4(),
      name: 'Fanny',
      role: 'Assassin',
      speciality: 'Chase/Damage',
      winRate: 48,
      pickRate: 12,
      banRate: 45,
      tier: 'S',
      iconUrl: '🗡️',
    ),
    Hero(
      id: uuid.v4(),
      name: 'Ling',
      role: 'Assassin',
      speciality: 'Chase/Damage',
      winRate: 51,
      pickRate: 15,
      banRate: 38,
      tier: 'S',
      iconUrl: '⚔️',
    ),
    Hero(
      id: uuid.v4(),
      name: 'Gusion',
      role: 'Assassin',
      speciality: 'Burst/Damage',
      winRate: 49,
      pickRate: 18,
      banRate: 42,
      tier: 'S',
      iconUrl: '🔪',
    ),
    Hero(
      id: uuid.v4(),
      name: 'Valentina',
      role: 'Mage',
      speciality: 'Burst/Damage',
      winRate: 52,
      pickRate: 20,
      banRate: 55,
      tier: 'S+',
      iconUrl: '🔮',
    ),
    Hero(
      id: uuid.v4(),
      name: 'Chou',
      role: 'Fighter',
      speciality: 'Chase/Damage',
      winRate: 50,
      pickRate: 25,
      banRate: 35,
      tier: 'A',
      iconUrl: '👊',
    ),
    Hero(
      id: uuid.v4(),
      name: 'Benedetta',
      role: 'Assassin',
      speciality: 'Chase/Damage',
      winRate: 51,
      pickRate: 16,
      banRate: 40,
      tier: 'S',
      iconUrl: '🏹',
    ),
    Hero(
      id: uuid.v4(),
      name: 'Beatrix',
      role: 'Marksman',
      speciality: 'Damage/Reap',
      winRate: 49,
      pickRate: 14,
      banRate: 32,
      tier: 'A',
      iconUrl: '🎯',
    ),
    Hero(
      id: uuid.v4(),
      name: 'Pharsa',
      role: 'Mage',
      speciality: 'Poke/Burst',
      winRate: 53,
      pickRate: 10,
      banRate: 28,
      tier: 'S',
      iconUrl: '🦅',
    ),
  ];
});

final selectedRoleProvider = StateProvider<String?>((ref) => null);

final filteredHeroesProvider = Provider<List<Hero>>((ref) {
  final heroes = ref.watch(heroesProvider);
  final selectedRole = ref.watch(selectedRoleProvider);

  if (selectedRole == null || selectedRole == 'All') {
    return heroes;
  }

  return heroes.where((hero) => hero.role == selectedRole).toList();
});
