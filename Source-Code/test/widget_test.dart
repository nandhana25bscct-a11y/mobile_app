import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:skillflow/app.dart';
import 'package:skillflow/models/course.dart';
import 'package:skillflow/models/training_centre.dart';
import 'package:skillflow/utils/training_centre_maps_uri.dart';
import 'package:skillflow/widgets/skillflow_logo.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Google Maps searches use each physical centre address', () {
    final physicalCentres =
        sampleTrainingCentres.where((centre) => !centre.isOnline);

    expect(physicalCentres, hasLength(3));
    for (final centre in physicalCentres) {
      final uri = trainingCentreMapsUri(centre);

      expect(uri.scheme, 'https');
      expect(uri.host, 'www.google.com');
      expect(uri.path, '/maps/search/');
      expect(uri.queryParameters['api'], '1');
      expect(uri.queryParameters['query'], centre.address);
    }
  });

  testWidgets('Splash leads to the welcome screen', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());

    expect(find.text('SkillFlow'), findsOneWidget);
    expect(find.text('Learn. Grow. Flow.'), findsOneWidget);
    expect(find.byType(SkillFlowLogo), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(SkillFlowLogo),
        matching: find.byType(CustomPaint),
      ),
      findsOneWidget,
    );

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to SkillFlow'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Login opens a form with required field validation', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
  });

  testWidgets('Valid login starts a clearly labeled local demo session', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('login_email_field')),
      'demo.user@skillflow.test',
    );
    await tester.enterText(
      find.byType(TextFormField).last,
      'not-stored-password',
    );
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Demo'), findsOneWidget);
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Demo User'), findsOneWidget);
    expect(find.text('demo.user@skillflow.test'), findsOneWidget);
    expect(find.text('Local demo session - Password not saved'), findsOneWidget);
  });

  testWidgets('Forgot password opens an email reset form', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();

    expect(find.text('Reset your password'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email'), findsOneWidget);
  });

  testWidgets('Registration opens from Login and validates all fields', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create an account'));
    await tester.pumpAndSettle();

    expect(find.text('Create account'), findsOneWidget);
    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter your phone number'), findsOneWidget);
    expect(find.text('Enter a password'), findsOneWidget);
  });

  testWidgets('Valid registration opens a session with the submitted profile', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create an account'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const ValueKey('register_name_field')));
    await tester.enterText(
      find.byKey(const ValueKey('register_name_field')),
      'Priya Nair',
    );
    await tester.ensureVisible(find.byKey(const ValueKey('register_email_field')));
    await tester.enterText(
      find.byKey(const ValueKey('register_email_field')),
      'priya@example.test',
    );
    await tester.ensureVisible(find.byKey(const ValueKey('register_phone_field')));
    await tester.enterText(
      find.byKey(const ValueKey('register_phone_field')),
      '+1 555 010 2200',
    );
    await tester.ensureVisible(find.byType(TextFormField).last);
    await tester.enterText(find.byType(TextFormField).last, 'demo-password');
    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Priya'), findsOneWidget);
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Priya Nair'), findsOneWidget);
    expect(find.text('priya@example.test'), findsOneWidget);
    expect(find.text('+1 555 010 2200'), findsOneWidget);
  });

  testWidgets('Password reset clearly says that no email is sent in demo mode', (
    tester,
  ) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('forgot_password_email_field')),
      'demo@example.test',
    );
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Password recovery is unavailable in the local demo. No email was sent.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Get Started opens the dashboard and navigation', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Alex'), findsOneWidget);
    expect(find.text('SkillFlow'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Saved tab shows an empty state and links to Explore', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('No saved skills yet'), findsOneWidget);
    await tester.tap(find.text('Explore skills'));
    await tester.pumpAndSettle();
    expect(find.text('Find your next skill'), findsOneWidget);
  });

  testWidgets('Courses can be saved, removed, and restored from local storage', (tester) async {
    const courseTitle = 'Foundations of UI Design';
    const addTooltip = 'Save $courseTitle to favorites';
    const removeTooltip = 'Remove $courseTitle from favorites';

    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip(addTooltip));
    await tester.pumpAndSettle();
    expect(find.byTooltip(removeTooltip), findsOneWidget);

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text(courseTitle), findsOneWidget);
    await tester.tap(
      find.byKey(const ValueKey('saved_course_card_Foundations of UI Design')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Course details'), findsOneWidget);
    expect(find.text(courseTitle), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(removeTooltip));
    await tester.pumpAndSettle();
    expect(find.text('No saved skills yet'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.byTooltip(addTooltip), findsOneWidget);
    await tester.tap(find.byTooltip(addTooltip));
    await tester.pumpAndSettle();

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text(courseTitle), findsOneWidget);
    expect(find.byTooltip(removeTooltip), findsOneWidget);
  });

  testWidgets('Profile shows contact details and confirms logout', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('alex.morgan@example.com'), findsOneWidget);
    expect(find.text('+1 (555) 010-2048'), findsOneWidget);

    await tester.ensureVisible(find.text('Learning progress'));
    await tester.tap(find.text('Learning progress'));
    await tester.pumpAndSettle();
    expect(find.text('Your progress'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    final logoutButton = find.widgetWithText(OutlinedButton, 'Log out');
    await tester.ensureVisible(logoutButton);
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Your profile'), findsOneWidget);

    await tester.ensureVisible(logoutButton);
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to SkillFlow'), findsOneWidget);
  });

  testWidgets('Dashboard action opens the explore screen', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Explore skills'),
      250,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('dashboard_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(find.text('Explore skills'));
    await tester.pumpAndSettle();

    expect(find.text('Find your next skill'), findsOneWidget);
    expect(find.text('Available skill courses'), findsOneWidget);
    expect(find.text('Flutter for Beginners'), findsOneWidget);
  });

  testWidgets('Explore shows six skill categories in a grid', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Browse by skill'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.pumpAndSettle();

    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Design'), findsOneWidget);
    expect(find.text('Technology'), findsOneWidget);
    expect(find.text('Communication'), findsOneWidget);
    expect(find.text('Wellbeing'), findsOneWidget);
    expect(find.text('Business'), findsOneWidget);
    expect(find.text('Finance'), findsOneWidget);
  });

  testWidgets('Explore displays available skill courses', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Available skill courses'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Flutter for Beginners'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    expect(find.text('Flutter for Beginners'), findsOneWidget);
    expect(find.text('Technology - 12 lessons - Beginner'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Confident Communication'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    expect(find.text('Confident Communication'), findsOneWidget);
  });

  testWidgets('Every Explore course card opens complete matching details', (
    tester,
  ) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    final exploreScrollable = find.descendant(
      of: find.byKey(const ValueKey('explore_screen_list')),
      matching: find.byType(Scrollable),
    ).first;
    for (final course in sampleCourses) {
      final courseCard = find.byKey(
        ValueKey('explore_course_card_${course.title}'),
      );
      await tester.scrollUntilVisible(
        courseCard,
        300,
        scrollable: exploreScrollable,
      );
      await tester.tap(courseCard);
      await tester.pumpAndSettle();

      expect(find.text('Course details'), findsOneWidget);
      expect(find.text(course.title), findsOneWidget);
      expect(find.text(course.category), findsOneWidget);
      expect(find.text(course.level), findsOneWidget);
      expect(find.text(course.description), findsOneWidget);

      for (final detail in [
        course.fee,
        course.duration,
        course.eligibility,
        '${course.lessonCount} lessons',
        '${course.rating.toStringAsFixed(1)} / 5',
      ]) {
        final detailFinder = find.text(detail);
        await tester.ensureVisible(detailFinder);
        expect(detailFinder, findsOneWidget);
      }

      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Featured dashboard course cards open their matching details', (
    tester,
  ) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    final dashboardScrollable = find.descendant(
      of: find.byKey(const ValueKey('dashboard_screen_list')),
      matching: find.byType(Scrollable),
    ).first;
    for (final course in sampleCourses.take(3)) {
      final courseCard = find.byKey(
        ValueKey('featured_course_card_${course.title}'),
      );
      await tester.scrollUntilVisible(
        courseCard,
        250,
        scrollable: dashboardScrollable,
      );
      await tester.tap(courseCard);
      await tester.pumpAndSettle();

      expect(find.text('Course details'), findsOneWidget);
      expect(find.text(course.title), findsOneWidget);
      expect(find.text(course.description), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Selected courses can be compared by fee, duration, and rating', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    final exploreScrollable = find.descendant(
      of: find.byKey(const ValueKey('explore_screen_list')),
      matching: find.byType(Scrollable),
    ).first;
    final compareButton = find.byKey(
      const ValueKey('compare_selected_courses'),
    );
    for (var index = 0; index < 2; index++) {
      final course = sampleCourses[index];
      final selectButton = find.byKey(
        ValueKey('compare_course_${course.title}'),
      );
      await tester.scrollUntilVisible(
        selectButton,
        300,
        scrollable: exploreScrollable,
      );
      await tester.tap(selectButton);
    }
    await tester.scrollUntilVisible(
      compareButton,
      300,
      scrollable: exploreScrollable,
    );
    await tester.pumpAndSettle();
    expect(
      tester.widget<FilledButton>(compareButton).onPressed,
      isNotNull,
    );
    await tester.tap(compareButton);
    await tester.pumpAndSettle();

    expect(find.text('Compare courses'), findsOneWidget);
    expect(find.text('Foundations of UI Design'), findsOneWidget);
    expect(find.text('Flutter for Beginners'), findsOneWidget);
    expect(find.text(r'$120 / course'), findsOneWidget);
    expect(find.text(r'$180 / course'), findsOneWidget);
    expect(find.text('4 weeks'), findsOneWidget);
    expect(find.text('6 weeks'), findsOneWidget);
    expect(find.text('4.8 / 5'), findsOneWidget);
    expect(find.text('4.9 / 5'), findsOneWidget);
    expect(find.text('Mindful Wellbeing'), findsNothing);
  });

  testWidgets('Course details show requirements and Enroll now updates status', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Flutter for Beginners'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(find.text('Flutter for Beginners'));
    await tester.pumpAndSettle();

    expect(find.text('Course details'), findsOneWidget);
    expect(find.text(r'$180 / course'), findsOneWidget);
    expect(find.text('6 weeks'), findsOneWidget);
    expect(find.text('Basic computer skills; no coding experience needed.'), findsOneWidget);
    expect(find.text('4.9 / 5'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Enroll now'),
      250,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('course_details_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(find.text('Enroll now'));
    await tester.pumpAndSettle();

    expect(find.text('Course enrollment'), findsOneWidget);
    expect(find.text('Enroll in Flutter for Beginners'), findsOneWidget);
    await tester.ensureVisible(find.text('Submit enrollment'));
    await tester.tap(find.text('Submit enrollment'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter your phone number'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const ValueKey('enrollment_name_field')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('enrollment_name_field')),
      'Morgan Learner',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('enrollment_email_field')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('enrollment_email_field')),
      'morgan@example.test',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('enrollment_phone_field')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('enrollment_phone_field')),
      '+1 555 010 2200',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('submit_course_enrollment')),
    );
    await tester.tap(find.byKey(const ValueKey('submit_course_enrollment')));
    await tester.pumpAndSettle();

    expect(find.text('Enrolled'), findsOneWidget);
    final enrollmentConfirmation = find.text(
      'Enrollment is saved for this session only. No payment was taken.',
    );
    await tester.ensureVisible(enrollmentConfirmation);
    expect(enrollmentConfirmation, findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Enrolled')).onPressed,
      isNull,
    );
  });

  testWidgets('Explore shows training centre name, location, fee, and rating', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Northstar Training Centre'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Northstar Training Centre'), findsOneWidget);
    expect(find.text('Austin, TX'), findsNWidgets(2));
    expect(find.text(r'$240 / course'), findsOneWidget);
    expect(find.text('4.8'), findsOneWidget);
  });

  testWidgets('Nearby and online training centre cards open details', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('View all centres'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(find.text('View all centres'));
    await tester.pumpAndSettle();

    expect(find.text('Nearby centres'), findsOneWidget);
    expect(find.text('Online centres'), findsOneWidget);
    expect(find.text('View location'), findsNWidgets(3));
    expect(find.text('Online only'), findsNWidgets(2));
    for (final centre in sampleTrainingCentres.where((centre) => !centre.isOnline)) {
      final locationButton = tester.widget<TextButton>(
        find.byKey(ValueKey('view_location_${centre.name}')),
      );
      expect(locationButton.onPressed, isNotNull);
      expect(trainingCentreMapsUri(centre).queryParameters['query'], centre.address);
    }
    for (final onlineButton in tester.widgetList<OutlinedButton>(
      find.widgetWithText(OutlinedButton, 'Online only'),
    )) {
      expect(onlineButton.onPressed, isNull);
    }

    for (final name in [
      'Northstar Training Centre',
      'BrightPath Learning Hub',
      'SkillWorks Academy',
      'SkillFlow Online Academy',
      'OpenPath Virtual Campus',
    ]) {
      await tester.ensureVisible(find.text(name));
      await tester.pumpAndSettle();
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();

      expect(find.text('Centre details'), findsOneWidget);
      expect(find.text(name), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Training centre details show address and contact actions', (tester) async {
    const centreName = 'Northstar Training Centre';
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('View all centres'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(find.text('View all centres'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(centreName));
    await tester.tap(find.text(centreName));
    await tester.pumpAndSettle();

    final detailsScrollable = find.descendant(
      of: find.byKey(const ValueKey('training_centre_details_list')),
      matching: find.byType(Scrollable),
    ).first;
    for (final detail in [
      '1200 Learning Way, Austin, TX 78701',
      '+1 (512) 555-0142',
      'hello@northstar.example',
    ]) {
      await tester.scrollUntilVisible(
        find.text(detail),
        250,
        scrollable: detailsScrollable,
      );
      expect(find.text(detail), findsOneWidget);
    }

    final callButton = find.byKey(const ValueKey('call_training_centre'));
    await tester.ensureVisible(callButton);
    expect(tester.widget<FilledButton>(callButton).onPressed, isNotNull);
    final emailButton = find.byKey(const ValueKey('email_training_centre'));
    await tester.ensureVisible(emailButton);
    expect(tester.widget<OutlinedButton>(emailButton).onPressed, isNotNull);
  });

  testWidgets('Training centre reviews submit, update ratings, and persist locally', (tester) async {
    const centreName = 'Northstar Training Centre';

    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('View all centres'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(find.text('View all centres'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(centreName));
    await tester.tap(find.text(centreName));
    await tester.pumpAndSettle();

    final detailsScrollable = find.descendant(
      of: find.byKey(const ValueKey('training_centre_details_list')),
      matching: find.byType(Scrollable),
    ).first;
    await tester.scrollUntilVisible(
      find.text('No student reviews yet. Be the first to share your experience.'),
      250,
      scrollable: detailsScrollable,
    );
    expect(
      find.text('No student reviews yet. Be the first to share your experience.'),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('submit_centre_review')),
      250,
      scrollable: detailsScrollable,
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('submit_centre_review')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('submit_centre_review')));
    await tester.pumpAndSettle();
    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Enter your review'), findsOneWidget);
    expect(find.text('Select a star rating'), findsOneWidget);

    Future<void> submitReview({
      required String studentName,
      required String comment,
      required String ratingTooltip,
    }) async {
      final nameField = find.byKey(const ValueKey('reviewer_name_field'));
      await tester.scrollUntilVisible(
        nameField,
        250,
        scrollable: detailsScrollable,
      );
      await tester.enterText(nameField, studentName);
      tester.testTextInput.hide();
      await tester.pumpAndSettle();

      final rating = find.byKey(
        ValueKey('review_star_${ratingTooltip.split(' ').first}'),
      );
      await tester.scrollUntilVisible(
        rating,
        250,
        scrollable: detailsScrollable,
      );
      await tester.tap(rating);
      await tester.pumpAndSettle();

      final commentField = find.byKey(const ValueKey('review_comment_field'));
      await tester.scrollUntilVisible(
        commentField,
        250,
        scrollable: detailsScrollable,
      );
      await tester.enterText(commentField, comment);
      tester.testTextInput.hide();
      await tester.pumpAndSettle();

      final submitButton = find.byKey(const ValueKey('submit_centre_review'));
      await tester.scrollUntilVisible(
        submitButton,
        250,
        scrollable: detailsScrollable,
      );
      await tester.tap(submitButton);
      await tester.pumpAndSettle();
    }

    await submitReview(
      studentName: 'Jamie Learner',
      comment: 'The instructor made every lesson clear.',
      ratingTooltip: '5 stars',
    );
    final firstAverage = find.text('5.0 out of 5 - 1 student review');
    await tester.scrollUntilVisible(
      firstAverage,
      -250,
      scrollable: detailsScrollable,
    );
    expect(firstAverage, findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Jamie Learner'),
      250,
      scrollable: detailsScrollable,
    );
    expect(find.text('Jamie Learner'), findsOneWidget);

    await submitReview(
      studentName: 'Taylor Student',
      comment: 'Helpful classes and welcoming staff.',
      ratingTooltip: '3 stars',
    );
    final updatedAverage = find.text('4.0 out of 5 - 2 student reviews');
    await tester.scrollUntilVisible(
      updatedAverage,
      -250,
      scrollable: detailsScrollable,
    );
    expect(updatedAverage, findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Taylor Student'),
      250,
      scrollable: detailsScrollable,
    );
    expect(find.text('Taylor Student'), findsOneWidget);
    expect(find.text('4.0 out of 5 - 2 student reviews'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('View all centres'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(find.text('View all centres'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(centreName));
    await tester.tap(find.text(centreName));
    await tester.pumpAndSettle();

    expect(find.text('4.0 out of 5 - 2 student reviews'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Jamie Learner'),
      250,
      scrollable: detailsScrollable,
    );
    expect(find.text('Jamie Learner'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Taylor Student'),
      250,
      scrollable: detailsScrollable,
    );
    expect(find.text('Taylor Student'), findsOneWidget);
  });

  testWidgets('Training centre filters combine category, location, and budget', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('View all centres'),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('explore_screen_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(find.text('View all centres'));
    await tester.pumpAndSettle();

    Future<void> selectFilter(String key, String option) async {
      await tester.tap(find.byKey(ValueKey(key)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(option).last);
      await tester.pumpAndSettle();
    }

    await selectFilter('centre_category_filter', 'Finance');
    await selectFilter('centre_location_filter', 'Online');
    await selectFilter('centre_budget_filter', r'Under $100');

    expect(find.text('1 centre found'), findsOneWidget);
    expect(find.text('OpenPath Virtual Campus'), findsOneWidget);
    expect(find.text('SkillFlow Online Academy'), findsNothing);
    expect(find.text('Nearby centres'), findsNothing);
    expect(find.text('Online centres'), findsOneWidget);

    await selectFilter('centre_budget_filter', r'Over $200');
    expect(find.text('0 centres found'), findsOneWidget);
    expect(find.text('No training centres match these filters.'), findsOneWidget);
  });

  testWidgets('Home search matches sample course names and can be cleared', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    final searchField = find.byKey(const ValueKey('home_course_search'));
    await tester.enterText(searchField, 'flutter');
    await tester.pumpAndSettle();

    expect(find.text('Flutter for Beginners'), findsOneWidget);
    expect(find.text('Foundations of UI Design'), findsNothing);

    await tester.enterText(searchField, 'Development');
    await tester.pumpAndSettle();
    expect(find.text('Flutter for Beginners'), findsNothing);
    expect(find.text('No featured courses match your search.'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Foundations of UI Design'), findsOneWidget);
  });
}
