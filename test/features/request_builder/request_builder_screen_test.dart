import 'package:api_pocket/core/database/app_database.dart';
import 'package:api_pocket/core/theme/app_theme.dart';
import 'package:api_pocket/features/request_builder/presentation/screens/request_builder_screen.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _buildTestApp(AppDatabase db) {
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(db),
    ],
    child: MaterialApp(
      theme: AppTheme.dark,
      home: const RequestBuilderScreen(),
    ),
  );
}

void main() {
  testWidgets('RequestBuilderScreen tabs, validation, presets, and save flow',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(_buildTestApp(db));

    // Empty URL validation on Send
    await tester.tap(find.byKey(const Key('send_request_button')));
    await tester.pumpAndSettle();
    expect(find.text('URL is required.'), findsAtLeastNWidgets(1));

    // Enter URL with query parameter and verify Params tab sync
    await tester.enterText(
      find.byKey(const Key('request_url_input')),
      'https://api.example.com/users?role=admin',
    );
    await tester.pumpAndSettle();
    expect(find.text('role'), findsOneWidget);
    expect(find.text('admin'), findsOneWidget);

    // Switch to Headers tab and apply Content-Type preset
    await tester.tap(find.text('Headers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Content-Type: JSON'));
    await tester.pumpAndSettle();
    expect(find.text('Content-Type'), findsOneWidget);
    expect(find.text('application/json'), findsOneWidget);

    // Switch to Body tab and test invalid then valid JSON formatting
    await tester.tap(find.text('Body'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('json_body_input')),
      '{"name":',
    );
    await tester.pumpAndSettle();
    expect(find.text('Invalid JSON'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('json_body_input')),
      '{"name":"Ilham"}',
    );
    await tester.pumpAndSettle();
    expect(find.text('Valid JSON'), findsOneWidget);

    await tester.tap(find.text('Format JSON'));
    await tester.pumpAndSettle();
    expect(find.text('{\n  "name": "Ilham"\n}'), findsOneWidget);

    // Switch to Auth tab, select Bearer Token, and toggle visibility
    await tester.tap(find.text('Auth'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bearer Token'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('bearer_token_input')), findsOneWidget);

    final tokenFieldBefore = tester.widget<TextField>(
      find.byKey(const Key('bearer_token_input')),
    );
    expect(tokenFieldBefore.obscureText, isTrue);

    await tester.tap(find.byKey(const Key('toggle_bearer_visibility')));
    await tester.pumpAndSettle();
    final tokenFieldAfter = tester.widget<TextField>(
      find.byKey(const Key('bearer_token_input')),
    );
    expect(tokenFieldAfter.obscureText, isFalse);

    // Open Save Request dialog and save request metadata
    await tester.tap(find.byKey(const Key('appbar_save_request_button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('save_request_name_input')),
      'Create User',
    );
    await tester.tap(find.byKey(const Key('confirm_save_request_button')));
    await tester.pumpAndSettle();

    expect(find.text('Create User'), findsOneWidget);
  });

  testWidgets('RequestBuilderScreen has no pixel overflow on narrow screen with keyboard open',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.view.resetViewInsets();
    });

    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(_buildTestApp(db));
    await tester.pumpAndSettle();

    // Populate URL with query params so Params badge renders
    await tester.enterText(
      find.byKey(const Key('request_url_input')),
      'https://api.example.com/users?a=1&b=2',
    );
    await tester.pumpAndSettle();

    // Switch through Headers, Body (with invalid JSON error), and Auth
    await tester.tap(find.text('Headers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Content-Type: JSON'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Body'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('json_body_input')), '{"x":');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Auth'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bearer Token'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
