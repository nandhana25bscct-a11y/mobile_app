# SkillFlow

SkillFlow is a Flutter learning app starter with welcome, sign-in, and
registration flows, a Material 3 dashboard with searchable featured courses,
an Explore catalogue with course details, enrollment, course comparison, and
locally saved favorite courses, skill categories, and filterable nearby and
online training centres with contact details, call/email and Google Maps
actions, and locally stored student reviews, plus progress and profile screens.
Named Navigator routes connect onboarding, account flows, and learning progress.
Course cards on Home, Explore, and Saved open their matching details. Enrolling
opens a validated, session-only demo form; no payment or personal data is saved.

Sign-in and registration run in local demo mode: valid form submissions open a
session-only profile. Credentials are not authenticated against an account
service, and passwords are never saved; profile details remain in memory only
for the current session. Password recovery is unavailable without an email
service and does not send an email.

App code is organized under `lib/`:

```text
lib/
├── app.dart
├── main.dart
├── models/
│   ├── course.dart
│   ├── demo_profile.dart
│   └── training_centre.dart
├── screens/
│   ├── course_details_screen.dart
│   ├── course_enrollment_screen.dart
│   ├── dashboard_screen.dart
│   ├── explore_screen.dart
│   ├── forgot_password_screen.dart
│   ├── login_screen.dart
│   ├── progress_screen.dart
│   ├── profile_screen.dart
│   ├── registration_screen.dart
│   ├── saved_screen.dart
│   ├── splash_screen.dart
│   ├── training_centre_details_screen.dart
│   ├── training_centres_screen.dart
│   └── welcome_screen.dart
├── theme/
│   └── app_theme.dart
└── widgets/
    ├── skillflow_logo.dart
    └── training_centre_card.dart
```

The custom blue-and-white launcher mark is at `assets/icon.png`.

## Run the app

```powershell
flutter pub get
flutter run
```

Run the widget tests and static analysis with `flutter test` and `flutter analyze`.

