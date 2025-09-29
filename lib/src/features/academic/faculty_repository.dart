import 'package:cloud_firestore/cloud_firestore.dart';

class FacultyRepository {
  final FirebaseFirestore _firestore;
  FacultyRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchFacultyDirectory() async {
    final snap = await _firestore.collection('faculty').get();
    return snap.docs.map((d) => d.data()).toList();
  }
}
