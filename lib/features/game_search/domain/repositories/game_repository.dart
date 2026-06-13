import '../entities/game.dart';

abstract class GameRepository {
  Future<List<Game>> searchGames(String query);
  Future<Game?> getGameById(String id);
}
