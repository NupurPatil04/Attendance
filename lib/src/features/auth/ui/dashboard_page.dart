import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../auth_providers.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateChangesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: authState.when(
        data: (user) {
          final email = user?.email ?? 'Unknown user';
          final roleAsync = ref.watch(userRoleProvider);
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Welcome, $email'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () async {
                    await ref.read(authServiceProvider).signOut();
                    if (context.mounted)
                      Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: const Text('Sign out'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/attendance'),
                  child: const Text('Mark attendance'),
                ),
                const SizedBox(height: 12),
                roleAsync.when(
                  data: (role) {
                    final isFaculty = role == 'faculty' || role == 'admin';
                    final isAdmin = role == 'admin';
                    return Column(
                      children: [
                        if (isFaculty) ...[
                          ElevatedButton(
                            onPressed: () =>
                                Navigator.pushNamed(context, '/manager'),
                            child: const Text('Attendance Manager'),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (isAdmin) ...[
                          ElevatedButton(
                            onPressed: () =>
                                Navigator.pushNamed(context, '/analytics'),
                            child: const Text('Analytics'),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ],
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (e, s) => const SizedBox.shrink(),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/timetable'),
                  child: const Text('Timetable'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/faculty'),
                  child: const Text('Faculty Directory'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, '/announcements'),
                  child: const Text('Announcements'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/results'),
                  child: const Text('Upload Results / KTs'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/extras'),
                  child: const Text('Extra Features (Gamification, Voice)'),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
