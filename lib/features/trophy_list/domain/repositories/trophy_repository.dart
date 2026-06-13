import '../entities/trophy.dart';

abstract class TrophyRepository {
  Future<List<Trophy>> getTrophiesByGame(String gameId);
  Future<void> toggleTrophy(String trophyId, bool completed);
}
