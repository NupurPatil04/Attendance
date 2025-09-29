import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/auth_providers.dart';
import '../face_recognition.dart';
import '../viewmodels/providers.dart';

class AttendancePage extends ConsumerStatefulWidget {
  const AttendancePage({super.key});

  @override
  ConsumerState<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends ConsumerState<AttendancePage> {
  CameraController? _controller;
  bool _initializing = true;
  bool _processing = false;
  String? _status;
  late FaceRecognition _recognizer;

  @override
  void initState() {
    super.initState();
    _recognizer = FaceRecognition();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      final front = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );
      _controller = CameraController(
        front,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await _controller!.initialize();
      await _recognizer.loadModel();
      if (!mounted) return;
      setState(() => _initializing = false);
    } catch (e) {
      setState(() => _status = 'Camera init error: $e');
    }
  }

  Future<void> _captureAndRecognize() async {
    if (_controller == null || !_controller!.value.isInitialized || _processing)
      return;
    setState(() {
      _processing = true;
      _status = 'Capturing...';
    });
    try {
      final xfile = await _controller!.takePicture();
      final bytes = await xfile.readAsBytes();
      // attempt recognition
      setState(() => _status = 'Recognizing...');
      final id = await _recognizer.recognize(bytes);
      final user = ref.read(authServiceProvider).currentUser;
      final notifier = ref.read(attendanceViewModelProvider.notifier);
      if (id != null && user != null) {
        // record attendance via face through the viewmodel
        await notifier.recordByFace(user.uid, id);
        if (!mounted) return;
        Navigator.of(context).pop();
      } else {
        // fallback to QR scanner
        if (!mounted) return;
        Navigator.of(context).pushNamed('/attendance/qr');
      }
    } catch (e) {
      setState(() => _status = 'Error: $e');
    } finally {
      if (mounted)
        setState(() {
          _processing = false;
        });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mark Attendance')),
      body: _initializing
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                AspectRatio(
                  aspectRatio: _controller!.value.aspectRatio,
                  child: CameraPreview(_controller!),
                ),
                const SizedBox(height: 8),
                if (_status != null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(_status!),
                  ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _processing ? null : _captureAndRecognize,
                  child: _processing
                      ? const CircularProgressIndicator()
                      : const Text('Capture & Recognize'),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).pushNamed('/attendance/qr'),
                  child: const Text('Use QR scanner instead'),
                ),
              ],
            ),
    );
  }
}
