import 'package:api_pocket/app.dart';
import 'package:api_pocket/features/collections/data/collections_repository.dart';
import 'package:api_pocket/features/history/data/history_repository.dart';
import 'package:api_pocket/features/home/presentation/onboarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeOnboardingRepository extends OnboardingRepository {
  _FakeOnboardingRepository({this.completed = false})
      : super(const FlutterSecureStorage());

  bool completed;

  @override
  Future<bool> isCompleted() async => completed;

  @override
  Future<void> markCompleted() async {
    completed = true;
  }
}

void main() {
  testWidgets('Splash navigates to Onboarding and skips to Home dashboard',
      (tester) async {
    final fakeRepo = _FakeOnboardingRepository(completed: false);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          onboardingRepositoryProvider.overrideWithValue(fakeRepo),
          totalSavedRequestsCountProvider.overrideWith((_) => Stream.value(0)),
          totalHistoryCountProvider.overrideWith((_) => Stream.value(0)),
          latestHistoryEntryProvider.overrideWith((_) => Stream.value(null)),
          historyStreamProvider.overrideWith((_) => Stream.value(const [])),
          collectionsStreamProvider.overrideWith((_) => Stream.value(const [])),
        ],
        child: const ApiPocketApp(),
      ),
    );

    expect(find.text('API Pocket'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pumpAndSettle();

    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Your API workspace is ready.'), findsOneWidget);
    expect(find.text('New Request'), findsOneWidget);
    expect(find.byKey(const Key('nav_tab_home')), findsOneWidget);
    expect(find.byKey(const Key('nav_tab_collections')), findsOneWidget);
    expect(find.byKey(const Key('nav_tab_history')), findsOneWidget);
    expect(find.byKey(const Key('nav_tab_settings')), findsOneWidget);

    await tester.tap(find.byKey(const Key('nav_tab_collections')));
    await tester.pumpAndSettle();
    expect(find.text('Collections'), findsAtLeastNWidgets(1));

    await tester.tap(find.byKey(const Key('nav_tab_settings')));
    await tester.pumpAndSettle();
    expect(find.text('Environments'), findsOneWidget);
    expect(find.text('Import / Export'), findsOneWidget);
  });

  testWidgets('Home dashboard and floating pill nav have zero overflow on 360x640',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final fakeRepo = _FakeOnboardingRepository(completed: true);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          onboardingRepositoryProvider.overrideWithValue(fakeRepo),
          totalSavedRequestsCountProvider.overrideWith((_) => Stream.value(12)),
          totalHistoryCountProvider.overrideWith((_) => Stream.value(48)),
          latestHistoryEntryProvider.overrideWith((_) => Stream.value(null)),
          historyStreamProvider.overrideWith((_) => Stream.value(const [])),
          collectionsStreamProvider.overrideWith((_) => Stream.value(const [])),
        ],
        child: const ApiPocketApp(),
      ),
    );

    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pumpAndSettle();

    expect(find.text('New Request'), findsOneWidget);
    expect(find.text('Import / Export'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
