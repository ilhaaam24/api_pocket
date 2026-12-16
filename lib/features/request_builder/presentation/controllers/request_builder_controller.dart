import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/validators.dart';
import '../../../collections/data/collections_repository.dart';
import '../../../environments/data/environments_repository.dart';
import '../../../history/data/history_repository.dart';
import '../../../response_viewer/domain/entities/api_response.dart';
import '../../../response_viewer/presentation/response_controller.dart';
import '../../../settings/data/settings_repository.dart';
import '../../domain/entities/api_request.dart';
import '../../domain/entities/auth_config.dart';
import '../../domain/entities/http_method.dart';
import '../../domain/entities/key_value_item.dart';
import '../../domain/usecases/send_request_usecase.dart';
import 'request_builder_state.dart';

final requestBuilderControllerProvider =
    NotifierProvider<RequestBuilderController, RequestBuilderState>(
  RequestBuilderController.new,
);

class RequestBuilderController extends Notifier<RequestBuilderState> {
  final Uuid _uuid = const Uuid();
  CancelToken? _activeCancelToken;

  @override
  RequestBuilderState build() {
    ref.onDispose(() {
      _activeCancelToken?.cancel('Controller disposed');
    });
    return const RequestBuilderState();
  }

  String _nextId() => _uuid.v4();

  void setMethod(HttpMethod method) {
    state = state.copyWith(
      request: state.request.copyWith(method: method),
    );
  }

  void setUrl(String url) {
    final syncedParams = UrlQueryHelper.syncParamsFromUrl(
      url: url,
      existingParams: state.request.queryParams,
      nextId: _nextId,
    );

    final nextError = state.urlError != null
        ? RequestValidators.validateUrl(url)
        : null;

    state = state.copyWith(
      request: state.request.copyWith(
        url: url,
        queryParams: syncedParams,
      ),
      urlError: nextError,
    );
  }

  void addParam() {
    final updated = [
      ...state.request.queryParams,
      KeyValueItem(id: _nextId()),
    ];
    state = state.copyWith(
      request: state.request.copyWith(queryParams: updated),
    );
  }

  void updateParam(
    String id, {
    String? key,
    String? value,
    bool? enabled,
  }) {
    final updatedParams = [
      for (final item in state.request.queryParams)
        if (item.id == id)
          item.copyWith(key: key, value: value, enabled: enabled)
        else
          item,
    ];

    final updatedUrl = UrlQueryHelper.applyParamsToUrl(
      url: state.request.url,
      params: updatedParams,
    );

    state = state.copyWith(
      request: state.request.copyWith(
        url: updatedUrl,
        queryParams: updatedParams,
      ),
      urlSyncVersion: state.urlSyncVersion + 1,
    );
  }

  void removeParam(String id) {
    final updatedParams =
        state.request.queryParams.where((item) => item.id != id).toList();
    final updatedUrl = UrlQueryHelper.applyParamsToUrl(
      url: state.request.url,
      params: updatedParams,
    );

    state = state.copyWith(
      request: state.request.copyWith(
        url: updatedUrl,
        queryParams: updatedParams,
      ),
      urlSyncVersion: state.urlSyncVersion + 1,
    );
  }

  void addHeader() {
    final updated = [
      ...state.request.headers,
      KeyValueItem(id: _nextId()),
    ];
    state = state.copyWith(
      request: state.request.copyWith(headers: updated),
      headerError: null,
    );
  }

  void updateHeader(
    String id, {
    String? key,
    String? value,
    bool? enabled,
  }) {
    final updatedHeaders = [
      for (final item in state.request.headers)
        if (item.id == id)
          item.copyWith(key: key, value: value, enabled: enabled)
        else
          item,
    ];

    state = state.copyWith(
      request: state.request.copyWith(headers: updatedHeaders),
      headerError: null,
    );
  }

