import 'package:cloud_firestore/cloud_firestore.dart';

/// Service responsible for recording attendance records into Firestore.
class AttendanceService {
  final FirebaseFirestore _firestore;
  AttendanceService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Writes an attendance record.
  ///
  /// Fields: userId, timestamp (server), method ('face' | 'qr'), extra (map)
  Future<void> recordAttendance({
    required String userId,
    required String method,
    Map<String, dynamic>? extra,
  }) async {
    final doc = _firestore.collection('attendance').doc();
    await doc.set({
      'userId': userId,
      'method': method,
      'extra': extra ?? {},
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
