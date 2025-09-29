// Clean AuthViewModel implementation for MVVM
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_attendance/src/features/auth/services/auth_service.dart';

class AuthState {
  final bool loading;
  final String? error;
  final bool success;
  final String? role;
  AuthState({
    required this.loading,
    this.error,
    this.success = false,
    this.role,
  });
  factory AuthState.initial() =>
      AuthState(loading: false, error: null, success: false, role: null);
  AuthState copyWith({
    bool? loading,
    String? error,
    bool? success,
    String? role,
  }) => AuthState(
    loading: loading ?? this.loading,
    error: error,
    success: success ?? this.success,
    role: role ?? this.role,
  );
}

class AuthViewModel extends StateNotifier<AuthState> {
  final AuthService _service;
  AuthViewModel(this._service) : super(AuthState.initial());

  Future<String?> refreshUserRole(String? uid) async {
    if (uid == null) return null;
    try {
      final role = await _service.fetchUserRole(uid);
      state = state.copyWith(role: role);
      return role;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return null;
    }
  }

  bool isStudent() => state.role == null || state.role == 'student';
  bool isFaculty() => state.role == 'faculty';
  bool isAdmin() => state.role == 'admin';

  String? validateEmail(String? email) {
    if (email == null || email.isEmpty) return 'Enter email';
    if (!RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$").hasMatch(email))
      return 'Enter a valid email';
    return null;
  }

  String? validatePassword(String? pass) {
    if (pass == null || pass.isEmpty) return 'Enter password';
    if (pass.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  Future<bool> signIn(String email, String pass) async {
    state = state.copyWith(loading: true, error: null, success: false);
    try {
      await _service.signInWithEmail(email, pass);
      state = state.copyWith(loading: false, success: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
        success: false,
      );
      return false;
    }
  }

  Future<bool> signUp(String email, String pass) async {
    state = state.copyWith(loading: true, error: null, success: false);
    try {
      await _service.signUpWithEmail(email, pass);
      state = state.copyWith(loading: false, success: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
        success: false,
      );
      return false;
    }
  }

  Future<void> signOut() async {
    await _service.signOut();
  }

  Future<bool> signInWithGoogle() async {
    state = state.copyWith(loading: true, error: null, success: false);
    try {
      final cred = await _service.signInWithGoogle();
      state = state.copyWith(loading: false, success: cred != null);
      return cred != null;
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
        success: false,
      );
      return false;
    }
  }
}
