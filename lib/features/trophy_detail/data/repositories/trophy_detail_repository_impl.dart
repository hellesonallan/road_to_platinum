import '../../domain/entities/trophy_detail.dart';
import '../../domain/repositories/trophy_detail_repository.dart';
import '../datasources/trophy_detail_local_datasource.dart';

class TrophyDetailRepositoryImpl implements TrophyDetailRepository {
  final TrophyDetailLocalDatasource _datasource;

  TrophyDetailRepositoryImpl(this._datasource);

  @override
  Future<TrophyDetail?> getTrophyDetail(String trophyId) {
    return _datasource.getTrophyDetail(trophyId);
  }
}
