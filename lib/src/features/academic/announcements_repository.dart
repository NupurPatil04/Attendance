import 'package:cloud_firestore/cloud_firestore.dart';

class AnnouncementsRepository {
  final FirebaseFirestore _firestore;
  AnnouncementsRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchAnnouncements() async {
    final snap = await _firestore
        .collection('announcements')
        .orderBy('createdAt', descending: true)
        .get();
    return snap.docs.map((d) => d.data()).toList();
  }

  Future<void> postAnnouncement(Map<String, dynamic> payload) async {
    await _firestore.collection('announcements').add({
      ...payload,
      'createdAt': FieldValue.serverTimestamp(),
    });
    // Note: sending notifications should be done via Cloud Function / Admin SDK
  }
}
