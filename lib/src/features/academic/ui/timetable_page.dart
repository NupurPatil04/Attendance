import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/providers.dart';

class TimetablePage extends ConsumerStatefulWidget {
  const TimetablePage({super.key});

  @override
  ConsumerState<TimetablePage> createState() => _TimetablePageState();
}

class _TimetablePageState extends ConsumerState<TimetablePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(timetableViewModelProvider.notifier).load(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(timetableViewModelProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Timetable')),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : state.items.isEmpty
          ? const Center(child: Text('No timetable available'))
          : ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (context, idx) {
                final e = state.items[idx];
                return ListTile(
                  title: Text(e['subject'] ?? 'Unknown'),
                  subtitle: Text(
                    '${e['day'] ?? ''} ${e['time'] ?? ''} - ${e['room'] ?? ''}',
                  ),
                );
              },
            ),
    );
  }
}
