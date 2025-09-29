import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../results_repository.dart';

class ResultsState {
  final bool loading;
  final String? error;
  ResultsState({required this.loading, this.error});
  factory ResultsState.initial() => ResultsState(loading: false, error: null);
  ResultsState copyWith({bool? loading, String? error}) => ResultsState(
    loading: loading ?? this.loading,
    error: error ?? this.error,
  );
}

class ResultsViewModel extends StateNotifier<ResultsState> {
  final ResultsRepository _repo;
  ResultsViewModel(this._repo) : super(ResultsState.initial());

  Future<void> upload(Map<String, dynamic> payload) async {
    state = state.copyWith(loading: true, error: null);
    try {
      await _repo.uploadResult(payload);
      state = state.copyWith(loading: false);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }
}
