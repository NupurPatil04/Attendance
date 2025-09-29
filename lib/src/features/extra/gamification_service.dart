import 'package:cloud_firestore/cloud_firestore.dart';

class GamificationService {
  final FirebaseFirestore _firestore;
  GamificationService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Computes a simple streak for a user: consecutive days with attendance.
  Future<int> computeStreak(String userId) async {
    final snap = await _firestore
        .collection('attendance')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .limit(10)
        .get();
    if (snap.docs.isEmpty) return 0;
    // naive streak: count consecutive dates from most recent backwards
    final dates = snap.docs
        .map((d) => (d.data()['timestamp'] as Timestamp?)?.toDate())
        .whereType<DateTime>()
        .toList();
    if (dates.isEmpty) return 0;
    int streak = 0;
    DateTime expected = DateTime.now();
    for (final d in dates) {
      final diff = expected.difference(DateTime(d.year, d.month, d.day)).inDays;
      if (diff == 0 || diff == 1) {
        streak++;
        expected = DateTime(
          d.year,
          d.month,
          d.day,
        ).subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }

  Future<List<String>> computeBadges(String userId) async {
    final streak = await computeStreak(userId);
    final badges = <String>[];
    if (streak >= 7) badges.add('7-day streak');
    if (streak >= 30) badges.add('30-day streak');
    // Add more badge logic as needed
    return badges;
  }
}
