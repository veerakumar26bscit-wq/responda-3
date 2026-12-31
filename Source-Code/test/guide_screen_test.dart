import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:responda/screens/guide_screen.dart';

void main() {
  testWidgets('GuideScreen displays legal modules and offline badge', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: GuideScreen())));
    expect(find.text('Legal Guides'), findsOneWidget);
    expect(find.text('Available Offline — No internet needed'), findsOneWidget);
    expect(find.text('Good Samaritan Protection'), findsOneWidget);
    expect(find.text('Duty to Stop & Report'), findsOneWidget);
  });

  testWidgets('GuideScreen filters bookmarked guides when chip is tapped', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: GuideScreen())));
    await tester.tap(find.text('Bookmarked (0)'));
    await tester.pump();
    expect(find.textContaining('No bookmarked guides yet'), findsOneWidget);
  });
}
