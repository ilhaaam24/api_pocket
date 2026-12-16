import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import 'network_exceptions.dart';
import 'request_interceptor.dart';

final dioClientProvider = Provider<DioClient>((ref) => DioClient());

class RawHttpResult {
  const RawHttpResult({
    required this.statusCode,
    required this.statusMessage,
    required this.headers,
    required this.body,
    required this.rawBytesLength,
    required this.durationMs,
    required this.isTruncated,
    required this.isBinary,
    required this.finalUrl,
    required this.redirectCount,
  });

  final int statusCode;
  final String statusMessage;
  final Map<String, List<String>> headers;
  final String body;
  final int rawBytesLength;
  final int durationMs;
  final bool isTruncated;
  final bool isBinary;
  final String finalUrl;
  final int redirectCount;
}

class DioClient {
  DioClient({
    Dio? dio,
    this.maxRedirects = 5,
  }) : _dio = dio ?? _createDefaultDio();

  final Dio _dio;
  final int maxRedirects;

  static Dio _createDefaultDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: AppConstants.defaultTimeout,
        receiveTimeout: AppConstants.defaultTimeout,
        sendTimeout: AppConstants.defaultTimeout,
        followRedirects: false,
        responseType: ResponseType.bytes,
        // Accept all HTTP status codes 100..599 as valid HTTP responses.
        validateStatus: (status) =>
            status != null && status >= 100 && status < 600,
      ),
    );
    dio.interceptors.add(const RequestInterceptor());
    return dio;
  }

  Future<RawHttpResult> send({
    required String method,
    required Uri uri,
    Map<String, String> headers = const {},
    String? body,
    Duration timeout = AppConstants.defaultTimeout,
    CancelToken? cancelToken,
    bool allowLocalNetworkHttp = true,
    int maxResponseBytes = AppConstants.maxResponseBytes,
  }) async {
    final stopwatch = Stopwatch()..start();

    var currentUri = uri;
    var currentMethod = method.toUpperCase();
    var currentHeaders = Map<String, String>.from(headers);
    String? currentBody = body;
    var redirects = 0;

    try {
      while (true) {
        if (!allowLocalNetworkHttp &&
            currentUri.scheme.toLowerCase() == 'http' &&
            NetworkPolicyHelper.isPrivateOrLocalHost(currentUri.host)) {
          throw const NetworkException(
            type: NetworkErrorType.localNetworkBlocked,
            message:
                'Local network HTTP connections are disabled in Settings.',
          );
        }

        final response = await _dio.request<List<int>>(
          currentUri.toString(),
          data: currentBody != null && currentBody.isNotEmpty
              ? currentBody
              : null,
          cancelToken: cancelToken,
          options: Options(
            method: currentMethod,
            headers: currentHeaders,
            sendTimeout: timeout,
            receiveTimeout: timeout,
            followRedirects: false,
            responseType: ResponseType.bytes,
            validateStatus: (status) =>
                status != null && status >= 100 && status < 600,
          ),
        );

        final statusCode = response.statusCode ?? 0;
        final location = response.headers.value('location');

        if (_isRedirectStatus(statusCode) &&
            location != null &&
            location.trim().isNotEmpty) {
          if (redirects >= maxRedirects) {
            throw NetworkException(
              type: NetworkErrorType.tooManyRedirects,
              message: 'Stopped after $maxRedirects redirects.',
            );
          }

          final nextUri = currentUri.resolve(location.trim());
          if (!_isSameOrigin(currentUri, nextUri)) {
            // Never forward sensitive auth or cookie headers across origins.
            currentHeaders.removeWhere((key, _) {
              final lower = key.toLowerCase();
              return lower == 'authorization' ||
                  lower == 'proxy-authorization' ||
                  lower == 'cookie';
            });
          }

          if (statusCode == 303 ||
              ((statusCode == 301 || statusCode == 302) &&
                  currentMethod != 'GET' &&
                  currentMethod != 'HEAD')) {
            currentMethod = 'GET';
            currentBody = null;
          }

          currentUri = nextUri;
          redirects++;
          continue;
        }

        stopwatch.stop();

        final rawBytes = response.data ?? const <int>[];
        final totalBytes = rawBytes.length;
        final isTruncated = totalBytes > maxResponseBytes;
        final safeBytes =
            isTruncated ? rawBytes.sublist(0, maxResponseBytes) : rawBytes;

        final responseHeaders = <String, List<String>>{};
        response.headers.forEach((name, values) {
          responseHeaders[name] = List<String>.from(values);
        });

        final contentType =
            response.headers.value('content-type')?.toLowerCase() ?? '';
        final isBinary = _detectBinary(contentType, safeBytes);
        final decodedBody = isBinary
            ? '[Binary response: $totalBytes bytes ($contentType)]'
            : utf8.decode(safeBytes, allowMalformed: true);

        return RawHttpResult(
          statusCode: statusCode,
          statusMessage: response.statusMessage ?? _defaultStatusReason(statusCode),
          headers: responseHeaders,
          body: decodedBody,
          rawBytesLength: totalBytes,
          durationMs: stopwatch.elapsedMilliseconds,
          isTruncated: isTruncated,
          isBinary: isBinary,
          finalUrl: currentUri.toString(),
          redirectCount: redirects,
        );
      }
    } on NetworkException {
      stopwatch.stop();
      rethrow;
    } on DioException catch (e) {
      stopwatch.stop();
      throw NetworkExceptionMapper.fromDioException(e);
    }
  }

  static bool _isRedirectStatus(int statusCode) {
    return statusCode == 301 ||
        statusCode == 302 ||
        statusCode == 303 ||
        statusCode == 307 ||
        statusCode == 308;
  }

  static bool _isSameOrigin(Uri a, Uri b) {
    return a.scheme.toLowerCase() == b.scheme.toLowerCase() &&
        a.host.toLowerCase() == b.host.toLowerCase() &&
        a.port == b.port;
  }

  static bool _detectBinary(String contentType, List<int> bytes) {
    if (contentType.startsWith('image/') ||
        contentType.startsWith('audio/') ||
        contentType.startsWith('video/') ||
        contentType.contains('application/pdf') ||
        contentType.contains('application/octet-stream') ||
        contentType.contains('application/zip')) {
      return true;
    }
    final checkLen = bytes.length < 512 ? bytes.length : 512;
    for (var i = 0; i < checkLen; i++) {
      if (bytes[i] == 0) {
        return true;
      }
    }
    return false;
  }

  static String _defaultStatusReason(int code) {
    switch (code) {
      case 200:
        return 'OK';
      case 201:
        return 'Created';
      case 204:
        return 'No Content';
      case 400:
        return 'Bad Request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not Found';
      case 500:
        return 'Internal Server Error';
      case 502:
        return 'Bad Gateway';
      case 503:
        return 'Service Unavailable';
      default:
        return '';
    }
  }
}
