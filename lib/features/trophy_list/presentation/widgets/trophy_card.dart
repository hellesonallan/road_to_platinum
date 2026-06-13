import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/trophy.dart';

class TrophyCard extends StatelessWidget {
  final Trophy trophy;
  final VoidCallback onToggle;

  const TrophyCard({
    super.key,
    required this.trophy,
    required this.onToggle,
  });

  Color _typeColor() => switch (trophy.type) {
        TrophyType.bronze => AppColors.bronze,
        TrophyType.silver => AppColors.silver,
        TrophyType.gold => AppColors.gold,
        TrophyType.platinum => AppColors.platinum,
      };

  String _typeLabel() => switch (trophy.type) {
        TrophyType.bronze => 'Bronze',
        TrophyType.silver => 'Prata',
        TrophyType.gold => 'Ouro',
        TrophyType.platinum => 'Platina',
      };

  @override
  Widget build(BuildContext context) {
    final color = _typeColor();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: trophy.isMissable ? AppColors.missable : AppColors.border,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        onTap: () => context.push('/game/${trophy.gameId}/trophy/${trophy.id}'),
        leading: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emoji_events, color: color, size: 28),
            const SizedBox(height: 2),
            Text(_typeLabel(),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: color,
                )),
          ],
        ),
        title: Text(
          trophy.name,
          style: AppTextStyles.heading3.copyWith(
            color: trophy.isCompleted
                ? AppColors.textMuted
                : AppColors.textPrimary,
            decoration: trophy.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(trophy.description, style: AppTextStyles.caption),
            if (trophy.isMissable) ...[
              const SizedBox(height: 6),
              const Row(
                children: [
                  Icon(Icons.warning_amber_rounded,
                      size: 12, color: AppColors.missable),
                  SizedBox(width: 4),
                  Text('Missable', style: AppTextStyles.missable),
                ],
              ),
            ],
          ],
        ),
        trailing: GestureDetector(
          onTap: onToggle,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  trophy.isCompleted ? AppColors.success : Colors.transparent,
              border: Border.all(
                color: trophy.isCompleted
                    ? AppColors.success
                    : AppColors.textMuted,
                width: 2,
              ),
            ),
            child: trophy.isCompleted
                ? const Icon(Icons.check, size: 16, color: Colors.white)
                : null,
          ),
        ),
      ),
    );
  }
}
