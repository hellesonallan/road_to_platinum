class TrophyDetail {
  final String id;
  final String gameId;
  final String name;
  final String description;
  final String type;
  final bool isMissable;
  final bool isHidden;
  final bool isCompleted;
  final String? hint;
  final List<String> steps;
  final String? videoUrl;
  final String? imageUrl;

  const TrophyDetail({
    required this.id,
    required this.gameId,
    required this.name,
    required this.description,
    required this.type,
    required this.isMissable,
    required this.isHidden,
    required this.isCompleted,
    this.hint,
    required this.steps,
    this.videoUrl,
    this.imageUrl,
  });
}
