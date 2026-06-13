import '../entities/trophy_detail.dart';

abstract class TrophyDetailRepository {
  Future<TrophyDetail?> getTrophyDetail(String trophyId);
}
