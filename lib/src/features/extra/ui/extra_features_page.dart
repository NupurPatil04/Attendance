import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../predictions_service.dart';
import '../voice_verification.dart';

class ExtraFeaturesPage extends ConsumerStatefulWidget {
  const ExtraFeaturesPage({super.key});

  @override
  ConsumerState<ExtraFeaturesPage> createState() => _ExtraFeaturesPageState();
}

class _ExtraFeaturesPageState extends ConsumerState<ExtraFeaturesPage> {
  final _predEndpointCtrl = TextEditingController();
  String _prediction = '';
  String _voiceText = '';

  Future<void> _runPrediction() async {
    final endpoint = _predEndpointCtrl.text.trim();
    if (endpoint.isEmpty) return;
    final svc = PredictionsService(endpoint: endpoint);
    final score = await svc.getRiskScore('demo-student');
    setState(() => _prediction = score.toStringAsFixed(2));
  }

  Future<void> _runVoiceVerify() async {
    final v = VoiceVerification();
    try {
      final text = await v.listenOnce();
      setState(() => _voiceText = text);
    } catch (e) {
      setState(() => _voiceText = 'Error: $e');
    }
  }

  @override
  void dispose() {
    _predEndpointCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Extra Features')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const Text(
              'Gamification & Predictions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _predEndpointCtrl,
              decoration: const InputDecoration(
                labelText: 'Prediction endpoint (Cloud Function URL)',
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _runPrediction,
              child: const Text('Get Risk Score'),
            ),
            if (_prediction.isNotEmpty) Text('Risk score: $_prediction'),
            const Divider(),
            const Text('Voice Verification (demo capture)'),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _runVoiceVerify,
              child: const Text('Capture voice text'),
            ),
            if (_voiceText.isNotEmpty) Text('Captured: $_voiceText'),
          ],
        ),
      ),
    );
  }
}
