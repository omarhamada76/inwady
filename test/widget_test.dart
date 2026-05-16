// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:inwady/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const InWadyApp(showOnboarding: true));

    // Verify that onboarding page is shown (e.g. by looking for a text that should be there)
    // Since it's RTL and in Arabic, let's look for one of the onboarding titles.
    expect(find.text('ابدأ رحلتك الصحية معنا'), findsOneWidget);
  });
}
