import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../timetable_repository.dart';

class TimetableState {
  final bool loading;
  final String? error;
  final List<Map<String, dynamic>> items;
  TimetableState({required this.loading, this.error, required this.items});
  factory TimetableState.initial() =>
      TimetableState(loading: false, error: null, items: []);
  TimetableState copyWith({
    bool? loading,
    String? error,
    List<Map<String, dynamic>>? items,
  }) => TimetableState(
    loading: loading ?? this.loading,
    error: error,
    items: items ?? this.items,
  );
}

class TimetableViewModel extends StateNotifier<TimetableState> {
  final TimetableRepository _repo;
  TimetableViewModel(this._repo) : super(TimetableState.initial());

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final list = await _repo.fetchTimetable();
      state = state.copyWith(loading: false, items: list);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }
}
