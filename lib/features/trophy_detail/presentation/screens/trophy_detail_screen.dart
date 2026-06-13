import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/trophy_detail_provider.dart';
import '../providers/trophy_detail_state.dart';

class TrophyDetailScreen extends ConsumerWidget {
  final String gameId;
  final String trophyId;

  const TrophyDetailScreen({
    super.key,
    required this.gameId,
    required this.trophyId,
  });

  Color _typeColor(String type) => switch (type) {
        'bronze' => AppColors.bronze,
        'silver' => AppColors.silver,
        'gold' => AppColors.gold,
        'platinum' => AppColors.platinum,
        _ => AppColors.textMuted,
      };

  String _typeLabel(String type) => switch (type) {
        'bronze' => 'Bronze',
        'silver' => 'Prata',
        'gold' => 'Ouro',
        'platinum' => 'Platina',
        _ => type,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(trophyDetailProvider(trophyId));

    return Scaffold(
      appBar: AppBar(title: const Text('Troféu')),
      body: switch (state.status) {
        TrophyDetailStatus.initial ||
        TrophyDetailStatus.loading =>
          const Center(
              child: CircularProgressIndicator(color: AppColors.platinum)),
        TrophyDetailStatus.error => Center(
            child: Text(state.errorMessage ?? 'Erro desconhecido',
                style: AppTextStyles.bodySecondary)),
        TrophyDetailStatus.loaded => _DetailBody(
            detail: state.detail!,
            typeColor: _typeColor(state.detail!.type),
            typeLabel: _typeLabel(state.detail!.type),
          ),
      },
    );
  }
}

class _DetailBody extends StatelessWidget {
  final dynamic detail;
  final Color typeColor;
  final String typeLabel;

  const _DetailBody({
    required this.detail,
    required this.typeColor,
    required this.typeLabel,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Icon(Icons.emoji_events, color: typeColor, size: 48),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(detail.name, style: AppTextStyles.heading2),
                  const SizedBox(height: 4),
                  Text(typeLabel,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: typeColor,
                      )),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (detail.isMissable)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.missable.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.missable),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning_amber_rounded,
                    color: AppColors.missable, size: 18),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Troféu missable — siga os passos com atenção.',
                    style: AppTextStyles.missable,
                  ),
                ),
              ],
            ),
          ),
        if (detail.isMissable) const SizedBox(height: 16),
        _Section(
          title: 'Descrição',
          child: Text(detail.description, style: AppTextStyles.body),
        ),
        if (detail.hint != null)
          _Section(
            title: 'Dica',
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surfaceAlt,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(detail.hint!, style: AppTextStyles.body),
            ),
          ),
        _Section(
          title: 'Passo a passo',
          child: Column(
            children:
                (detail.steps as List<String>).asMap().entries.map((entry) {
              final index = entry.key;
              final step = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: AppColors.platinum.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.platinum,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(step, style: AppTextStyles.body),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.heading3),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
