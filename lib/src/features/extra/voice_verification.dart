import 'dart:async';
import 'package:speech_to_text/speech_to_text.dart' as stt;

/// Voice verification scaffold: client captures audio and sends to server for
/// verification. Implement server-side model to verify voiceprint.
class VoiceVerification {
  final stt.SpeechToText _speech = stt.SpeechToText();

  Future<bool> initAndCheck() async {
    return await _speech.initialize(onStatus: (_) {}, onError: (_) {});
  }

  Future<String> listenOnce() async {
    final available = await initAndCheck();
    if (!available) throw Exception('Speech not available');
    final completer = Completer<String>();
    _speech.listen(
      onResult: (r) {
        if (r.finalResult) {
          completer.complete(r.recognizedWords);
        }
      },
      localeId: 'en_US',
    );
    final text = await completer.future;
    await _speech.stop();
    return text;
  }
}
