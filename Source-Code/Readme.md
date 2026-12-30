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
- A Firebase project with Email/Password Authentication enabled to use accounts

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
SDK. The app requests internet access for Firebase Authentication; it does not
request runtime permissions.

## Authentication and guest access

Public app content is available without an account. Users can optionally create
an account or sign in with email and password, request a password-reset email,
and sign out. Passwords are sent directly to Firebase Authentication and are
never stored in WomenScope preferences. New passwords must contain at least
eight characters, an uppercase letter, a lowercase letter, and a number. Login
and password-reset messages avoid revealing whether an email is registered.

To enable account services:

1. Create a Firebase project and add an Android app with application ID
   `com.womenscope.app`.
2. Enable **Email/Password**, use a strong password policy matching the app's
   validation, and keep email-enumeration protection enabled in Firebase
   Authentication.
3. Download that app's `google-services.json` into `android/app/`.
4. Run `flutter pub get`, then rebuild the Android app.

The Google Services Gradle plugin is applied only when this configuration file
exists, so an unconfigured build can still be used in guest mode. Account
screens report when Firebase is unavailable; guest access does not depend on
Firebase. Firebase client configuration is not a substitute for server-side
security rules; never add service-account credentials to the app or repository.

## Project layout

```text
lib/
  app/                  App composition and entry point
  core/branding/        Reusable WomenScope logo and mark
  core/localization/    English and Tamil copy, language controller, selector
  core/preferences/     Local language and onboarding-completion storage
  core/theme/           Shared design tokens, breakpoints, and Material theme
  features/authentication/
    application/        Authentication state controller
    data/               Firebase Authentication adapter
    domain/             Auth repository contract and user model
    presentation/       Sign-up, sign-in, and password recovery
  features/home/
    presentation/       Responsive public home and optional account actions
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
onboarding status are restored from local preferences while the splash is
visible. Authentication state is initialized independently; guests can access
public screens without waiting for an account or network connection. First-time
users see four short onboarding steps about rights, learning, support, and
privacy. Completing or skipping onboarding is saved so later launches go
directly to home. The timer is cancelled if the splash is disposed, and
reduced-motion settings disable the transition. English and Tamil are available
during onboarding and later from Settings.

## Release signing

Release builds must be signed with an app-owned release key before distribution.
To enable local signing, create an ignored `android/key.properties` file with
`storeFile`, `storePassword`, `keyAlias`, and `keyPassword`; `storeFile` is
relative to `android/`. If that file exists but a property is missing, Gradle
reports the missing property; without it, release builds are unsigned. Do not
commit keystores or signing credentials; use a CI secret store for automated
releases.