  void removeHeader(String id) {
    final updatedHeaders =
        state.request.headers.where((item) => item.id != id).toList();
    state = state.copyWith(
      request: state.request.copyWith(headers: updatedHeaders),
      headerError: null,
    );
  }

  void applyHeaderPreset(String key, String value) {
    final lowerKey = key.toLowerCase();
    final existingIndex = state.request.headers.indexWhere(
      (item) => item.key.trim().toLowerCase() == lowerKey,
    );

    final updatedHeaders = [...state.request.headers];
    if (existingIndex != -1) {
      updatedHeaders[existingIndex] = updatedHeaders[existingIndex].copyWith(
        key: key,
        value: value,
        enabled: true,
      );
    } else {
      updatedHeaders.add(
        KeyValueItem(
          id: _nextId(),
          key: key,
          value: value,
          enabled: true,
        ),
      );
    }

    state = state.copyWith(
      request: state.request.copyWith(headers: updatedHeaders),
      headerError: null,
    );
  }

  void setBody(String body) {
    final jsonError = RequestValidators.validateJson(body);
    state = state.copyWith(
      request: state.request.copyWith(body: body),
      jsonError: jsonError,
    );
  }

  bool formatJsonBody() {
    final current = state.request.body;
    if (current.trim().isEmpty) {
      state = state.copyWith(jsonError: null);
      return true;
    }

    try {
      final formatted = RequestValidators.formatJson(current);
      state = state.copyWith(
        request: state.request.copyWith(body: formatted),
        jsonError: null,
        bodySyncVersion: state.bodySyncVersion + 1,
      );
      return true;
    } on FormatException catch (e) {
      state = state.copyWith(jsonError: 'Invalid JSON: ${e.message}');
      return false;
    }
  }

  void clearBody() {
    state = state.copyWith(
      request: state.request.copyWith(body: ''),
      jsonError: null,
      bodySyncVersion: state.bodySyncVersion + 1,
    );
  }

  void setAuthType(AuthType type) {
    state = state.copyWith(
      request: state.request.copyWith(
        auth: state.request.auth.copyWith(type: type),
      ),
    );
  }

  void setBearerToken(String token) {
    state = state.copyWith(
      request: state.request.copyWith(
        auth: state.request.auth.copyWith(bearerToken: token),
      ),
    );
  }

  void setBasicUsername(String username) {
    state = state.copyWith(
      request: state.request.copyWith(
        auth: state.request.auth.copyWith(username: username),
      ),
    );
  }

  void setBasicPassword(String password) {
    state = state.copyWith(
      request: state.request.copyWith(
        auth: state.request.auth.copyWith(password: password),
      ),
    );
  }

  void saveRequestMeta({
    required String name,
    required String collectionName,
  }) {
    final trimmedName = name.trim();
    final trimmedCollection = collectionName.trim();
    final updatedCollections = [...state.availableCollections];
    if (trimmedCollection.isNotEmpty &&
        !updatedCollections.contains(trimmedCollection)) {
      updatedCollections.add(trimmedCollection);
    }

    state = state.copyWith(
      request: state.request.copyWith(name: trimmedName),
      savedCollectionName: trimmedCollection,
      availableCollections: updatedCollections,
    );
  }

  String? validateForSend() {
    final urlError = RequestValidators.validateUrl(state.request.url);
    String? headerError;
    for (final header in state.request.headers) {
      if (header.enabled && !header.isEmpty) {
        final error = RequestValidators.validateHeaderKey(header.key);
        if (error != null) {
          headerError = error;
          break;
        }
      }
    }
    final jsonError = RequestValidators.validateJson(state.request.body);

    state = state.copyWith(
      urlError: urlError,
      headerError: headerError,
      jsonError: jsonError,
    );

    return urlError ?? headerError ?? jsonError;
  }

