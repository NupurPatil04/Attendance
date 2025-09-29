import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/providers.dart';

class ResultsUploadPage extends ConsumerStatefulWidget {
  const ResultsUploadPage({super.key});

  @override
  ConsumerState<ResultsUploadPage> createState() => _ResultsUploadPageState();
}

class _ResultsUploadPageState extends ConsumerState<ResultsUploadPage> {
  final _studentId = TextEditingController();
  final _subject = TextEditingController();
  final _marks = TextEditingController();
  bool _kt = false;

  @override
  void dispose() {
    _studentId.dispose();
    _subject.dispose();
    _marks.dispose();
    super.dispose();
  }

  Future<void> _upload() async {
    final studentId = _studentId.text.trim();
    final subject = _subject.text.trim();
    final marks = int.tryParse(_marks.text.trim()) ?? 0;
    if (studentId.isEmpty || subject.isEmpty) return;
    await ref.read(resultsViewModelProvider.notifier).upload({
      'studentId': studentId,
      'subject': subject,
      'marks': marks,
      'kt': _kt,
    });
    final err = ref.read(resultsViewModelProvider).error;
    if (err != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Upload failed: $err')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Result uploaded')));
    }
    _studentId.clear();
    _subject.clear();
    _marks.clear();
    setState(() => _kt = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Results / KTs')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: _studentId,
              decoration: const InputDecoration(labelText: 'Student ID'),
            ),
            TextField(
              controller: _subject,
              decoration: const InputDecoration(labelText: 'Subject'),
            ),
            TextField(
              controller: _marks,
              decoration: const InputDecoration(labelText: 'Marks'),
              keyboardType: TextInputType.number,
            ),
            SwitchListTile(
              value: _kt,
              onChanged: (v) => setState(() => _kt = v),
              title: const Text('KT (Failed)'),
            ),
            ElevatedButton(onPressed: _upload, child: const Text('Upload')),
          ],
        ),
      ),
    );
  }
}
