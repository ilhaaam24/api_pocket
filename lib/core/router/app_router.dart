import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/collections/presentation/collections_screen.dart';
import '../../features/environments/presentation/environments_screen.dart';
import '../../features/history/presentation/history_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/home/presentation/onboarding_screen.dart';
import '../../features/home/presentation/splash_screen.dart';
import '../../features/import_export/presentation/import_export_screen.dart';
import '../../features/premium/presentation/pro_upgrade_screen.dart';
import '../../features/request_builder/presentation/screens/request_builder_screen.dart';
import '../../features/response_viewer/presentation/response_viewer_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../shared/widgets/app_shell_scaffold.dart';
import 'app_routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.collections,
                builder: (context, state) => const CollectionsScreen(),
                routes: [
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) {
                      final id = state.pathParameters['id'] ?? '';
                      return CollectionDetailScreen(collectionId: id);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                builder: (context, state) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.requestBuilder,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const RequestBuilderScreen(),
      ),
      GoRoute(
        path: AppRoutes.responseViewer,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ResponseViewerScreen(),
      ),
      GoRoute(
        path: AppRoutes.environments,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const EnvironmentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.importExport,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ImportExportScreen(),
      ),
      GoRoute(
        path: AppRoutes.proUpgrade,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ProUpgradeScreen(),
      ),
    ],
  );
});
