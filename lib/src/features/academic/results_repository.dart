import 'package:cloud_firestore/cloud_firestore.dart';

class ResultsRepository {
  final FirebaseFirestore _firestore;
  ResultsRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<void> uploadResult(Map<String, dynamic> payload) async {
    // payload can include studentId, subject, marks, kt boolean, fileUrl (optional)
    await _firestore.collection('results').add({
      ...payload,
      'uploadedAt': FieldValue.serverTimestamp(),
    });
  }
}
