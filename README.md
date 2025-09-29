# Smart Attendance - Phase 1

This is a starter Flutter app for a Smart Attendance management system. Phase 1 includes project setup and Firebase authentication (email/password + Google sign-in) wired with Riverpod state management.

## What's included

- Flutter app scaffold
- Riverpod for state management
- Firebase Auth wrapper (email/password + Google sign-in)
- Login, Signup, and Dashboard screens

## Setup (Firebase)

1. Create a Firebase project in the Firebase Console.
2. Enable Authentication -> Email/Password and Google sign-in providers.
3. For Android: add an Android app to Firebase and download `google-services.json`.
   - Place `google-services.json` into `android/app/`.
   - Add the google services plugin in `android/build.gradle` and `android/app/build.gradle` per Firebase Flutter docs.
4. For iOS: add an iOS app and download `GoogleService-Info.plist`.
   - Place it into `ios/Runner/`.
   - Follow CocoaPods instructions in the Firebase Flutter docs (add Firebase pods, set up URL schemes for Google Sign-In).

## Run

- Ensure Flutter SDK is installed and on PATH.
- From project root:

```powershell
cd "c:\Coding\Attendance system\smart_attendance"
flutter pub get
flutter run
```

## Notes

- This repo includes only Phase 1 scaffolding. You'll still need to configure Firebase in both Android and iOS projects for Google sign-in to work.
- For production, secure configuration, error handling, and input validation should be hardended.

## Next steps

- Add persistent user profile and attendance models
- Implement QR-based check-in and scan flows
- Add admin dashboard and CSV export

## Phase 2 & Phase 3 setup notes

- Face recognition (Phase 2):
   - Place your TFLite model(s) under `assets/models/` (for example `assets/models/face_recognition.tflite`).
   - Update `pubspec.yaml` assets section if you add explicit model file names.
   - The repository includes a TFLite scaffold at `lib/src/features/attendance/face_recognition.dart` — you'll need to implement preprocessing (resize, normalize), load the model using `tflite_flutter`, compute embeddings, and store known embeddings for matching.

- QR fallback: the app uses `qr_code_scanner` for QR scanning. No extra model needed.

- Notifications (Phase 3):
   - Client-side FCM is scaffolded at `lib/src/features/notifications/messaging_service.dart` (subscribe/unsubscribe to topic `low_attendance`).
   - To send notifications you must use a trusted server or Firebase Cloud Functions (Admin SDK) to publish messages to topics or tokens.

## Quick checklist for full integration

1. Add platform Firebase files (`google-services.json` for Android, `GoogleService-Info.plist` for iOS).
2. For Google sign-in on Android, register SHA keys in Firebase console.
3. Add your TFLite model(s) to `assets/models/` and implement recognition pipeline.
4. Implement a server-side process (Cloud Functions) to compute low-attendance users and send topic messages to `low_attendance`.