  Future<int?> persistRequest({
    required String name,
    required String collectionName,
  }) async {
    saveRequestMeta(name: name, collectionName: collectionName);
    try {
      final collectionsRepo = ref.read(collectionsRepositoryProvider);
      final existing = await collectionsRepo.getCollections();
      final trimmedCol = collectionName.trim();
      final match = existing
          .where((c) => c.name.toLowerCase() == trimmedCol.toLowerCase())
          .firstOrNull;
      final collectionId = match?.id ??
          await collectionsRepo.createCollection(name: trimmedCol);

      final savedId = await collectionsRepo.saveRequest(
        state.request.copyWith(name: name.trim(), collectionId: collectionId),
        collectionId: collectionId,
      );

      state = state.copyWith(
        request: state.request.copyWith(
          id: savedId,
          collectionId: collectionId,
          name: name.trim(),
        ),
        savedCollectionName: trimmedCol,
      );
      return savedId;
    } catch (_) {
      // Keep in-memory state updated even when database plugin is absent in widget tests.
      return null;
    }
  }

  Future<ApiResponse?> sendRequest({
    Map<String, String>? environmentVariables,
    bool? allowLocalNetworkHttp,
  }) async {
    final validationError = validateForSend();
    if (validationError != null) {
      return null;
    }

    _activeCancelToken?.cancel('Superseded by a new request');
    final cancelToken = CancelToken();
    _activeCancelToken = cancelToken;

    state = state.copyWith(isSending: true);

    try {
      final settings = ref.read(appSettingsProvider);
      final effectiveAllowLocal =
          allowLocalNetworkHttp ?? settings.allowLocalNetworkHttp;

      Map<String, String> activeVars = environmentVariables ?? const {};
      if (environmentVariables == null) {
        try {
          activeVars = await ref
              .read(environmentsRepositoryProvider)
              .getActiveVariablesMap();
        } catch (_) {
          activeVars = const {};
        }
      }

      final requestWithTimeout = state.request.copyWith(
        timeout: settings.requestTimeout,
      );

      final useCase = ref.read(sendRequestUseCaseProvider);
      final response = await useCase(
        request: requestWithTimeout,
        environmentVariables: activeVars,
        cancelToken: cancelToken,
        allowLocalNetworkHttp: effectiveAllowLocal,
      );

      ref.read(latestResponseProvider.notifier).setResponse(response);

      try {
        await ref.read(historyRepositoryProvider).recordExecution(
              request: requestWithTimeout,
              response: response,
            );
      } catch (_) {
        // Do not fail response display if history write is unavailable.
      }

      return response;
    } finally {
      if (identical(_activeCancelToken, cancelToken)) {
        _activeCancelToken = null;
      }
      state = state.copyWith(isSending: false);
    }
  }

  void cancelRequest() {
    _activeCancelToken?.cancel('Cancelled by user');
  }

  void loadRequest(ApiRequest request, {String? collectionName}) {
    state = state.copyWith(
      request: request,
      savedCollectionName: collectionName,
      urlError: null,
      headerError: null,
      jsonError: null,
      urlSyncVersion: state.urlSyncVersion + 1,
      bodySyncVersion: state.bodySyncVersion + 1,
    );
  }

  void loadQuickSample() {
    state = state.copyWith(
      request: ApiRequest(
        name: 'Get Sample Users',
        method: HttpMethod.get,
        url: 'https://jsonplaceholder.typicode.com/users',
        headers: [
          KeyValueItem(
            id: _nextId(),
            key: 'Accept',
            value: 'application/json',
            enabled: true,
          ),
        ],
      ),
      urlError: null,
      headerError: null,
      jsonError: null,
      urlSyncVersion: state.urlSyncVersion + 1,
      bodySyncVersion: state.bodySyncVersion + 1,
    );
  }

  void reset() {
    state = RequestBuilderState(
      availableCollections: state.availableCollections,
      urlSyncVersion: state.urlSyncVersion + 1,
      bodySyncVersion: state.bodySyncVersion + 1,
    );
  }
}
