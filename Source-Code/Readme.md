# WomenScope

WomenScope is a Flutter application for Android that helps women explore rights,
options, and resources with confidence. Feature code is organized to grow without
coupling the app shell to presentation details.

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
  core/localization/    English and Tamil copy, language controller, selector
  core/preferences/     Local language and onboarding-completion storage
  core/theme/           Shared design tokens, breakpoints, and Material theme
  features/home/
    presentation/       Responsive, localized home screen
  features/onboarding/
    presentation/       Four-step introduction and language selection
  features/settings/
    presentation/       Settings and language change
  features/splash/
    presentation/       Branded startup and onboarding handoff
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

The home screen respects system text scaling, keeps content scrollable on short
screens, and switches to two columns at 720 logical pixels. Text scaling above
1.3 returns it to a readable single column with a constrained line length.
Semantic headings, labelled branding, decorative-icon exclusions, and 48-pixel
minimum control targets support assistive technology and easier interaction.

## Startup and onboarding

Android displays the branded native launch icon while Flutter starts. The Flutter
splash then presents the WomenScope logo and localized tagline, holds for 500 ms
after its first frame, and fades into the next screen. Saved language and
onboarding status are restored from local preferences in parallel with the
splash; startup makes no network requests. First-time users see four short
onboarding steps about rights, learning, support, and privacy. Completing or
skipping onboarding is saved so later launches go directly to home. The timer is
cancelled if the splash is disposed, and reduced-motion settings disable the
transition. English and Tamil are available during onboarding and later from
Settings.

## Release signing

Release builds must be signed with an app-owned release key before distribution.
To enable local signing, create an ignored `android/key.properties` file with
`storeFile`, `storePassword`, `keyAlias`, and `keyPassword`; `storeFile` is
relative to `android/`. If that file exists but a property is missing, Gradle
reports the missing property; without it, release builds are unsigned. Do not
commit keystores or signing credentials; use a CI secret store for automated
releases.
