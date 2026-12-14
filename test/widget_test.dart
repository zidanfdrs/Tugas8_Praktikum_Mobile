// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:tugas8/main.dart';
import 'package:tugas8/theme_provider.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('saves and restores the user name', (WidgetTester tester) async {
    Future<void> pumpApp() async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
          child: const MyApp(),
        ),
      );
      await tester.pumpAndSettle();
    }

    await pumpApp();
    await tester.enterText(find.byKey(const Key('user-name-input')), 'Ayu');
    await tester.tap(find.byKey(const Key('save-user-name')));
    await tester.pumpAndSettle();

    expect(find.text('Halo, Ayu!'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await pumpApp();

    expect(find.text('Halo, Ayu!'), findsOneWidget);
  });
}
