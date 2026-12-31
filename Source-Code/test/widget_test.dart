import 'package:flutter_test/flutter_test.dart';

import 'package:skillflow/app.dart';

void main() {
  testWidgets('Splash displays SkillFlow branding before opening the app', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());

    expect(find.text('SkillFlow'), findsOneWidget);
    expect(find.text('Learn. Grow. Flow.'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Alex'), findsOneWidget);
  });

  testWidgets('App shell renders SkillFlow dashboard and navigation', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('SkillFlow'), findsOneWidget);
    expect(find.text('Good morning, Alex'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Dashboard action opens the explore screen', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore skills'));
    await tester.pumpAndSettle();

    expect(find.text('Find your next skill'), findsOneWidget);
    expect(find.text('Technology'), findsOneWidget);
  });
}
