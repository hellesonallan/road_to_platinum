enum TrophyType { bronze, silver, gold, platinum }

class Trophy {
  final String id;
  final String gameId;
  final String name;
  final String description;
  final TrophyType type;
  final bool isMissable;
  final bool isHidden;
  final bool isCompleted;
  final String? hint;
  final int orderIndex;

  const Trophy({
    required this.id,
    required this.gameId,
    required this.name,
    required this.description,
    required this.type,
    required this.isMissable,
    required this.isHidden,
    required this.isCompleted,
    this.hint,
    required this.orderIndex,
  });

  Trophy copyWith({bool? isCompleted}) {
    return Trophy(
      id: id,
      gameId: gameId,
      name: name,
      description: description,
      type: type,
      isMissable: isMissable,
      isHidden: isHidden,
      isCompleted: isCompleted ?? this.isCompleted,
      hint: hint,
      orderIndex: orderIndex,
    );
  }
}
