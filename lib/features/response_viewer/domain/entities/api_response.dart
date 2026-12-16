import '../../../../core/network/network_exceptions.dart';

class ApiResponse {
  const ApiResponse({
    this.statusCode,
    this.statusMessage = '',
    this.headers = const {},
    this.body = '',
    this.responseSize = 0,
    this.durationMs = 0,
    this.isTruncated = false,
    this.isBinary = false,
    this.error,
    this.errorType,
    this.warningMessage,
    this.finalUrl,
    this.redirectCount = 0,
    required this.executedAt,
  });

  final int? statusCode;
  final String statusMessage;
  final Map<String, List<String>> headers;
  final String body;
  final int responseSize;
  final int durationMs;
  final bool isTruncated;
  final bool isBinary;
  final String? error;
  final NetworkErrorType? errorType;
  final String? warningMessage;
  final String? finalUrl;
  final int redirectCount;
  final DateTime executedAt;

  bool get hasError => error != null && error!.isNotEmpty;

  bool get isSuccessStatus =>
      statusCode != null && statusCode! >= 200 && statusCode! < 300;
}
