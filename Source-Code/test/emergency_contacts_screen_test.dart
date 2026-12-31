import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:responda/screens/emergency_contacts_screen.dart';

void main() {
  testWidgets('EmergencyContactsScreen lists Indian emergency numbers', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EmergencyContactsScreen()));
    expect(find.text('Emergency Contacts'), findsOneWidget);
    expect(find.text('112'), findsOneWidget);
    expect(find.text('108'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
    expect(find.text('1073'), findsOneWidget);
  });
}
