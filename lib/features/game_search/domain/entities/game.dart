class Game {
  final String id;
  final String name;
  final String slug;
  final String platform;
  final String? coverUrl;
  final int platinumDifficulty; // 1 a 10
  final int estimatedHours;
  final int totalTrophies;
  final bool hasMissables;

  const Game({
    required this.id,
    required this.name,
    required this.slug,
    required this.platform,
    this.coverUrl,
    required this.platinumDifficulty,
    required this.estimatedHours,
    required this.totalTrophies,
    required this.hasMissables,
  });
}
