// NOTE: This file provides scaffolding for TFLite-based face recognition.
// Real face recognition requires a trained model that outputs embeddings and
// a matching algorithm (e.g., cosine similarity) against known faces.

import 'dart:typed_data';

class FaceRecognition {
  FaceRecognition();

  /// Load model from assets/models/...
  Future<void> loadModel() async {
    // TODO: use tflite_flutter to load a model from assets
    // final interpreter = await Interpreter.fromAsset('models/face_recognition.tflite');
  }

  /// Run recognition on a camera frame (bytes).
  /// Returns a match id or null if not recognized.
  Future<String?> recognize(Uint8List imageBytes) async {
    // TODO: preprocess bytes, feed to TFLite, get embedding, compare to DB
    // For now this is a stub and always returns null to force QR fallback.
    await Future.delayed(const Duration(milliseconds: 200));
    return null;
  }
}
