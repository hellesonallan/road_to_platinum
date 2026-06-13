import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/game_search_provider.dart';
import '../providers/game_search_state.dart';
import '../widgets/game_card.dart';

class GameSearchScreen extends ConsumerStatefulWidget {
  const GameSearchScreen({super.key});

  @override
  ConsumerState<GameSearchScreen> createState() => _GameSearchScreenState();
}

class _GameSearchScreenState extends ConsumerState<GameSearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(gameSearchProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Buscar jogo')),
      body: Column(
        children: [
          // Campo de busca
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              style: AppTextStyles.body,
              decoration: InputDecoration(
                hintText: 'Nome do jogo...',
                hintStyle: AppTextStyles.bodySecondary,
                prefixIcon:
                    const Icon(Icons.search, color: AppColors.textMuted),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon:
                            const Icon(Icons.close, color: AppColors.textMuted),
                        onPressed: () {
                          _controller.clear();
                          ref.read(gameSearchProvider.notifier).search('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      const BorderSide(color: AppColors.platinum, width: 1.5),
                ),
              ),
              onChanged: (value) {
                setState(() {});
                ref.read(gameSearchProvider.notifier).search(value);
              },
            ),
          ),

          // Resultados
          Expanded(
            child: switch (state.status) {
              GameSearchStatus.initial => const _EmptyState(),
              GameSearchStatus.loading => const Center(
                  child: CircularProgressIndicator(color: AppColors.platinum)),
              GameSearchStatus.error => Center(
                  child: Text(state.errorMessage ?? 'Erro desconhecido',
                      style: AppTextStyles.bodySecondary)),
              GameSearchStatus.loaded => state.results.isEmpty
                  ? const _NoResults()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: state.results.length,
                      itemBuilder: (context, index) {
                        final game = state.results[index];
                        return GameCard(
                          game: game,
                          onTap: () =>
                              context.push('/game/${game.id}/trophies'),
                        );
                      },
                    ),
            },
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.sports_esports, size: 48, color: AppColors.textMuted),
          SizedBox(height: 16),
          Text('Busque pelo nome do jogo', style: AppTextStyles.bodySecondary),
        ],
      ),
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 48, color: AppColors.textMuted),
          SizedBox(height: 16),
          Text('Nenhum jogo encontrado', style: AppTextStyles.bodySecondary),
        ],
      ),
    );
  }
}
