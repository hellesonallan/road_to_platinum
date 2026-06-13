import '../entities/trophy_detail.dart';
import '../repositories/trophy_detail_repository.dart';

class GetTrophyDetailUsecase {
  final TrophyDetailRepository _repository;

  GetTrophyDetailUsecase(this._repository);

  Future<TrophyDetail?> call(String trophyId) {
    return _repository.getTrophyDetail(trophyId);
  }
}
