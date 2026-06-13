import '../repositories/trophy_repository.dart';

class ToggleTrophyUsecase {
  final TrophyRepository _repository;

  ToggleTrophyUsecase(this._repository);

  Future<void> call(String trophyId, bool completed) {
    return _repository.toggleTrophy(trophyId, completed);
  }
}
