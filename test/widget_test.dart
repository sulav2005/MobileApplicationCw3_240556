import 'package:flutter_test/flutter_test.dart';

import 'package:classwork3/main.dart';

void main() {
  testWidgets('Dashboard is displayed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Area of Circle'), findsOneWidget);
    expect(find.text('Circle'), findsOneWidget);
    expect(find.text('Arithmetic'), findsWidgets);
    expect(find.text('Interest'), findsOneWidget);
    expect(find.text('Student'), findsOneWidget);
  });
}
