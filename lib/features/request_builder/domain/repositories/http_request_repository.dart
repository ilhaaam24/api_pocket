import 'package:dio/dio.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../response_viewer/domain/entities/api_response.dart';
import '../entities/api_request.dart';

abstract interface class HttpRequestRepository {
  Future<ApiResponse> execute({
    required ApiRequest request,
    required Uri resolvedUri,
    required Map<String, String> resolvedHeaders,
    String? resolvedBody,
    CancelToken? cancelToken,
    bool allowLocalNetworkHttp = true,
    int maxResponseBytes = AppConstants.maxResponseBytes,
    String? warningMessage,
  });
}
