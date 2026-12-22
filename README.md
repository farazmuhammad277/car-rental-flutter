
# car-rental-flutter

A Flutter car rental application built with Clean Architecture, state management, and Firebase integration.

## Features
- Vehicle catalog browsing, filtering, and availability checks
- Booking dates, pickup/drop-off selection, and fare calculation
- Authentication and user booking management
- Modular architecture across `domain`, `data`, `presentation`, and `core` layers

## Firebase & Secrets Setup
Keep local credentials and generated files out of version control via `.gitignore`:
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`
- `lib/firebase_options.dart`
- `.env` / signing keystores

## Getting Started
1. Run `flutter pub get`
2. Configure Firebase for your target platforms
3. Run `flutter run`
