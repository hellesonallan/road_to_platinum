import '../../domain/entities/trophy_detail.dart';

enum TrophyDetailStatus { initial, loading, loaded, error }

class TrophyDetailState {
  final TrophyDetailStatus status;
  final TrophyDetail? detail;
  final String? errorMessage;

  const TrophyDetailState({
    this.status = TrophyDetailStatus.initial,
    this.detail,
    this.errorMessage,
  });

  TrophyDetailState copyWith({
    TrophyDetailStatus? status,
    TrophyDetail? detail,
    String? errorMessage,
  }) {
    return TrophyDetailState(
      status: status ?? this.status,
      detail: detail ?? this.detail,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
