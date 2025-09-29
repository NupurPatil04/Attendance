import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_attendance/src/features/auth/services/auth_providers.dart';
import 'package:smart_attendance/src/features/auth/viewmodels/auth_viewmodel.dart';

final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>(
  (ref) => AuthViewModel(ref.read(authServiceProvider)),
);
