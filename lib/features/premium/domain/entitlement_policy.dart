import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';

final entitlementPolicyProvider = Provider<EntitlementPolicy>(
  (ref) => const EntitlementPolicy(isPro: false),
);

class EntitlementPolicy {
  const EntitlementPolicy({required this.isPro});

  final bool isPro;

  int? get maxCollections => isPro ? null : AppConstants.maxFreeCollections;

  int? get maxEnvironments => isPro ? null : AppConstants.maxFreeEnvironments;

  int? get maxHistoryRecords =>
      isPro ? null : AppConstants.maxFreeHistoryRecords;

  bool canCreateCollection(int currentCount) {
    final limit = maxCollections;
    return limit == null || currentCount < limit;
  }

  bool canCreateEnvironment(int currentCount) {
    final limit = maxEnvironments;
    return limit == null || currentCount < limit;
  }
}
