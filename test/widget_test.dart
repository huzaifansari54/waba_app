// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:flutter_test/flutter_test.dart';

import 'package:waba_app/main.dart';
import 'package:waba_app/core/di/injection.dart';

void main() {
  setUpAll(() {
    setupLocator();
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WhatsAppCloneApp());
    await tester.pumpAndSettle();

    // Verify that we are on the home screen with Tabs.
    expect(find.text('CHATS'), findsOneWidget);
    expect(find.text('STATUS'), findsOneWidget);
  });
}
