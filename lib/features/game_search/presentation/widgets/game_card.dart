import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/game.dart';

class GameCard extends StatelessWidget {
  final Game game;
  final VoidCallback onTap;

  const GameCard({super.key, required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            // Capa placeholder
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.surfaceAlt,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.sports_esports,
                  color: AppColors.textMuted, size: 28),
            ),
            const SizedBox(width: 16),

            // Informações
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(game.name, style: AppTextStyles.heading3),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(game.platform, style: AppTextStyles.caption),
                      const SizedBox(width: 12),
                      const Icon(Icons.emoji_events,
                          size: 12, color: AppColors.textMuted),
                      const SizedBox(width: 4),
                      Text('${game.totalTrophies} troféus',
                          style: AppTextStyles.caption),
                      const SizedBox(width: 12),
                      const Icon(Icons.schedule,
                          size: 12, color: AppColors.textMuted),
                      const SizedBox(width: 4),
                      Text('~${game.estimatedHours}h',
                          style: AppTextStyles.caption),
                    ],
                  ),
                  if (game.hasMissables) ...[
                    const SizedBox(height: 6),
                    const Row(
                      children: [
                        Icon(Icons.warning_amber_rounded,
                            size: 12, color: AppColors.missable),
                        SizedBox(width: 4),
                        Text('Tem missables', style: AppTextStyles.missable),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            const Icon(Icons.chevron_right, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}
