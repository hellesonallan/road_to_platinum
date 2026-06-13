import '../../domain/entities/trophy.dart';
import '../../domain/repositories/trophy_repository.dart';
import '../datasources/trophy_local_datasource.dart';

class TrophyRepositoryImpl implements TrophyRepository {
  final TrophyLocalDatasource _datasource;

  TrophyRepositoryImpl(this._datasource);

  @override
  Future<List<Trophy>> getTrophiesByGame(String gameId) {
    return _datasource.getTrophiesByGame(gameId);
  }

  @override
  Future<void> toggleTrophy(String trophyId, bool completed) {
    return _datasource.toggleTrophy(trophyId, completed);
  }
}
