import 'package:api_pocket/core/network/network_exceptions.dart';
import 'package:api_pocket/core/theme/app_theme.dart';
import 'package:api_pocket/features/response_viewer/domain/entities/api_response.dart';
import 'package:api_pocket/features/response_viewer/presentation/response_controller.dart';
import 'package:api_pocket/features/response_viewer/presentation/response_viewer_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FixedResponseController extends LatestResponseController {
  _FixedResponseController(this._initial);

  final ApiResponse? _initial;

  @override
  ApiResponse? build() => _initial;
}

Widget _buildViewer(ApiResponse? response) {
  return ProviderScope(
    overrides: [
      latestResponseProvider.overrideWith(
        () => _FixedResponseController(response),
      ),
    ],
    child: MaterialApp(
      theme: AppTheme.dark,
      home: const ResponseViewerScreen(),
    ),
  );
}

void main() {
  testWidgets('renders 200 OK JSON, search matches, Raw tab, and Headers tab',
      (tester) async {
    final response = ApiResponse(
      statusCode: 200,
      statusMessage: 'OK',
      durationMs: 124,
      responseSize: 1228,
      body: '{"success":true,"data":{"id":101,"name":"Ilham","owner":"ilham"}}',
      headers: const {
        'content-type': ['application/json; charset=utf-8'],
        'x-request-id': ['req-001'],
      },
      executedAt: DateTime(2026, 12, 16),
    );

    await tester.pumpWidget(_buildViewer(response));

    expect(find.text('200 OK'), findsOneWidget);
    expect(find.text('124 ms'), findsOneWidget);
    expect(find.text('1.2 KB'), findsOneWidget);
    expect(find.text('Pretty JSON'), findsOneWidget);

    // Search in Pretty JSON
    await tester.enterText(
      find.byKey(const Key('response_search_input')),
      'ilham',
    );
    await tester.pumpAndSettle();
    expect(find.text('2 matches'), findsOneWidget);

    // Switch to Raw tab
    await tester.tap(find.text('Raw'));
    await tester.pumpAndSettle();
    expect(find.text('Copy Raw'), findsOneWidget);

    // Switch to Headers tab
    await tester.tap(find.text('Headers'));
    await tester.pumpAndSettle();
    expect(find.text('content-type'), findsOneWidget);
    expect(find.text('req-001'), findsOneWidget);
    expect(find.text('Copy Headers'), findsOneWidget);
  });

  testWidgets('renders 401 Unauthorized response', (tester) async {
    final unauthorized = ApiResponse(
      statusCode: 401,
      statusMessage: 'Unauthorized',
      durationMs: 85,
      responseSize: 32,
      body: '{"error":"Invalid token"}',
      executedAt: DateTime(2026, 12, 16),
    );

    await tester.pumpWidget(_buildViewer(unauthorized));
    expect(find.text('401 Unauthorized'), findsOneWidget);
    expect(find.text('401'), findsOneWidget);
  });

  testWidgets('renders 500 Server Error and truncated warning banner',
      (tester) async {
    final serverError = ApiResponse(
      statusCode: 500,
      statusMessage: 'Internal Server Error',
      durationMs: 310,
      responseSize: 40,
      body: '{"error":"Database offline"}',
      isTruncated: true,
      executedAt: DateTime(2026, 12, 16),
    );

    await tester.pumpWidget(_buildViewer(serverError));
    expect(find.text('500 Internal Server Error'), findsOneWidget);
    expect(
      find.textContaining('truncated'),
      findsOneWidget,
    );
  });

  testWidgets('renders clear network error state for DNS failure',
      (tester) async {
    final dnsError = ApiResponse(
      durationMs: 42,
      error: 'Could not resolve host (DNS lookup failed).',
      errorType: NetworkErrorType.dnsFailure,
      finalUrl: 'https://unknown.invalid/api',
      executedAt: DateTime(2026, 12, 16),
    );

    await tester.pumpWidget(_buildViewer(dnsError));
    expect(find.text('DNS Lookup Failed'), findsOneWidget);
    expect(
      find.text('Could not resolve host (DNS lookup failed).'),
      findsOneWidget,
    );
    expect(find.text('https://unknown.invalid/api'), findsOneWidget);
  });
}
