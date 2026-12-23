import 'package:api_pocket/app.dart';
import 'package:api_pocket/core/database/app_database.dart';
import 'package:api_pocket/features/home/presentation/onboarding_controller.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

class _TestOnboardingRepository extends OnboardingRepository {
  _TestOnboardingRepository() : super(const FlutterSecureStorage());

  bool _done = false;

  @override
  Future<bool> isCompleted() async => _done;

  @override
  Future<void> markCompleted() async {
    _done = true;
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full MVP user journey: Onboarding -> Home -> Request -> Save -> Tabs',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          onboardingRepositoryProvider.overrideWithValue(
            _TestOnboardingRepository(),
          ),
        ],
        child: const ApiPocketApp(),
      ),
    );

    // Wait for Splash to navigate to Onboarding
    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pumpAndSettle();

    // Skip onboarding to reach Home dashboard
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Your API workspace is ready.'), findsOneWidget);

    // Open New Request
    await tester.tap(find.text('New Request'));
    await tester.pumpAndSettle();

    // Enter URL and save request to General collection
    await tester.enterText(
      find.byKey(const Key('request_url_input')),
      'https://jsonplaceholder.typicode.com/users',
    );
    await tester.tap(find.byKey(const Key('appbar_save_request_button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('save_request_name_input')),
      'List Users',
    );
    await tester.tap(find.byKey(const Key('confirm_save_request_button')));
    await tester.pumpAndSettle();

    // Return to Home and verify Saved requests counter updated to 1
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('1'), findsAtLeastNWidgets(1));

    // Check Collections, History, and Settings tabs
    await tester.tap(find.byKey(const Key('nav_tab_collections')));
    await tester.pumpAndSettle();
    expect(find.text('General'), findsOneWidget);

    await tester.tap(find.byKey(const Key('nav_tab_history')));
    await tester.pumpAndSettle();
    expect(find.text('History'), findsAtLeastNWidgets(1));

    await tester.tap(find.byKey(const Key('nav_tab_settings')));
    await tester.pumpAndSettle();
    expect(find.text('Default Request Timeout'), findsOneWidget);
  });
}
