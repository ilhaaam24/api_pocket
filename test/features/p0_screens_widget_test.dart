import 'package:api_pocket/core/theme/app_theme.dart';
import 'package:api_pocket/features/collections/data/collections_repository.dart';
import 'package:api_pocket/features/collections/presentation/collections_screen.dart';
import 'package:api_pocket/features/environments/data/environments_repository.dart';
import 'package:api_pocket/features/environments/presentation/environments_screen.dart';
import 'package:api_pocket/features/history/data/history_repository.dart';
import 'package:api_pocket/features/history/presentation/history_screen.dart';
import 'package:api_pocket/features/import_export/presentation/import_export_screen.dart';
import 'package:api_pocket/features/premium/presentation/pro_upgrade_screen.dart';
import 'package:api_pocket/features/settings/presentation/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CollectionsScreen displays saved collections and counts',
      (tester) async {
    final sampleCollections = [
      CollectionSummary(
        id: 1,
        name: 'Auth Service',
        description: 'Login and token endpoints',
        requestCount: 4,
        updatedAt: DateTime(2026, 12, 16),
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          collectionsStreamProvider.overrideWith(
            (_) => Stream.value(sampleCollections),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const CollectionsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Collections'), findsOneWidget);
    expect(find.text('Auth Service'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
  });

  testWidgets('HistoryScreen renders entries and filters by search query',
      (tester) async {
    final entries = [
      HistoryEntry(
        id: 1,
        method: 'GET',
        url: 'https://api.example.com/users',
        maskedHeaders: const {'Authorization': 'Bearer ••••••••'},
        requestBody: '',
        statusCode: 200,
        durationMs: 95,
        responseSize: 420,
        executedAt: DateTime(2026, 12, 16, 10, 30),
      ),
      HistoryEntry(
        id: 2,
        method: 'POST',
        url: 'https://api.example.com/orders',
        maskedHeaders: const {},
        requestBody: '{"item":1}',
        statusCode: 201,
        durationMs: 140,
        responseSize: 128,
        executedAt: DateTime(2026, 12, 16, 10, 35),
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          historyStreamProvider.overrideWith((_) => Stream.value(entries)),
        ],
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const HistoryScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('https://api.example.com/users'), findsOneWidget);
    expect(find.text('https://api.example.com/orders'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('history_search_input')),
      'orders',
    );
    await tester.pumpAndSettle();

    expect(find.text('https://api.example.com/orders'), findsOneWidget);
    expect(find.text('https://api.example.com/users'), findsNothing);
  });

  testWidgets('EnvironmentsScreen masks secret variables in UI',
      (tester) async {
    const envs = [
      EnvironmentSummary(
        id: 1,
        name: 'Staging',
        isActive: true,
        variables: [
          EnvironmentVariableItem(
            id: 10,
            environmentId: 1,
            key: 'base_url',
            value: 'https://staging.example.com',
            isSecret: false,
          ),
          EnvironmentVariableItem(
            id: 11,
            environmentId: 1,
            key: 'api_secret',
            value: 'super_secret_should_not_render',
            isSecret: true,
          ),
        ],
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          environmentsStreamProvider.overrideWith((_) => Stream.value(envs)),
        ],
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const EnvironmentsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Staging'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('{{base_url}}'), findsOneWidget);
    expect(find.text('https://staging.example.com'), findsOneWidget);
    expect(find.text('{{api_secret}}'), findsOneWidget);
    expect(find.text('super_secret_should_not_render'), findsNothing);
    expect(find.text('••••••••'), findsOneWidget);
  });

  testWidgets('SettingsScreen toggles local HTTP and opens Privacy dialog',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const SettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('theme_mode_selector')), findsOneWidget);
    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();

    expect(find.text('Default Request Timeout'), findsOneWidget);
    expect(find.text('Allow Local Network HTTP'), findsOneWidget);

    await tester.tap(find.byKey(const Key('allow_local_http_switch')));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Privacy Policy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Privacy Policy'));
    await tester.pumpAndSettle();

    expect(find.text('Privacy & Local Storage'), findsOneWidget);
  });

  testWidgets('ProUpgradeScreen and ImportExportScreen render cleanly',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const ProUpgradeScreen(),
        ),
      ),
    );
    expect(find.text('COMING SOON'), findsOneWidget);
    expect(find.text('Up to 3'), findsOneWidget);
    expect(find.text('Unlimited'), findsAtLeastNWidgets(3));

    await tester.pumpWidget(
      ProviderScope(
        key: const ValueKey('import_export_scope'),
        overrides: [
          collectionsStreamProvider.overrideWith((_) => Stream.value(const [])),
        ],
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const ImportExportScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Export JSON Backup'), findsOneWidget);
    expect(find.text('Select JSON File'), findsOneWidget);
  });
}
