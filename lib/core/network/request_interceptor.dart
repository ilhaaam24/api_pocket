import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../security/sensitive_data_masker.dart';

class RequestInterceptor extends Interceptor {
  const RequestInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final hasUserAgent = options.headers.keys.any(
      (key) => key.toLowerCase() == 'user-agent',
    );
    if (!hasUserAgent) {
      options.headers['User-Agent'] =
          'APIPocket/${AppConstants.appVersion}';
    }

    // Store only redacted metadata in extra for safe diagnostics; never log tokens.
    final stringHeaders = options.headers.map(
      (key, value) => MapEntry(key, value?.toString() ?? ''),
    );
    options.extra['redactedHeaders'] =
        SensitiveDataMasker.maskHeaders(stringHeaders);

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Never leak credentials if an error message includes header content.
    handler.next(err);
  }
}
