# Architecture & Conventions

This project uses a layered, MVVM-friendly (clean architecture) approach to keep UI, business logic (ViewModels), and data (repositories/services) separate. The goal is clarity, testability, and easy evolution across phases.

Structure conventions

- lib/
  - src/
    - features/<feature>/
      - ui/          -> Widgets, pages, pure Flutter UI (View)
      - viewmodels/  -> ViewModels (business logic, observable via Riverpod/ChangeNotifier)
      - data/        -> Services and repositories that access Firebase, local DB, or network

Design rules

- UI should be dumb: receive state and callbacks from ViewModel, no direct data access.
- ViewModels encapsulate use-cases and expose state (loading, error, data) via Riverpod providers.
- Repositories handle network/Firestore/Storage operations and return plain data models.
- Avoid placing Firebase logic directly in Widgets.

Suggested packages per phase

- Core (Phase 1):
  - flutter_riverpod (state management)
  - firebase_core, firebase_auth, google_sign_in

- Phase 2 (Device & ML):
  - camera, qr_code_scanner
  - tflite_flutter or google_ml_kit (face detection / preprocessing)
  - cloud_firestore

- Phase 3 (Analytics & Notifications):
  - fl_chart (charts)
  - firebase_messaging (FCM)

- Phase 4 (Academic integrations):
  - firebase_storage (for result file uploads)

- Phase 5 (Extras):
  - speech_to_text (voice capture)
  - http (call predictive endpoints)

Testing

- Write unit tests for ViewModels and repositories where possible (mock Firebase using interfaces or packages like `cloud_firestore_mocks`).

Security & privacy notes

- Voice and face biometrics have legal / privacy implications. Always obtain user consent and store biometric data securely (prefer on-device embeddings). Follow best practices for data minimization and encryption.


Next steps

- Convert current services to the `data/` folder and add `viewmodels/` for features. I'll scaffold `AuthViewModel` and `AttendanceViewModel` next and wire them up with Riverpod providers.
