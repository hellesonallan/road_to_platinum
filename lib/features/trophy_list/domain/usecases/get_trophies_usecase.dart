import '../entities/trophy.dart';
import '../repositories/trophy_repository.dart';

class GetTrophiesUsecase {
  final TrophyRepository _repository;

  GetTrophiesUsecase(this._repository);

  Future<List<Trophy>> call(String gameId) {
    return _repository.getTrophiesByGame(gameId);
  }
}
