import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../attendance/attendance_service.dart';

/// ViewModel for attendance-related UI actions.
class AttendanceViewModel extends StateNotifier<AttendanceState> {
  final AttendanceService _service;
  AttendanceViewModel(this._service) : super(AttendanceState.initial());

  Future<void> recordByQR(String userId, String payload) async {
    state = state.copyWith(loading: true, error: null);
    try {
      await _service.recordAttendance(
        userId: userId,
        method: 'qr',
        extra: {'payload': payload},
      );
      state = state.copyWith(loading: false);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  Future<void> recordByFace(String userId, String matchId) async {
    state = state.copyWith(loading: true, error: null);
    try {
      await _service.recordAttendance(
        userId: userId,
        method: 'face',
        extra: {'matchId': matchId},
      );
      state = state.copyWith(loading: false);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }
}

class AttendanceState {
  final bool loading;
  final String? error;
  AttendanceState({required this.loading, this.error});
  factory AttendanceState.initial() =>
      AttendanceState(loading: false, error: null);
  AttendanceState copyWith({bool? loading, String? error}) => AttendanceState(
    loading: loading ?? this.loading,
    error: error ?? this.error,
  );
}
