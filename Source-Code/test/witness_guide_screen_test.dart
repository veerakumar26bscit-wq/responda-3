import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:responda/screens/witness_guide_screen.dart';

void main() {
  testWidgets('WitnessGuideScreen updates progress counter when step checked', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: WitnessGuideScreen()));
    expect(find.text('0 / 6'), findsOneWidget);

    await tester.tap(find.text('1. Ensure Your Safety First'));
    await tester.pump();
    expect(find.text('1 / 6'), findsOneWidget);
  });
}
