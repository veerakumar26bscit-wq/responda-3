import 'package:flutter_test/flutter_test.dart';

import 'package:responda/app.dart';

void main() {
  testWidgets('Splash screen displays Responda logo and transitions', (tester) async {
    await tester.pumpWidget(const RespondaApp());
    expect(find.text('Responda'), findsOneWidget);
    expect(find.text('Accident Response & Legal Reference'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pump();
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Guides'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('App shell renders navigation', (tester) async {
    await tester.pumpWidget(const RespondaApp(showSplash: false));
    expect(find.text('Responda'), findsOneWidget);
    expect(find.text('Quick Topics'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Guides'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
