import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/network_exceptions.dart';
import '../../../../core/security/secure_storage.dart';
import '../../../../core/utils/validators.dart';
import '../../../response_viewer/domain/entities/api_response.dart';
import '../../data/repositories/dio_http_request_repository.dart';
import '../entities/api_request.dart';
import '../entities/auth_config.dart';
import '../repositories/http_request_repository.dart';

final sendRequestUseCaseProvider = Provider<SendRequestUseCase>(
  (ref) => SendRequestUseCase(
    repository: ref.watch(httpRequestRepositoryProvider),
    secureStorage: ref.watch(secureStorageServiceProvider),
  ),
);

class SendRequestUseCase {
  SendRequestUseCase({
    required this.repository,
    required this.secureStorage,
  });

  final HttpRequestRepository repository;
  final SecureStorageService secureStorage;

  static final RegExp _variablePattern = RegExp(r'\{\{([a-zA-Z0-9_.-]+)\}\}');

  Future<ApiResponse> call({
    required ApiRequest request,
    Map<String, String> environmentVariables = const {},
    CancelToken? cancelToken,
    bool allowLocalNetworkHttp = true,
    int maxResponseBytes = AppConstants.maxResponseBytes,
  }) async {
    final resolvedUrl = _interpolate(request.url.trim(), environmentVariables);
    final urlError = RequestValidators.validateUrl(resolvedUrl);
    if (urlError != null) {
      return ApiResponse(
        error: urlError,
        errorType: NetworkErrorType.validation,
        executedAt: DateTime.now(),
      );
    }

    final resolvedUri = Uri.tryParse(resolvedUrl);
    if (resolvedUri == null) {
      return ApiResponse(
        error: 'Enter a valid URL.',
        errorType: NetworkErrorType.validation,
        executedAt: DateTime.now(),
      );
    }

    final resolvedHeaders = <String, String>{};
    for (final entry in request.enabledHeadersMap.entries) {
      final headerError = RequestValidators.validateHeaderKey(entry.key);
      if (headerError != null) {
        return ApiResponse(
          error: headerError,
          errorType: NetworkErrorType.validation,
          executedAt: DateTime.now(),
        );
      }
      resolvedHeaders[entry.key] = _interpolate(
        entry.value,
        environmentVariables,
      );
    }

    final resolvedBody = _interpolate(request.body, environmentVariables);
    final jsonError = RequestValidators.validateJson(resolvedBody);
    if (jsonError != null) {
      return ApiResponse(
        error: jsonError,
        errorType: NetworkErrorType.validation,
        executedAt: DateTime.now(),
      );
    }

    final effectiveAuth = await _resolveAuth(
      request: request,
      variables: environmentVariables,
    );

    _applyAuthHeader(resolvedHeaders, effectiveAuth);

    final warningMessage = NetworkPolicyHelper.hasCleartextCredentialRisk(
      uri: resolvedUri,
      auth: effectiveAuth,
      headers: resolvedHeaders,
    )
        ? 'Warning: credentials were sent over unencrypted HTTP without TLS.'
        : null;

    return repository.execute(
      request: request,
      resolvedUri: resolvedUri,
      resolvedHeaders: resolvedHeaders,
      resolvedBody: resolvedBody,
      cancelToken: cancelToken,
      allowLocalNetworkHttp: allowLocalNetworkHttp,
      maxResponseBytes: maxResponseBytes,
      warningMessage: warningMessage,
    );
  }

  Future<AuthConfig> _resolveAuth({
    required ApiRequest request,
    required Map<String, String> variables,
  }) async {
    var auth = request.auth;

    if (!auth.isConfigured &&
        request.credentialRef != null &&
        request.credentialRef!.isNotEmpty) {
      final stored = await secureStorage.readCredential(request.credentialRef!);
      if (stored != null) {
        auth = auth.copyWith(
          bearerToken: stored.bearerToken,
          username: stored.username,
          password: stored.password,
        );
      }
    }

    return auth.copyWith(
      bearerToken: _interpolate(auth.bearerToken, variables),
      username: _interpolate(auth.username, variables),
      password: _interpolate(auth.password, variables),
    );
  }

  void _applyAuthHeader(Map<String, String> headers, AuthConfig auth) {
    final hasExplicitAuth = headers.keys.any(
      (key) => key.toLowerCase() == 'authorization',
    );
    if (hasExplicitAuth) {
      return;
    }

    switch (auth.type) {
      case AuthType.none:
        break;
      case AuthType.bearer:
        final token = auth.bearerToken.trim();
        if (token.isNotEmpty) {
          headers['Authorization'] = 'Bearer $token';
        }
      case AuthType.basic:
        if (auth.username.isNotEmpty || auth.password.isNotEmpty) {
          final encoded = base64Encode(
            utf8.encode('${auth.username}:${auth.password}'),
          );
          headers['Authorization'] = 'Basic $encoded';
        }
    }
  }

  String _interpolate(String input, Map<String, String> variables) {
    if (variables.isEmpty || !input.contains('{{')) {
      return input;
    }
    return input.replaceAllMapped(_variablePattern, (match) {
      final key = match.group(1)!;
      return variables[key] ?? match.group(0)!;
    });
  }
}
