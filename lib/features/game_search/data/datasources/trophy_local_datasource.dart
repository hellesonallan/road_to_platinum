import '../../domain/entities/trophy.dart';
import '../models/trophy_model.dart';

class TrophyLocalDatasource {
  // Progresso em memória — substituído pelo Drift na próxima etapa
  final Map<String, bool> _progress = {};

  static const _trophies = [
    {
      'id': 'gow-r-1',
      'game_id': 'gow-ragnarok',
      'name': 'Pai dos Anos',
      'description': 'Complete o jogo em qualquer dificuldade.',
      'type': 'platinum',
      'is_missable': false,
      'is_hidden': false,
      'is_completed': false,
      'hint': 'Obtido automaticamente ao terminar a história.',
      'order_index': 0,
    },
    {
      'id': 'gow-r-2',
      'game_id': 'gow-ragnarok',
      'name': 'Fim de uma Era',
      'description': 'Derrote Garm.',
      'type': 'gold',
      'is_missable': false,
      'is_hidden': false,
      'is_completed': false,
      'hint': null,
      'order_index': 1,
    },
    {
      'id': 'gow-r-3',
      'game_id': 'gow-ragnarok',
      'name': 'Caçador de Relíquias',
      'description': 'Encontre todas as relíquias.',
      'type': 'silver',
      'is_missable': false,
      'is_hidden': false,
      'is_completed': false,
      'hint': 'Use o mapa para rastrear as relíquias restantes.',
      'order_index': 2,
    },
    {
      'id': 'gow-r-4',
      'game_id': 'gow-ragnarok',
      'name': 'O Caminho Menos Percorrido',
      'description': 'Explore todos os reinos.',
      'type': 'silver',
      'is_missable': false,
      'is_hidden': false,
      'is_completed': false,
      'hint': null,
      'order_index': 3,
    },
    {
      'id': 'gow-r-5',
      'game_id': 'gow-ragnarok',
      'name': 'Palavras de um Pai',
      'description': 'Encontre todas as falas de Kratos com Atreus.',
      'type': 'bronze',
      'is_missable': true,
      'is_hidden': false,
      'is_completed': false,
      'hint': 'Fale com Atreus sempre que o ícone aparecer.',
      'order_index': 4,
    },
    {
      'id': 'gow-r-6',
      'game_id': 'gow-ragnarok',
      'name': 'Mestre Ferreiro',
      'description': 'Melhore qualquer arma ao máximo.',
      'type': 'bronze',
      'is_missable': false,
      'is_hidden': false,
      'is_completed': false,
      'hint': 'Foque em uma arma e farme os materiais necessários.',
      'order_index': 5,
    },
  ];

  Future<List<TrophyModel>> getTrophiesByGame(String gameId) async {
    final filtered = _trophies.where((t) => t['game_id'] == gameId).map((t) {
      final map = Map<String, dynamic>.from(t);
      map['is_completed'] = _progress[map['id'] as String] ?? false;
      return TrophyModel.fromMap(map);
    }).toList();

    // Platina sempre por último, missables primeiro
    filtered.sort((a, b) {
      if (a.type == TrophyType.platinum) return 1;
      if (b.type == TrophyType.platinum) return -1;
      if (a.isMissable && !b.isMissable) return -1;
      if (!a.isMissable && b.isMissable) return 1;
      return a.orderIndex.compareTo(b.orderIndex);
    });

    return filtered;
  }

  Future<void> toggleTrophy(String trophyId, bool completed) async {
    _progress[trophyId] = completed;
  }
}
