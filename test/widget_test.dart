import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:discere2/main.dart';

void main() {
  testWidgets('registrar sessão soma 1 ao contador', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DiscereApp());

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
