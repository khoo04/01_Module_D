// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ws_module_d/main.dart' as app;

Future<void> logAndInfo(
    int step, String description, WidgetTester tester) async {
  await tester.pumpAndSettle();

  print("Step No: $step, $description");

  await Future.delayed(const Duration(seconds: 10));

  await tester.pumpAndSettle();
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Integration Testing', (WidgetTester tester) async {
    app.main();

    await logAndInfo(1, "Launch the App", tester);

    await tester.tap(find.byKey(Key('drawer_button')));

    await logAndInfo(2, "Open Drawer", tester);

    await tester.tap(find.text("Malaysia"));

    await logAndInfo(3, "Select Malaysia under Country List", tester);

    await tester.tap(find.text("Trade and Economic Cooperation"));

    await logAndInfo(4, "Click Trade and Economic Cooperation", tester);

    await tester.scrollUntilVisible(find.textContaining("Digital Economy"), -10,
        scrollable: find.descendant(
            of: find.byKey(const Key("filtered-list")),
            matching: find.byType(Scrollable)));

    await logAndInfo(5, "Scrool until Digital Economy", tester);

    await tester.tap(find.byKey(Key('drawer_button')));

    await logAndInfo(6, "Open drawer again", tester);

    await tester.tap(find.byKey(Key('search-now')));

    await logAndInfo(7, "Search area open", tester);

    await tester.enterText(find.byKey(const Key('t_field')), "policy");

    await logAndInfo(8, "Enter title keyword", tester);

    await tester.enterText(find.byKey(Key('c_field')), "Thailand");

    await logAndInfo(9, "Enter country keyword", tester);

    await tester.enterText(find.byKey(Key('sd_field')), "03/01/2025");
    await tester.enterText(find.byKey(Key('ed_field')), "03/31/2025");

    await logAndInfo(10, "Enter start/end date", tester);

    await tester.tap(find.byKey(Key('search-button')));

    await tester.pumpAndSettle();

    await logAndInfo(11, "Tap search icon", tester);

    // await tester.scrollUntilVisible(find.textContaining("Digital Economy"), -10,
    //     scrollable: find.descendant(
    //         of: find.byKey(const Key("filtered-list")),
    //         matching: find.byType(Scrollable)));

    // Build our app and trigger a frame.
  });
}
