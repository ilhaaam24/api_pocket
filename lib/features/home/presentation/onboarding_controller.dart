import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../core/constants/storage_keys.dart';

final onboardingRepositoryProvider = Provider<OnboardingRepository>(
  (ref) => OnboardingRepository(const FlutterSecureStorage()),
);

class OnboardingRepository {
  OnboardingRepository(this._storage);

  final FlutterSecureStorage _storage;

  Future<bool> isCompleted() async {
    try {
      final value = await _storage.read(key: StorageKeys.onboardingCompleted);
      return value == 'true';
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<void> markCompleted() async {
    try {
      await _storage.write(
        key: StorageKeys.onboardingCompleted,
        value: 'true',
      );
    } on MissingPluginException {
      // Ignore in widget tests where platform storage is unavailable.
    } on PlatformException {
      // Ignore storage write failures during onboarding skip.
    }
  }
}
