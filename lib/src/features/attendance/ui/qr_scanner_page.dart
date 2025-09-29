import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/auth_providers.dart';
import '../viewmodels/providers.dart';

class QRScannerPage extends ConsumerStatefulWidget {
  const QRScannerPage({super.key});

  @override
  ConsumerState<QRScannerPage> createState() => _QRScannerPageState();
}

class _QRScannerPageState extends ConsumerState<QRScannerPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  bool scanned = false;

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void _onQRViewCreated(QRViewController ctrl) {
    controller = ctrl;
    controller!.scannedDataStream.listen((scanData) async {
      if (scanned) return;
      scanned = true;
      final data = scanData.code;
      final user = ref.read(authServiceProvider).currentUser;
      if (user != null) {
        final notifier = ref.read(attendanceViewModelProvider.notifier);
        await notifier.recordByQR(user.uid, data ?? '');
      }
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Scanner')),
      body: Column(
        children: [
          Expanded(
            child: QRView(key: qrKey, onQRViewCreated: _onQRViewCreated),
          ),
          const SizedBox(height: 12),
          const Text('Point camera at QR code to mark attendance'),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
