import '../../../../core/constants/app_constants.dart';
import 'auth_config.dart';
import 'http_method.dart';
import 'key_value_item.dart';

class ApiRequest {
  const ApiRequest({
    this.id,
    this.collectionId,
    this.name = '',
    this.method = HttpMethod.get,
    this.url = '',
    this.queryParams = const [],
    this.headers = const [],
    this.body = '',
    this.auth = const AuthConfig(),
    this.timeout = AppConstants.defaultTimeout,
    this.credentialRef,
  });

  final int? id;
  final int? collectionId;
  final String name;
  final HttpMethod method;
  final String url;
  final List<KeyValueItem> queryParams;
  final List<KeyValueItem> headers;
  final String body;
  final AuthConfig auth;
  final Duration timeout;
  final String? credentialRef;

  Map<String, String> get enabledHeadersMap {
    final map = <String, String>{};
    for (final item in headers) {
      final key = item.key.trim();
      if (item.enabled && key.isNotEmpty) {
        map[key] = item.value;
      }
    }
    return map;
  }

  Map<String, String> get enabledQueryParamsMap {
    final map = <String, String>{};
    for (final item in queryParams) {
      final key = item.key.trim();
      if (item.enabled && key.isNotEmpty) {
        map[key] = item.value;
      }
    }
    return map;
  }

  ApiRequest copyWith({
    int? id,
    int? collectionId,
    String? name,
    HttpMethod? method,
    String? url,
    List<KeyValueItem>? queryParams,
    List<KeyValueItem>? headers,
    String? body,
    AuthConfig? auth,
    Duration? timeout,
    String? credentialRef,
  }) {
    return ApiRequest(
      id: id ?? this.id,
      collectionId: collectionId ?? this.collectionId,
      name: name ?? this.name,
      method: method ?? this.method,
      url: url ?? this.url,
      queryParams: queryParams ?? this.queryParams,
      headers: headers ?? this.headers,
      body: body ?? this.body,
      auth: auth ?? this.auth,
      timeout: timeout ?? this.timeout,
      credentialRef: credentialRef ?? this.credentialRef,
    );
  }
}
