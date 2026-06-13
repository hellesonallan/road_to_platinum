import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/game_local_datasource.dart';
import '../../data/repositories/game_repository_impl.dart';
import '../../domain/usecases/search_games_usecase.dart';
import 'game_search_state.dart';

final gameSearchProvider =
    StateNotifierProvider<GameSearchNotifier, GameSearchState>(
  (ref) => GameSearchNotifier(
    SearchGamesUsecase(
      GameRepositoryImpl(
        GameLocalDatasource(),
      ),
    ),
  ),
);

class GameSearchNotifier extends StateNotifier<GameSearchState> {
  final SearchGamesUsecase _usecase;

  GameSearchNotifier(this._usecase) : super(const GameSearchState());

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      state = const GameSearchState();
      return;
    }

    state = state.copyWith(
      status: GameSearchStatus.loading,
      query: query,
    );

    try {
      final results = await _usecase(query);
      state = state.copyWith(
        status: GameSearchStatus.loaded,
        results: results,
      );
    } catch (e) {
      state = state.copyWith(
        status: GameSearchStatus.error,
        errorMessage: 'Erro ao buscar jogos.',
      );
    }
  }
}
