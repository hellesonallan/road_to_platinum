import '../models/game_model.dart';

class GameLocalDatasource {
  // Dados estáticos para o MVP — substituídos pelo Drift na próxima etapa
  static const _games = [
    {
      'id': 'gow-ragnarok',
      'name': 'God of War Ragnarök',
      'slug': 'god-of-war-ragnarok',
      'platform': 'PS5',
      'cover_url': null,
      'platinum_difficulty': 3,
      'estimated_hours': 40,
      'total_trophies': 36,
      'has_missables': false,
    },
    {
      'id': 'tlou-1',
      'name': 'The Last of Us Part I',
      'slug': 'the-last-of-us-part-i',
      'platform': 'PS5',
      'cover_url': null,
      'platinum_difficulty': 6,
      'estimated_hours': 30,
      'total_trophies': 39,
      'has_missables': true,
    },
    {
      'id': 'spider-man-2',
      'name': 'Marvel\'s Spider-Man 2',
      'slug': 'marvels-spider-man-2',
      'platform': 'PS5',
      'cover_url': null,
      'platinum_difficulty': 3,
      'estimated_hours': 25,
      'total_trophies': 42,
      'has_missables': false,
    },
    {
      'id': 'bloodborne',
      'name': 'Bloodborne',
      'slug': 'bloodborne',
      'platform': 'PS4',
      'cover_url': null,
      'platinum_difficulty': 8,
      'estimated_hours': 60,
      'total_trophies': 36,
      'has_missables': true,
    },
    {
      'id': 'horizon-fw',
      'name': 'Horizon Forbidden West',
      'slug': 'horizon-forbidden-west',
      'platform': 'PS5',
      'cover_url': null,
      'platinum_difficulty': 4,
      'estimated_hours': 65,
      'total_trophies': 59,
      'has_missables': false,
    },
  ];

  Future<List<GameModel>> searchGames(String query) async {
    final lower = query.toLowerCase();
    final results = _games.where((g) {
      return (g['name'] as String).toLowerCase().contains(lower);
    }).toList();

    return results.map((g) => GameModel.fromMap(g)).toList();
  }

  Future<GameModel?> getGameById(String id) async {
    final map = _games.cast<Map<String, dynamic>>().firstWhere(
          (g) => g['id'] == id,
          orElse: () => {},
        );
    if (map.isEmpty) return null;
    return GameModel.fromMap(map);
  }
}
