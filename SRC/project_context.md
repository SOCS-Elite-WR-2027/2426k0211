# Fresherforge Project Context

## Goal

Teach new employees practical workplace etiquette with real-life situations,
clear Do’s and Don’ts, quizzes, and self-assessment.

## Current implementation

- Flutter 3.50.1 / Dart 3.14.0; feature-oriented folders under `lib/features`.
- Flutter web target enabled; debug server verified at `http://localhost:8080`.
- Material 3 design using Flutter's current `material_ui` package.
- Guest-first access and local-only profile/progress; no cloud account service.
- Four topics and eight scenarios, a four-question quiz, reflection check-in,
  search, saved scenarios, profile, settings, notifications, and About screens.
- Local storage through `shared_preferences`.
- Checks run successfully: `flutter analyze`, `flutter test`.

## Environment notes

- Android SDK is not installed/configured (`flutter doctor -v`).
- Android APK/AAB builds are therefore blocked until Android Studio/SDK setup.
- iOS builds require macOS and Xcode; this project is being developed on Windows.
- Local web run command: `flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8080`.
- Push notifications, online authentication, and cloud sync are not configured.

## Implementation tracker

Status values: **Complete**, **In progress**, **Blocked**, **Not started**.

| # | Priority | Task | Status |
|---:|:---:|---|---|
| 1 | P0 | Inspect workspace and Flutter/Dart environment | Complete |
| 2 | P0 | Confirm MVP and account behavior | Complete — guest-first local MVP |
| 3 | P0 | Confirm mobile targets and build prerequisites | In progress — Android SDK unavailable |
| 4 | P0 | Configure Flutter app entry point | Complete |
| 5 | P0 | Establish feature-oriented project structure | Complete |
| 6 | P0 | Create theme and shared UI elements | Complete |
| 7 | P0 | Implement primary app navigation | Complete |
| 8 | P0 | Define learning content models | Complete |
| 9 | P0 | Add initial workplace-etiquette content | Complete — four topics, eight scenarios |
| 10 | P0 | Implement Home screen | Complete |
| 11 | P0 | Implement transparent guest-entry flow | Complete |
| 12 | P1 | Build searchable topic and scenario library | Complete |
| 13 | P1 | Build scenario guidance with Do’s and Don’ts | Complete |
| 14 | P1 | Implement quiz questions and answer selection | Complete |
| 15 | P1 | Implement quiz scoring and results | Complete |
| 16 | P1 | Implement self-assessment | Complete |
| 17 | P1 | Persist quiz and assessment progress locally | Complete |
| 18 | P1 | Build progress overview | Complete |
| 19 | P1 | Add saved scenarios | Complete |
| 20 | P1 | Implement local profile name | Complete |
| 21 | P1 | Implement settings and privacy information | Complete |
| 22 | P1 | Implement notification preference and limitation state | Complete |
| 23 | P1 | Implement About screen | Complete |
| 24 | P1 | Add startup, save, and empty-state feedback | Complete |
| 25 | P2 | Check key mobile layouts and accessibility | In progress |
| 26 | P2 | Add focused persistence and user-flow tests | Complete |
| 27 | P2 | Run formatting and static analysis | Complete — no analyzer issues |
| 28 | P2 | Run automated tests | Complete — all tests passed |
| 29 | P2 | Generate and verify Android APK/AAB | Blocked — Android SDK missing |
| 30 | P2 | Generate and verify iOS release build | Blocked — requires macOS/Xcode |
| 31 | P2 | Prepare app and developer documentation | Complete |
| 32 | P2 | Prepare GitHub delivery | Not started — requires user approval |

## Next steps

1. Install Android Studio and the Android SDK, then accept SDK licenses.
2. Verify an Android device/emulator is available and run the app on-device.
3. Generate and verify release APK and AAB.
4. Decide whether to add Firebase authentication/cloud sync or retain the
   guest-only local MVP.
5. Request approval before creating commits or pushing to GitHub.
