import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/providers.dart';

class FacultyDirectoryPage extends ConsumerWidget {
  const FacultyDirectoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Faculty Directory')),
      body: Consumer(
        builder: (context, wref, child) {
          final state = wref.watch(facultyViewModelProvider);
          if (state.loading)
            return const Center(child: CircularProgressIndicator());
          final list = state.items;
          if (list.isEmpty) return const Center(child: Text('No faculty data'));
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, idx) {
              final e = list[idx];
              return ListTile(
                title: Text(e['name'] ?? 'Unknown'),
                subtitle: Text(e['phone'] ?? ''),
                trailing: IconButton(
                  icon: const Icon(Icons.chat),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Chat not implemented')),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
