# Fresherforge

Fresherforge is a Flutter learning app for workplace etiquette. It helps new
employees practice real-life situations, review helpful habits, take a short
quiz, and reflect on their confidence.

## Current MVP

- Guest-first welcome flow; no account or cloud authentication is configured.
- Four learning topics with practical scenarios, Do’s, Don’ts, and tips.
- Searchable scenario library and locally saved scenarios.
- Four-question quiz with answer explanations and a saved score.
- Private self-assessment and progress summary.
- Profile name, settings, notification preference, and About screen.
- Local persistence using `shared_preferences`.

The notification setting stores a preference only; device push notifications
are not configured. Learning data remains on the current device.

## Run locally

Install Flutter and connect a supported device or emulator, then run:

```powershell
flutter pub get
flutter run
```

To run the web build locally on port 8080:

```powershell
flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8080
```

Run checks:

```powershell
flutter analyze
flutter test
```

Android builds require Android Studio and an installed Android SDK. On Windows,
iOS release builds require macOS and Xcode.

## Project layout

```text
lib/
  app.dart
  data/
  features/
test/
project_context.md
```

See [project_context.md](project_context.md) for implementation status and
known environment blockers.
