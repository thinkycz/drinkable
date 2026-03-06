import 'package:flutter_test/flutter_test.dart';

import 'package:drinkable/main.dart';

void main() {
  testWidgets('App starts', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Drinkable'), findsNothing); // Verify basic startup doesn't crash
  });
}
