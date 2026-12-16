import '../../domain/entities/api_request.dart';

class RequestBuilderState {
  const RequestBuilderState({
    this.request = const ApiRequest(),
    this.urlError,
    this.headerError,
    this.jsonError,
    this.isSending = false,
    this.savedCollectionName,
    this.availableCollections = const ['General'],
    this.urlSyncVersion = 0,
    this.bodySyncVersion = 0,
  });

  final ApiRequest request;
  final String? urlError;
  final String? headerError;
  final String? jsonError;
  final bool isSending;
  final String? savedCollectionName;
  final List<String> availableCollections;

  /// Incremented when URL is updated programmatically (e.g. from Params tab
  /// or quick sample) so the URL TextField can stay in sync without cursor jumps.
  final int urlSyncVersion;

  /// Incremented when Body is updated programmatically (e.g. Format JSON).
  final int bodySyncVersion;

  int get activeParamsCount => request.queryParams
      .where((item) => item.enabled && item.key.trim().isNotEmpty)
      .length;

  int get activeHeadersCount => request.headers
      .where((item) => item.enabled && item.key.trim().isNotEmpty)
      .length;

  bool get hasBody => request.body.trim().isNotEmpty;

  bool get hasAuth => request.auth.isConfigured;

  RequestBuilderState copyWith({
    ApiRequest? request,
    Object? urlError = _unset,
    Object? headerError = _unset,
    Object? jsonError = _unset,
    bool? isSending,
    Object? savedCollectionName = _unset,
    List<String>? availableCollections,
    int? urlSyncVersion,
    int? bodySyncVersion,
  }) {
    return RequestBuilderState(
      request: request ?? this.request,
      urlError: identical(urlError, _unset) ? this.urlError : urlError as String?,
      headerError: identical(headerError, _unset)
          ? this.headerError
          : headerError as String?,
      jsonError:
          identical(jsonError, _unset) ? this.jsonError : jsonError as String?,
      isSending: isSending ?? this.isSending,
      savedCollectionName: identical(savedCollectionName, _unset)
          ? this.savedCollectionName
          : savedCollectionName as String?,
      availableCollections: availableCollections ?? this.availableCollections,
      urlSyncVersion: urlSyncVersion ?? this.urlSyncVersion,
      bodySyncVersion: bodySyncVersion ?? this.bodySyncVersion,
    );
  }
}

const Object _unset = Object();
