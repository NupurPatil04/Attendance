import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../faculty_repository.dart';

class FacultyState {
  final bool loading;
  final String? error;
  final List<Map<String, dynamic>> items;
  FacultyState({required this.loading, this.error, required this.items});
  factory FacultyState.initial() =>
      FacultyState(loading: false, error: null, items: []);
  FacultyState copyWith({
    bool? loading,
    String? error,
    List<Map<String, dynamic>>? items,
  }) => FacultyState(
    loading: loading ?? this.loading,
    error: error,
    items: items ?? this.items,
  );
}

class FacultyViewModel extends StateNotifier<FacultyState> {
  final FacultyRepository _repo;
  FacultyViewModel(this._repo) : super(FacultyState.initial());

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final list = await _repo.fetchFacultyDirectory();
      state = state.copyWith(loading: false, items: list);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }
}
