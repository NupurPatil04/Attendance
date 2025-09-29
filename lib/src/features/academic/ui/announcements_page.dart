import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/providers.dart';

class AnnouncementsPage extends ConsumerStatefulWidget {
  const AnnouncementsPage({super.key});

  @override
  ConsumerState<AnnouncementsPage> createState() => _AnnouncementsPageState();
}

class _AnnouncementsPageState extends ConsumerState<AnnouncementsPage> {
  final _title = TextEditingController();
  final _body = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(announcementsViewModelProvider.notifier).load(),
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _post() async {
    final title = _title.text.trim();
    final body = _body.text.trim();
    if (title.isEmpty || body.isEmpty) return;
    await ref.read(announcementsViewModelProvider.notifier).post({
      'title': title,
      'body': body,
    });
    _title.clear();
    _body.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Announcement posted (notifications not sent)'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Announcements')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  controller: _title,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                TextField(
                  controller: _body,
                  decoration: const InputDecoration(labelText: 'Body'),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _post,
                  child: const Text('Post Announcement'),
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer(
              builder: (context, wref, child) {
                final state = wref.watch(announcementsViewModelProvider);
                if (state.loading)
                  return const Center(child: CircularProgressIndicator());
                final list = state.items;
                if (list.isEmpty)
                  return const Center(child: Text('No announcements'));
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, idx) {
                    final e = list[idx];
                    return ListTile(
                      title: Text(e['title'] ?? ''),
                      subtitle: Text(e['body'] ?? ''),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
