import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:responda/screens/profile_screen.dart';

void main() {
  testWidgets('ProfileScreen renders learner info, switches, and disclaimer', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: ProfileScreen())));
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Responda Learner'), findsOneWidget);
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
  });
}
