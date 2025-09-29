import 'package:cloud_firestore/cloud_firestore.dart';

class TimetableRepository {
  final FirebaseFirestore _firestore;
  TimetableRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Returns list of timetable entries (simple map structure)
  Future<List<Map<String, dynamic>>> fetchTimetable() async {
    final snap = await _firestore.collection('timetable').orderBy('day').get();
    return snap.docs.map((d) => d.data()).toList();
  }
}
