import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_attendance/src/features/auth/services/auth_providers.dart';

// Re-export core providers from services/auth_providers.dart for compatibility.
export 'services/auth_providers.dart';

// Provider that resolves the current user's role by asking AuthService directly.
final userRoleProvider = FutureProvider<String?>((ref) async {
  final authAsync = ref.watch(authStateChangesProvider);
  final user = authAsync.asData?.value;
  final uid = user == null ? null : (user as dynamic).uid;
  if (uid == null) return null;
  final service = ref.read(authServiceProvider);
  final role = await service.fetchUserRole(uid as String);
  return role;
});
