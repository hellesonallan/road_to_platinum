import '../../domain/entities/trophy_detail.dart';

class TrophyDetailModel extends TrophyDetail {
  const TrophyDetailModel({
    required super.id,
    required super.gameId,
    required super.name,
    required super.description,
    required super.type,
    required super.isMissable,
    required super.isHidden,
    required super.isCompleted,
    super.hint,
    required super.steps,
    super.videoUrl,
    super.imageUrl,
  });

  factory TrophyDetailModel.fromMap(Map<String, dynamic> map) {
    return TrophyDetailModel(
      id: map['id'] as String,
      gameId: map['game_id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      type: map['type'] as String,
      isMissable: map['is_missable'] as bool,
      isHidden: map['is_hidden'] as bool,
      isCompleted: map['is_completed'] as bool,
      hint: map['hint'] as String?,
      steps: List<String>.from(map['steps'] as List),
      videoUrl: map['video_url'] as String?,
      imageUrl: map['image_url'] as String?,
    );
  }
}
