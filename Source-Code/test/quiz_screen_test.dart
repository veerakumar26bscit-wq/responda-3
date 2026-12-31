import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:responda/screens/quiz_screen.dart';

void main() {
  testWidgets('QuizScreen shows question and reveals explanation after selection', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: QuizScreen())));
    expect(find.text('QUESTION 1 OF 5'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);

    await tester.tap(find.text('Protection from civil and criminal liability when helping in good faith'));
    await tester.pump();
    expect(find.text('Score: 1'), findsOneWidget);
    expect(find.text('Next Question'), findsOneWidget);
  });
}
