import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final secureStorageServiceProvider = Provider<SecureStorageService>(
  (ref) => SecureStorageService(const FlutterSecureStorage()),
);

class StoredCredential {
  const StoredCredential({
    this.bearerToken = '',
    this.username = '',
    this.password = '',
  });

  final String bearerToken;
  final String username;
  final String password;

  Map<String, dynamic> toJson() => {
        'bearerToken': bearerToken,
        'username': username,
        'password': password,
      };

  factory StoredCredential.fromJson(Map<String, dynamic> json) {
    return StoredCredential(
      bearerToken: json['bearerToken'] as String? ?? '',
      username: json['username'] as String? ?? '',
      password: json['password'] as String? ?? '',
    );
  }
}

class SecureStorageService {
  SecureStorageService(this._storage);

  final FlutterSecureStorage _storage;

  static const String _credentialPrefix = 'cred_';
  static const String _envSecretPrefix = 'env_secret_';

  Future<void> saveCredential(String ref, StoredCredential credential) async {
    await _safeWrite(
      '$_credentialPrefix$ref',
      jsonEncode(credential.toJson()),
    );
  }

  Future<StoredCredential?> readCredential(String ref) async {
    final raw = await _safeRead('$_credentialPrefix$ref');
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return StoredCredential.fromJson(decoded);
    } on FormatException {
      return null;
    }
  }

  Future<void> deleteCredential(String ref) async {
    await _safeDelete('$_credentialPrefix$ref');
  }

  Future<void> saveSecretVariable(String ref, String value) async {
    await _safeWrite('$_envSecretPrefix$ref', value);
  }

  Future<String?> readSecretVariable(String ref) async {
    return _safeRead('$_envSecretPrefix$ref');
  }

  Future<void> deleteSecretVariable(String ref) async {
    await _safeDelete('$_envSecretPrefix$ref');
  }

  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
    } on MissingPluginException {
      // Ignore in unit or widget test environments without platform channels.
    } on PlatformException {
      // Ignore platform keystore errors during cleanup.
    }
  }

  Future<String?> _safeRead(String key) async {
    try {
      return await _storage.read(key: key);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  Future<void> _safeWrite(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } on MissingPluginException {
      // Ignore in test environments without platform channels.
    } on PlatformException {
      // Ignore storage write errors in unsupported test environments.
    }
  }

  Future<void> _safeDelete(String key) async {
    try {
      await _storage.delete(key: key);
    } on MissingPluginException {
      // Ignore in test environments without platform channels.
    } on PlatformException {
      // Ignore storage delete errors.
    }
  }
}
