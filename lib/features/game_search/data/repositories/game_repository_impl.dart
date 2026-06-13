import '../../domain/entities/game.dart';
import '../../domain/repositories/game_repository.dart';
import '../datasources/game_local_datasource.dart';

class GameRepositoryImpl implements GameRepository {
  final GameLocalDatasource _datasource;

  GameRepositoryImpl(this._datasource);

  @override
  Future<List<Game>> searchGames(String query) async {
    return _datasource.searchGames(query);
  }

  @override
  Future<Game?> getGameById(String id) async {
    return _datasource.getGameById(id);
  }
}
