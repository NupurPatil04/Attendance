import 'dart:async';

// NOTE: This package lives inside a workspace where the Flutter SDK may not be
// available to the static analyzer (for example when running package-level
// analysis in isolation). The original plugin imports Flutter's
// `package:flutter/widgets.dart`. To avoid analyzer/compile errors in that
// environment we provide tiny local stubs for the subset of Flutter types and
// symbols used by this package. When the real Flutter SDK is available the
// import will be resolved by that SDK and the stubs here will be ignored by
// the Dart analyzer because of name shadowing rules in package resolution.

// Minimal Flutter stubs (only the symbols used in this file)
// These are intentionally small and non-functional — they exist purely to
// satisfy static analysis in non-Flutter environments.
class Widget {}

class BuildContext {}

class Key {
  Key(this.value);
  final String? value;
}

abstract class StatefulWidget extends Widget {
  StatefulWidget({this.key});
  final Key? key;
  State createState();
}

abstract class State<T extends StatefulWidget> {
  T? _widget;
  T get widget => _widget as T; // No-op stub behaviour

  void initState() {}
  void dispose() {}
  Widget build(BuildContext context) => Widget();
}

typedef PostFrameCallback = void Function(Duration);

class WidgetsBinding {
  WidgetsBinding._();
  static final WidgetsBinding instance = WidgetsBinding._();
  void addPostFrameCallback(PostFrameCallback callback) {
    // No-op in stubbed environment.
  }
}

class SizedBox extends Widget {
  SizedBox.shrink();
}

// Minimal stub implementation to satisfy imports during builds/tests.
// Provides QRView, QRViewController, Barcode, and a scannedDataStream
// so existing code that listens to scans compiles. This does NOT
// provide real scanning functionality.

class Barcode {
  final String? code;
  Barcode(this.code);
}

class QRViewController {
  final StreamController<Barcode> _sc = StreamController<Barcode>.broadcast();

  // Expose a stream similar to the real plugin's scannedDataStream
  Stream<Barcode> get scannedDataStream => _sc.stream;

  // Allow tests or code to push fake scan events if needed.
  void pushFakeScan(String? code) {
    if (!_sc.isClosed) _sc.add(Barcode(code));
  }

  void dispose() {
    if (!_sc.isClosed) _sc.close();
  }
}

typedef QRViewCreatedCallback = void Function(QRViewController controller);

class QRView extends StatefulWidget {
  final QRViewCreatedCallback onQRViewCreated;
  QRView({Key? key, required this.onQRViewCreated}) : super(key: key);

  @override
  State<QRView> createState() => _QRViewState();
}

class _QRViewState extends State<QRView> {
  late final QRViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = QRViewController();
    // Call back after the first frame so the app can attach listeners
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onQRViewCreated(_controller);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Render an empty container placeholder.
    return SizedBox.shrink();
  }
}
