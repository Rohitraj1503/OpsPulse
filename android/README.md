# OpsPulse Android foundation

This directory contains the Flutter app source and dependency manifest. The initial mobile home screen follows the supplied OpsPulse Android reference: same OpsPulse branding, charcoal background, lime accent, owner dashboard hierarchy and bottom navigation.

## Generate native platform runners once
The repository intentionally stores the Dart app source first. From this directory, run:
```bash
flutter create --platforms=android,ios .
flutter pub get
flutter run
```
This generates the Android/iOS Gradle and Xcode runner projects using the installed Flutter SDK while preserving `lib/main.dart`.

## Foundation status
The current screen uses clearly labelled demo metrics. Authentication, role-specific routing, offline SQLite persistence, secure local session handling, background sync, conflict resolution, GPS permissions and API integration are not implemented yet. Do not interpret demo metrics as live operational data.
