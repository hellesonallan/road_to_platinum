import '../../domain/entities/trophy.dart';

enum TrophyListStatus { initial, loading, loaded, error }

class TrophyListState {
  final TrophyListStatus status;
  final List<Trophy> trophies;
  final String? errorMessage;

  const TrophyListState({
    this.status = TrophyListStatus.initial,
    this.trophies = const [],
    this.errorMessage,
  });

  int get completedCount => trophies.where((t) => t.isCompleted).length;
  int get totalCount => trophies.length;
  bool get hasMissables => trophies.any((t) => t.isMissable);

  TrophyListState copyWith({
    TrophyListStatus? status,
    List<Trophy>? trophies,
    String? errorMessage,
  }) {
    return TrophyListState(
      status: status ?? this.status,
      trophies: trophies ?? this.trophies,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
