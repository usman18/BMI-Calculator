import 'package:flutter_test/flutter_test.dart';

import 'package:bmi_cal/main.dart';

void main() {
  testWidgets('Home page renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('BMI CALCULATOR'), findsOneWidget);
    expect(find.text('Age'), findsOneWidget);
    expect(find.text('21'), findsOneWidget);
  });
}
