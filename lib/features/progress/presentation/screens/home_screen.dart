import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/active_games_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gamesAsync = ref.watch(activeGamesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Road to Platinum')),
      body: gamesAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.platinum)),
        error: (e, _) => const Center(
            child: Text('Erro ao carregar jogos',
                style: AppTextStyles.bodySecondary)),
        data: (games) => games.isEmpty
            ? const _EmptyHome()
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: games.length,
                itemBuilder: (context, index) {
                  final game = games[index];
                  return _ActiveGameCard(game: game);
                },
              ),
      ),
    );
  }
}

class _EmptyHome extends StatelessWidget {
  const _EmptyHome();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.sports_esports,
              size: 64, color: AppColors.textMuted),
          const SizedBox(height: 16),
          const Text('Nenhum jogo em andamento', style: AppTextStyles.heading3),
          const SizedBox(height: 8),
          const Text('Busque um jogo para começar sua jornada',
              style: AppTextStyles.bodySecondary),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => context.go('/search'),
            icon: const Icon(Icons.search, color: AppColors.platinum),
            label: const Text('Buscar jogo',
                style: TextStyle(color: AppColors.platinum)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.platinum),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveGameCard extends StatelessWidget {
  final ActiveGame game;
  const _ActiveGameCard({required this.game});

  @override
  Widget build(BuildContext context) {
    final percent = game.totalTrophies == 0
        ? 0.0
        : game.completedTrophies / game.totalTrophies;

    return GestureDetector(
      onTap: () => context.push('/game/${game.id}/trophies'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceAlt,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.sports_esports,
                      color: AppColors.textMuted, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(game.name, style: AppTextStyles.heading3),
                      const SizedBox(height: 2),
                      Text(game.platform, style: AppTextStyles.caption),
                    ],
                  ),
                ),
                Text(
                  '${game.completedTrophies}/${game.totalTrophies}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.platinum,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percent,
                backgroundColor: AppColors.border,
                valueColor: const AlwaysStoppedAnimation(AppColors.platinum),
                minHeight: 4,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${(percent * 100).toStringAsFixed(0)}% concluído',
              style: AppTextStyles.caption,
            ),
          ],
        ),
      ),
    );
  }
}
