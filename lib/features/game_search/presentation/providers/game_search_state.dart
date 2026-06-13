import '../../domain/entities/game.dart';

enum GameSearchStatus { initial, loading, loaded, error }

class GameSearchState {
  final GameSearchStatus status;
  final List<Game> results;
  final String query;
  final String? errorMessage;

  const GameSearchState({
    this.status = GameSearchStatus.initial,
    this.results = const [],
    this.query = '',
    this.errorMessage,
  });

  GameSearchState copyWith({
    GameSearchStatus? status,
    List<Game>? results,
    String? query,
    String? errorMessage,
  }) {
    return GameSearchState(
      status: status ?? this.status,
      results: results ?? this.results,
      query: query ?? this.query,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
