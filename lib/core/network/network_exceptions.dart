import 'dart:io';

import 'package:dio/dio.dart';

import '../../features/request_builder/domain/entities/auth_config.dart';
import '../security/sensitive_data_masker.dart';

enum NetworkErrorType {
  validation,
  dnsFailure,
  connectionTimeout,
  receiveTimeout,
  sendTimeout,
  sslError,
  cancelled,
  localNetworkBlocked,
  connectionError,
  tooManyRedirects,
  unknown,
}

class NetworkException implements Exception {
  const NetworkException({
    required this.type,
    required this.message,
    this.technicalDetail,
  });

  final NetworkErrorType type;
  final String message;
  final String? technicalDetail;

  @override
  String toString() => 'NetworkException($type): $message';
}

abstract final class NetworkExceptionMapper {
  static NetworkException fromDioException(DioException error) {
    final detail = SensitiveDataMasker.redactLogText(
      error.message ?? error.error?.toString() ?? '',
    );

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkException(
          type: NetworkErrorType.connectionTimeout,
          message: 'Connection timed out while contacting the server.',
          technicalDetail: detail,
        );
      case DioExceptionType.sendTimeout:
        return NetworkException(
          type: NetworkErrorType.sendTimeout,
          message: 'Timed out while sending request data.',
          technicalDetail: detail,
        );
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return NetworkException(
          type: NetworkErrorType.receiveTimeout,
          message: 'Server took too long to send a response.',
          technicalDetail: detail,
        );
      case DioExceptionType.badCertificate:
        return NetworkException(
          type: NetworkErrorType.sslError,
          message: 'SSL/TLS certificate verification failed.',
          technicalDetail: detail,
        );
      case DioExceptionType.cancel:
        return const NetworkException(
          type: NetworkErrorType.cancelled,
          message: 'Request was cancelled.',
        );
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        final underlying = error.error;
        if (underlying is HandshakeException || underlying is TlsException) {
          return NetworkException(
            type: NetworkErrorType.sslError,
            message: 'SSL/TLS handshake failed.',
            technicalDetail: detail,
          );
        }
        if (underlying is SocketException) {
          final lower = underlying.message.toLowerCase();
          if (lower.contains('failed host lookup') ||
              lower.contains('no address associated') ||
              lower.contains('nodename nor servname')) {
            return NetworkException(
              type: NetworkErrorType.dnsFailure,
              message: 'Could not resolve host (DNS lookup failed).',
              technicalDetail: detail,
            );
          }
          return NetworkException(
            type: NetworkErrorType.connectionError,
            message: 'Could not connect to the server.',
            technicalDetail: detail,
          );
        }
        return NetworkException(
          type: NetworkErrorType.connectionError,
          message: 'Network error occurred while sending request.',
          technicalDetail: detail,
        );
      case DioExceptionType.badResponse:
        return NetworkException(
          type: NetworkErrorType.unknown,
          message: 'Unexpected HTTP response error.',
          technicalDetail: detail,
        );
    }
  }
}

abstract final class NetworkPolicyHelper {
  static bool isPrivateOrLocalHost(String host) {
    final lower = host.trim().toLowerCase();
    if (lower.isEmpty) {
      return false;
    }
    if (lower == 'localhost' ||
        lower == '::1' ||
        lower.endsWith('.local') ||
        lower.endsWith('.localhost')) {
      return true;
    }

    final ipv4Parts = lower.split('.');
    if (ipv4Parts.length == 4) {
      final octets = ipv4Parts.map(int.tryParse).toList();
      if (octets.every((o) => o != null && o >= 0 && o <= 255)) {
        final a = octets[0]!;
        final b = octets[1]!;
        if (a == 10 || a == 127) {
          return true;
        }
        if (a == 192 && b == 168) {
          return true;
        }
        if (a == 172 && b >= 16 && b <= 31) {
          return true;
        }
        if (a == 169 && b == 254) {
          return true;
        }
      }
    }
    return false;
  }

  static bool hasCleartextCredentialRisk({
    required Uri uri,
    required AuthConfig auth,
    required Map<String, String> headers,
  }) {
    if (uri.scheme.toLowerCase() != 'http') {
      return false;
    }
    if (auth.isConfigured) {
      return true;
    }
    return headers.keys.any(SensitiveDataMasker.isSensitiveHeader);
  }
}
