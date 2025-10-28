import 'package:flutter/material.dart';
import '../models/hero.dart' as hero_model;
import '../theme/app_theme.dart';

class HeroCard extends StatelessWidget {
  final hero_model.Hero hero;

  const HeroCard({super.key, required this.hero});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _getTierColor(hero.tier).withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Icon and Tier
          Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _getTierColor(hero.tier).withOpacity(0.3),
                  _getTierColor(hero.tier).withOpacity(0.1),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    hero.iconUrl,
                    style: const TextStyle(fontSize: 60),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getTierColor(hero.tier),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      hero.tier,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Hero Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hero.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    hero.role,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatColumn(
                        'WR',
                        '${hero.winRate}%',
                        AppTheme.successColor,
                      ),
                      _buildStatColumn(
                        'PR',
                        '${hero.pickRate}%',
                        AppTheme.primaryColor,
                      ),
                      _buildStatColumn(
                        'BR',
                        '${hero.banRate}%',
                        AppTheme.errorColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppTheme.textSecondaryColor,
          ),
        ),
      ],
    );
  }

  Color _getTierColor(String tier) {
    switch (tier) {
      case 'S+':
        return AppTheme.accentColor;
      case 'S':
        return AppTheme.primaryColor;
      case 'A':
        return AppTheme.successColor;
      case 'B':
        return AppTheme.warningColor;
      default:
        return AppTheme.textSecondaryColor;
    }
  }
}
