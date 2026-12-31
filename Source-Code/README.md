# SkillFlow

SkillFlow is a Flutter learning app starter with welcome, sign-in, and
registration flows, a Material 3 dashboard with searchable featured courses,
an Explore catalogue with course details and enrollment, skill categories, and
training centres, plus progress and profile screens. App code is organized under
`lib/`:

```text
lib/
├── app.dart
├── main.dart
├── models/
│   └── course.dart
├── screens/
│   ├── course_details_screen.dart
│   ├── dashboard_screen.dart
│   ├── explore_screen.dart
│   ├── forgot_password_screen.dart
│   ├── login_screen.dart
│   ├── progress_screen.dart
│   ├── profile_screen.dart
│   ├── registration_screen.dart
│   ├── saved_screen.dart
│   ├── splash_screen.dart
│   └── welcome_screen.dart
├── theme/
│   └── app_theme.dart
└── widgets/
    └── skillflow_logo.dart
```

## Run the app

```powershell
flutter pub get
flutter run
```

Run the widget tests and static analysis with `flutter test` and `flutter analyze`.

