import 'package:cloud_firestore/cloud_firestore.dart';

/// Simple repository to compute attendance percentages for students.
class AttendanceRepository {
  final FirebaseFirestore _firestore;
  AttendanceRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Returns a map of userId -> attendance percentage (0-100) across all records.
  ///
  /// This is a simple example: it counts number of attendance records per user
  /// and divides by total distinct session count. A real system should have
  /// session dates/IDs to compute accurate percentages.
  Future<Map<String, double>> computePercentages() async {
    final snapshot = await _firestore.collection('attendance').get();
    final docs = snapshot.docs;
    if (docs.isEmpty) return {};

    // Count occurrences per user and collect distinct dates (as sessions)
    final Map<String, int> counts = {};
    final Set<String> sessions = {};
    for (final d in docs) {
      final data = d.data();
      final userId = data['userId'] as String?;
      final ts = data['timestamp'] as Timestamp?;
      if (userId == null || ts == null) continue;
      final dateKey = DateTime.fromMillisecondsSinceEpoch(
        ts.millisecondsSinceEpoch,
      ).toIso8601String().split('T').first;
      sessions.add(dateKey);
      counts[userId] = (counts[userId] ?? 0) + 1;
    }

    final totalSessions = sessions.length == 0 ? 1 : sessions.length;
    final Map<String, double> percentages = {};
    counts.forEach((user, count) {
      percentages[user] = (count / totalSessions) * 100.0;
    });

    return percentages;
  }
}
