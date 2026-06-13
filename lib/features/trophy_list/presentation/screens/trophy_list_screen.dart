import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/trophy_list_provider.dart';
import '../providers/trophy_list_state.dart';
import '../widgets/trophy_card.dart';

class TrophyListScreen extends ConsumerWidget {
  final String gameId;
  const TrophyListScreen({super.key, required this.gameId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(trophyListProvider(gameId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Troféus'),
        bottom: state.status == TrophyListStatus.loaded
            ? PreferredSize(
                preferredSize: const Size.fromHeight(4),
                child: LinearProgressIndicator(
                  value: state.totalCount == 0
                      ? 0
                      : state.completedCount / state.totalCount,
                  backgroundColor: AppColors.border,
                  valueColor: const AlwaysStoppedAnimation(AppColors.platinum),
                  minHeight: 4,
                ),
              )
            : null,
      ),
      body: switch (state.status) {
        TrophyListStatus.initial || TrophyListStatus.loading => const Center(
            child: CircularProgressIndicator(color: AppColors.platinum)),
        TrophyListStatus.error => Center(
            child: Text(state.errorMessage ?? 'Erro desconhecido',
                style: AppTextStyles.bodySecondary)),
        TrophyListStatus.loaded => Column(
            children: [
              // Banner missables
              if (state.hasMissables)
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  color: AppColors.missable.withValues(alpha: 0.12),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          color: AppColors.missable, size: 18),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Este jogo tem troféus missables. Leia o roadmap antes de avançar.',
                          style: AppTextStyles.missable,
                        ),
                      ),
                    ],
                  ),
                ),

              // Contador
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Text(
                      '${state.completedCount}/${state.totalCount} obtidos',
                      style: AppTextStyles.bodySecondary,
                    ),
                  ],
                ),
              ),

              // Lista
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: state.trophies.length,
                  itemBuilder: (context, index) {
                    final trophy = state.trophies[index];
                    return TrophyCard(
                      trophy: trophy,
                      onToggle: () => ref
                          .read(trophyListProvider(gameId).notifier)
                          .toggle(trophy.id),
                    );
                  },
                ),
              ),
            ],
          ),
      },
    );
  }
}
