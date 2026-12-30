# WomenScope

WomenScope is a Flutter application for Android, organized so feature code can grow
without coupling the app shell to its presentation details.

## Requirements

- Flutter stable with Dart 3.6 or later
- Android Studio or Android SDK command-line tools
- Android SDK platform selected by the installed Flutter SDK
- JDK 17
- Visual Studio Code with the Dart and Flutter extensions

Accept Android SDK licenses with `flutter doctor --android-licenses`, then run
`flutter doctor` to check the local toolchain.

## Run and verify

Open this directory as the VS Code workspace folder, or run these commands from
it:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
flutter build apk --release
```

The app's Android application ID is `com.womenscope.app`. Its minimum Android
version is API 23; compile and target SDK versions follow the installed Flutter
SDK. No Android permissions are declared in this phase because the starter app
does not use protected device capabilities. Add permissions only alongside a
feature that needs them.

## Project layout

```text
lib/
  app/                  App composition and entry point
  core/branding/        Reusable WomenScope logo and mark
  core/theme/           Shared design tokens and Material theme
  features/home/
    presentation/       Home screen
assets/branding/        SVG master logo and mark
test/                   Widget tests
android/                Native Android host and Gradle configuration
.vscode/                Editor settings, launch profiles, and tasks
```

Keep feature-specific domain and data code inside that feature when it is
introduced; promote shared code into `core/` only when multiple features need it.

## Brand and design system

The identity pairs a deep purple wordmark (`#624184`) with a lavender
scope-and-`W` mark (`#A78BCE`) on white (`#FFFFFF`). The Android launcher uses a
matching adaptive icon; Flutter screens use the accessible `WomenScopeLogo` and
`WomenScopeMark` widgets. SVG source artwork lives in `assets/branding/`.

`AppColors`, `AppSpacing`, and `AppRadii` provide shared palette and layout
tokens. `AppTheme` defines light and dark Material 3 themes, a sans-serif type
scale, and consistent button, card, icon, input, and dialog styles. The app
follows the system light/dark preference by default.

## Release signing

Release builds must be signed with an app-owned release key before distribution.
To enable local signing, create an ignored `android/key.properties` file with
`storeFile`, `storePassword`, `keyAlias`, and `keyPassword`; `storeFile` is
relative to `android/`. If that file exists but a property is missing, Gradle
reports the missing property; without it, release builds are unsigned. Do not
commit keystores or signing credentials; use a CI secret store for automated
releases.
