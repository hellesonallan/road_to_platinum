import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/trophy_local_datasource.dart';
import '../../data/repositories/trophy_repository_impl.dart';
import '../../domain/usecases/get_trophies_usecase.dart';
import '../../domain/usecases/toggle_trophy_usecase.dart';
import 'trophy_list_state.dart';

final _datasource = TrophyLocalDatasource();

final trophyListProvider =
    StateNotifierProvider.family<TrophyListNotifier, TrophyListState, String>(
  (ref, gameId) => TrophyListNotifier(
    gameId: gameId,
    getTrophies: GetTrophiesUsecase(TrophyRepositoryImpl(_datasource)),
    toggleTrophy: ToggleTrophyUsecase(TrophyRepositoryImpl(_datasource)),
  ),
);

class TrophyListNotifier extends StateNotifier<TrophyListState> {
  final String gameId;
  final GetTrophiesUsecase getTrophies;
  final ToggleTrophyUsecase toggleTrophy;

  TrophyListNotifier({
    required this.gameId,
    required this.getTrophies,
    required this.toggleTrophy,
  }) : super(const TrophyListState()) {
    load();
  }

  Future<void> load() async {
    state = state.copyWith(status: TrophyListStatus.loading);
    try {
      final trophies = await getTrophies(gameId);
      state = state.copyWith(
        status: TrophyListStatus.loaded,
        trophies: trophies,
      );
    } catch (e) {
      state = state.copyWith(
        status: TrophyListStatus.error,
        errorMessage: 'Erro ao carregar troféus.',
      );
    }
  }

  Future<void> toggle(String trophyId) async {
    final updated = state.trophies.map((t) {
      return t.id == trophyId ? t.copyWith(isCompleted: !t.isCompleted) : t;
    }).toList();

    state = state.copyWith(trophies: updated);

    final trophy = updated.firstWhere((t) => t.id == trophyId);
    await toggleTrophy(trophyId, trophy.isCompleted);
  }
}
