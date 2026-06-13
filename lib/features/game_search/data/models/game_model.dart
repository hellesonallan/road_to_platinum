import '../../domain/entities/game.dart';

class GameModel extends Game {
  const GameModel({
    required super.id,
    required super.name,
    required super.slug,
    required super.platform,
    super.coverUrl,
    required super.platinumDifficulty,
    required super.estimatedHours,
    required super.totalTrophies,
    required super.hasMissables,
  });

  factory GameModel.fromMap(Map<String, dynamic> map) {
    return GameModel(
      id: map['id'] as String,
      name: map['name'] as String,
      slug: map['slug'] as String,
      platform: map['platform'] as String,
      coverUrl: map['cover_url'] as String?,
      platinumDifficulty: map['platinum_difficulty'] as int,
      estimatedHours: map['estimated_hours'] as int,
      totalTrophies: map['total_trophies'] as int,
      hasMissables: map['has_missables'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'platform': platform,
      'cover_url': coverUrl,
      'platinum_difficulty': platinumDifficulty,
      'estimated_hours': estimatedHours,
      'total_trophies': totalTrophies,
      'has_missables': hasMissables,
    };
  }
}
