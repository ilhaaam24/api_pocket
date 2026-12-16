import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/network_exceptions.dart';
import '../../../response_viewer/domain/entities/api_response.dart';
import '../../domain/entities/api_request.dart';
import '../../domain/repositories/http_request_repository.dart';

final httpRequestRepositoryProvider = Provider<HttpRequestRepository>(
  (ref) => DioHttpRequestRepository(ref.watch(dioClientProvider)),
);

class DioHttpRequestRepository implements HttpRequestRepository {
  DioHttpRequestRepository(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<ApiResponse> execute({
    required ApiRequest request,
    required Uri resolvedUri,
    required Map<String, String> resolvedHeaders,
    String? resolvedBody,
    CancelToken? cancelToken,
    bool allowLocalNetworkHttp = true,
    int maxResponseBytes = AppConstants.maxResponseBytes,
    String? warningMessage,
  }) async {
    final stopwatch = Stopwatch()..start();

    try {
      final result = await _dioClient.send(
        method: request.method.label,
        uri: resolvedUri,
        headers: resolvedHeaders,
        body: resolvedBody,
        timeout: request.timeout,
        cancelToken: cancelToken,
        allowLocalNetworkHttp: allowLocalNetworkHttp,
        maxResponseBytes: maxResponseBytes,
      );

      return ApiResponse(
        statusCode: result.statusCode,
        statusMessage: result.statusMessage,
        headers: result.headers,
        body: result.body,
        responseSize: result.rawBytesLength,
        durationMs: result.durationMs,
        isTruncated: result.isTruncated,
        isBinary: result.isBinary,
        warningMessage: warningMessage,
        finalUrl: result.finalUrl,
        redirectCount: result.redirectCount,
        executedAt: DateTime.now(),
      );
    } on NetworkException catch (e) {
      stopwatch.stop();
      return ApiResponse(
        durationMs: stopwatch.elapsedMilliseconds,
        error: e.message,
        errorType: e.type,
        warningMessage: warningMessage,
        finalUrl: resolvedUri.toString(),
        executedAt: DateTime.now(),
      );
    }
  }
}
