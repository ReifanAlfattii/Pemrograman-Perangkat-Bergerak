import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:student_dashboard/main.dart';
import 'package:student_dashboard/widgets/menu_card.dart';

void main() {
  testWidgets('counter never goes below zero and resets', (tester) async {
    await tester.pumpWidget(const StudentDashboardApp());

    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.tap(find.byIcon(Icons.remove)); // disabled at 0
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('favorite toggles and every tab and menu opens its page', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400); // phone-sized
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const StudentDashboardApp());

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    for (final menu in ['Flutter', 'Courses', 'Materials', 'Assignments']) {
      final card = find.widgetWithText(MenuCard, menu);
      await tester.scrollUntilVisible(
        card,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(find.byType(BackButton), findsOneWidget, reason: menu);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    await tester.scrollUntilVisible(
      find.text('Grades'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Grades'));
    await tester.pumpAndSettle();
    expect(find.text('Sample data for the lab exercise.'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('5053251046'), findsOneWidget);
  });
}
