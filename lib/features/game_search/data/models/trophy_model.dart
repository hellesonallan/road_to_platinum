import '../../domain/entities/trophy.dart';

class TrophyModel extends Trophy {
  const TrophyModel({
    required super.id,
    required super.gameId,
    required super.name,
    required super.description,
    required super.type,
    required super.isMissable,
    required super.isHidden,
    required super.isCompleted,
    super.hint,
    required super.orderIndex,
  });

  factory TrophyModel.fromMap(Map<String, dynamic> map) {
    return TrophyModel(
      id: map['id'] as String,
      gameId: map['game_id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      type: TrophyType.values.firstWhere((e) => e.name == map['type']),
      isMissable: map['is_missable'] as bool,
      isHidden: map['is_hidden'] as bool,
      isCompleted: map['is_completed'] as bool,
      hint: map['hint'] as String?,
      orderIndex: map['order_index'] as int,
    );
  }
}
