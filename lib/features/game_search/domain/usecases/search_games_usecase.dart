import '../entities/game.dart';
import '../repositories/game_repository.dart';

class SearchGamesUsecase {
  final GameRepository _repository;

  SearchGamesUsecase(this._repository);

  Future<List<Game>> call(String query) async {
    if (query.trim().isEmpty) return [];
    return _repository.searchGames(query.trim());
  }
}
