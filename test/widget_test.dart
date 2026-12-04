import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/custom_button.dart';
import 'package:flutter_application_1/custom_text.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Renders CustomText and CustomButton widgets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(CustomText), findsNWidgets(2));
    expect(find.byType(CustomButton), findsOneWidget);
    expect(find.text('My First Flutter App'), findsOneWidget);
    expect(find.text('Click Me!'), findsOneWidget);

    await tester.tap(find.byType(CustomButton));
    await tester.pump();
  });
}
