import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../core/constants/storage_keys.dart';
import '../../../core/database/app_database.dart';
import '../../../core/security/secure_storage.dart';

final appSettingsProvider =
    NotifierProvider<AppSettingsController, AppSettings>(
  AppSettingsController.new,
);

class AppSettings {
  const AppSettings({
    this.timeoutSeconds = 30,
    this.allowLocalNetworkHttp = true,
    this.themeMode = ThemeMode.light,
  });

  final int timeoutSeconds;
  final bool allowLocalNetworkHttp;
  final ThemeMode themeMode;

  Duration get requestTimeout => Duration(seconds: timeoutSeconds);

  AppSettings copyWith({
    int? timeoutSeconds,
    bool? allowLocalNetworkHttp,
    ThemeMode? themeMode,
  }) {
    return AppSettings(
      timeoutSeconds: timeoutSeconds ?? this.timeoutSeconds,
      allowLocalNetworkHttp:
          allowLocalNetworkHttp ?? this.allowLocalNetworkHttp,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}

class AppSettingsController extends Notifier<AppSettings> {
  static const _storage = FlutterSecureStorage();

  @override
  AppSettings build() {
    _loadPersisted();
    return const AppSettings();
  }

  Future<void> _loadPersisted() async {
    try {
      final timeoutRaw = await _storage.read(
        key: StorageKeys.defaultTimeoutSeconds,
      );
      final allowLocalRaw = await _storage.read(
        key: StorageKeys.allowLocalNetworkHttp,
      );
      final themeRaw = await _storage.read(
        key: StorageKeys.themeMode,
      );

      final parsedTimeout = int.tryParse(timeoutRaw ?? '');
      final parsedAllowLocal =
          allowLocalRaw == null ? null : allowLocalRaw == 'true';
      final parsedTheme = switch (themeRaw) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        'system' => ThemeMode.system,
        _ => null,
      };

      if (parsedTimeout != null ||
          parsedAllowLocal != null ||
          parsedTheme != null) {
        state = state.copyWith(
          timeoutSeconds: parsedTimeout,
          allowLocalNetworkHttp: parsedAllowLocal,
          themeMode: parsedTheme,
        );
      }
    } on MissingPluginException {
      // Ignore in test environments without platform channels.
    } on PlatformException {
      // Keep default settings if platform storage is unavailable.
    }
  }

  Future<void> setTimeoutSeconds(int seconds) async {
    state = state.copyWith(timeoutSeconds: seconds);
    await _safeWrite(StorageKeys.defaultTimeoutSeconds, '$seconds');
  }

  Future<void> setAllowLocalNetworkHttp(bool allow) async {
    state = state.copyWith(allowLocalNetworkHttp: allow);
    await _safeWrite(StorageKeys.allowLocalNetworkHttp, '$allow');
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _safeWrite(StorageKeys.themeMode, mode.name);
  }

  Future<void> toggleLightDark(Brightness currentBrightness) async {
    final next = currentBrightness == Brightness.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await setThemeMode(next);
  }

  Future<void> clearAllLocalData() async {
    final db = ref.read(appDatabaseProvider);
    await db.transaction(() async {
      await db.delete(db.requestHistory).go();
      await db.delete(db.requestHeaders).go();
      await db.delete(db.requestParams).go();
      await db.delete(db.apiRequests).go();
      await db.delete(db.collections).go();
      await db.delete(db.environmentVariables).go();
      await db.delete(db.environments).go();
    });

    await ref.read(secureStorageServiceProvider).clearAll();
    state = const AppSettings();
  }

  Future<void> _safeWrite(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } on MissingPluginException {
      // Ignore in widget tests.
    } on PlatformException {
      // Ignore write failures.
    }
  }
}
