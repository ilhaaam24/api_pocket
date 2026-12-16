import 'package:api_pocket/app.dart';
import 'package:api_pocket/features/collections/data/collections_repository.dart';
import 'package:api_pocket/features/history/data/history_repository.dart';
import 'package:api_pocket/features/home/presentation/onboarding_controller.dart';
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
          collectionsStreamProvider.overrideWith((_) => Stream.value(const [])),
        ],
        child: const ApiPocketApp(),
      ),
    );

    expect(find.text('API Pocket'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Your API workspace is ready.'), findsOneWidget);
    expect(find.text('New Request'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Collections'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.text('Collections'));
    await tester.pumpAndSettle();
    expect(find.text('Collections'), findsAtLeastNWidgets(1));

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Environments'), findsOneWidget);
    expect(find.text('API Pocket Pro'), findsOneWidget);
  });
}
