# FoodShare

FoodShare is a Flutter Android demo for sharing surplus food with local
community organizations. Donations, requests, profiles, and notifications use
in-memory sample data; the app does not require a backend or network access.

## Run in a browser

Install the Flutter stable SDK. Flutter includes Dart, so a separate Dart
installation is not needed. From this directory start the web development
server:

```powershell
flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8080
```

Open [http://localhost:8080](http://localhost:8080). The Flutter SDK is needed
to compile the Dart source and run the local web server; Chrome or another
modern browser displays the app.

## Run on Android

Install the Flutter stable SDK and Android Studio with the Android SDK, then
from this directory run:

```powershell
flutter pub get
flutter run
```

Sign in with a demo account from the welcome screen, or create a local demo
profile. The demo donor is `donor@foodshare.org`; the demo community partner is
`ngo@foodshare.org`. Any password of at least four characters works.

## Build an Android APK

From this directory run:

```powershell
flutter build apk --release
```

The APK is written to
`build\app\outputs\flutter-apk\app-release.apk`. For distribution, configure
your own Android signing key using the Flutter Android deployment guide; the
default release build is not signed for Play Store publishing. The Android SDK and Gradle wrapper scripts are required for APK builds. The
Android wrapper scripts are not included yet; the browser preview does not need
the Android SDK.

## Project layout

- `lib\models` - donation, notification, and user data models
- `lib\data` - local demonstration data
- `lib\state` - session state and application actions
- `lib\screens` - login, donation, browse, profile, settings, and help screens
- `lib\theme` and `lib\widgets` - reusable styles, logo, and UI components
- `android` - Android application and Flutter Gradle configuration
