import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_localization_demo/main.dart';

void main() {
  testWidgets('shows localized demo content', (WidgetTester tester) async {
    await tester.pumpWidget(const LocalizationDemoApp());

    expect(find.text('Localization Demo'), findsOneWidget);
    expect(find.text('Build multilingual Flutter apps'), findsOneWidget);
    expect(find.text('Create report'), findsOneWidget);
  });

  testWidgets('switches to Spanish', (WidgetTester tester) async {
    await tester.pumpWidget(const LocalizationDemoApp());

    await tester.tap(find.text('English'));
    await tester.pump();
    await tester.tap(find.text('Español').last);
    await tester.pumpAndSettle();

    expect(find.text('Demo de localización'), findsOneWidget);
  });
}
