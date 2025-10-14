import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mental_health_app/main.dart';
import 'package:mental_health_app/screens/auth_screen.dart';

import 'mock.dart';

void main() {
  setupFirebaseStorageMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  testWidgets('Renders AuthScreen when not logged in', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that AuthScreen is present.
    expect(find.byType(AuthScreen), findsOneWidget);
  });
}
