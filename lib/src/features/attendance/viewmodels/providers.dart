import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../attendance/attendance_service.dart';
import 'attendance_viewmodel.dart';

final attendanceServiceProvider2 = Provider<AttendanceService>(
  (ref) => AttendanceService(),
);
final attendanceViewModelProvider =
    StateNotifierProvider<AttendanceViewModel, AttendanceState>(
      (ref) => AttendanceViewModel(ref.read(attendanceServiceProvider2)),
    );
