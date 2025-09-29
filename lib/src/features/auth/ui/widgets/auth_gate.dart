import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_attendance/src/features/auth/auth_providers.dart';
import 'package:smart_attendance/src/features/auth/ui/pages/login_page.dart';
import 'package:smart_attendance/src/features/auth/ui/dashboard_page.dart';

/// AuthGate
/// Listens to [authStateChangesProvider] and routes to the appropriate page.
/// - authenticated -> DashboardPage
/// - unauthenticated -> LoginPage
/// Shows a circular progress indicator while waiting for the auth state.
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authStateChangesProvider);

    return authAsync.when(
      data: (user) {
        if (user != null) {
          // User is signed in: show dashboard
          return const DashboardPage();
        } else {
          // Not signed in: show login
          return const LoginPage();
        }
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, stack) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error, color: Colors.red, size: 48),
              const SizedBox(height: 12),
              Text(
                'Auth error: ${err.toString()}',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => ref.refresh(authStateChangesProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
