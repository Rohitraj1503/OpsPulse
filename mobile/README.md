# OpsPulse Mobile

Flutter mobile application for the OpsPulse operations platform.

## Run
```bash
cd mobile
flutter pub get
flutter run
```

The first implementation includes the branded splash/onboarding, role selection (Owner/Admin, Employee, Driver), role-aware home, fleet, tasks, deliveries, fuel-entry form, notifications, offline/sync screen, profile and settings navigation.

**Prototype note:** screens currently use local sample data. Authentication, API persistence, GPS tracking, push notifications and durable offline sync are integration phases, not yet connected.
