import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../announcements_repository.dart';

class AnnouncementsState {
  final bool loading;
  final String? error;
  final List<Map<String, dynamic>> items;
  AnnouncementsState({required this.loading, this.error, required this.items});
  factory AnnouncementsState.initial() =>
      AnnouncementsState(loading: false, error: null, items: []);
  AnnouncementsState copyWith({
    bool? loading,
    String? error,
    List<Map<String, dynamic>>? items,
  }) => AnnouncementsState(
    loading: loading ?? this.loading,
    error: error,
    items: items ?? this.items,
  );
}

class AnnouncementsViewModel extends StateNotifier<AnnouncementsState> {
  final AnnouncementsRepository _repo;
  AnnouncementsViewModel(this._repo) : super(AnnouncementsState.initial());

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final list = await _repo.fetchAnnouncements();
      state = state.copyWith(loading: false, items: list);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  Future<void> post(Map<String, dynamic> payload) async {
    state = state.copyWith(loading: true, error: null);
    try {
      await _repo.postAnnouncement(payload);
      await load();
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }
}
