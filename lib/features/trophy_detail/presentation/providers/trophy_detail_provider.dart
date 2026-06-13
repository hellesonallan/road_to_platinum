import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/trophy_detail_local_datasource.dart';
import '../../data/repositories/trophy_detail_repository_impl.dart';
import '../../domain/usecases/get_trophy_detail_usecase.dart';
import 'trophy_detail_state.dart';

final trophyDetailProvider = StateNotifierProvider.family<TrophyDetailNotifier,
    TrophyDetailState, String>(
  (ref, trophyId) => TrophyDetailNotifier(
    trophyId: trophyId,
    usecase: GetTrophyDetailUsecase(
      TrophyDetailRepositoryImpl(TrophyDetailLocalDatasource()),
    ),
  ),
);

class TrophyDetailNotifier extends StateNotifier<TrophyDetailState> {
  final String trophyId;
  final GetTrophyDetailUsecase usecase;

  TrophyDetailNotifier({
    required this.trophyId,
    required this.usecase,
  }) : super(const TrophyDetailState()) {
    load();
  }

  Future<void> load() async {
    state = state.copyWith(status: TrophyDetailStatus.loading);
    try {
      final detail = await usecase(trophyId);
      if (detail == null) {
        state = state.copyWith(
          status: TrophyDetailStatus.error,
          errorMessage: 'Troféu não encontrado.',
        );
        return;
      }
      state = state.copyWith(
        status: TrophyDetailStatus.loaded,
        detail: detail,
      );
    } catch (e) {
      state = state.copyWith(
        status: TrophyDetailStatus.error,
        errorMessage: 'Erro ao carregar troféu.',
      );
    }
  }
}
