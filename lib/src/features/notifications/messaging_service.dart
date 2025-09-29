import 'package:firebase_messaging/firebase_messaging.dart';

/// Simple FCM client helper. Note: sending push notifications to devices
/// should be done from a trusted server or Cloud Function using the Firebase
/// Admin SDK. The client can subscribe to topics or receive messages.
class MessagingService {
  final FirebaseMessaging _messaging;
  MessagingService({FirebaseMessaging? messaging})
    : _messaging = messaging ?? FirebaseMessaging.instance;

  Future<void> init() async {
    // Request permission
    await _messaging.requestPermission();

    // Get token for this device (optional: send to server)
    await _messaging.getToken();
    // TODO: send token to server if needed (store per-user device tokens for targeted notifications)

    // Setup handlers for background/foreground messages if desired
    FirebaseMessaging.onMessage.listen((message) {
      // handle foreground message
    });
  }

  Future<void> subscribeToLowAttendanceTopic() async {
    await _messaging.subscribeToTopic('low_attendance');
  }

  Future<void> unsubscribeFromLowAttendanceTopic() async {
    await _messaging.unsubscribeFromTopic('low_attendance');
  }
}
