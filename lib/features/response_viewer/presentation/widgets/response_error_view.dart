import 'package:flutter/material.dart';

import '../../../../core/network/network_exceptions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class ResponseErrorView extends StatelessWidget {
  const ResponseErrorView({
    super.key,
    required this.message,
    this.errorType,
    this.url,
  });

  final String message;
  final NetworkErrorType? errorType;
  final String? url;

  _ErrorPresentation _describe(AppPalette colors) {
    switch (errorType) {
      case NetworkErrorType.dnsFailure:
        return _ErrorPresentation(
          icon: Icons.dns_outlined,
          title: 'DNS Lookup Failed',
          hint: 'Verify the domain name and check your internet connection.',
          color: colors.error,
        );
      case NetworkErrorType.connectionTimeout:
      case NetworkErrorType.receiveTimeout:
      case NetworkErrorType.sendTimeout:
        return _ErrorPresentation(
          icon: Icons.timer_off_outlined,
          title: 'Request Timed Out',
          hint:
              'The server did not respond in time. Try again or increase the timeout in Settings.',
          color: colors.warning,
        );
      case NetworkErrorType.sslError:
        return _ErrorPresentation(
          icon: Icons.gpp_bad_outlined,
          title: 'SSL / TLS Certificate Error',
          hint:
              'The server certificate could not be verified. Certificate verification stays enabled for security.',
          color: colors.error,
        );
      case NetworkErrorType.cancelled:
        return _ErrorPresentation(
          icon: Icons.cancel_outlined,
          title: 'Request Cancelled',
          hint: 'You cancelled this request before the server replied.',
          color: colors.textMuted,
        );
      case NetworkErrorType.localNetworkBlocked:
        return _ErrorPresentation(
          icon: Icons.wifi_lock_outlined,
          title: 'Local HTTP Blocked',
          hint:
              'Enable local network HTTP connections in Settings to test local development servers.',
          color: colors.warning,
        );
      case NetworkErrorType.tooManyRedirects:
        return _ErrorPresentation(
          icon: Icons.alt_route_rounded,
          title: 'Too Many Redirects',
          hint: 'The endpoint redirected too many times without finishing.',
          color: colors.warning,
        );
      case NetworkErrorType.validation:
      case NetworkErrorType.connectionError:
      case NetworkErrorType.unknown:
      case null:
        return _ErrorPresentation(
          icon: Icons.cloud_off_rounded,
          title: 'Network Error',
          hint: 'Unable to reach the target endpoint. Check connectivity and URL.',
          color: colors.error,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final textTheme = Theme.of(context).textTheme;
    final info = _describe(colors);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: info.color.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(info.icon, color: info.color, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        info.title,
                        style: textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  message,
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  info.hint,
                  style: textTheme.bodySmall,
                ),
                if (url != null && url!.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colors.surfaceElevated,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SelectableText(
                      url!,
                      style: AppTypography.monoSmall.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorPresentation {
  const _ErrorPresentation({
    required this.icon,
    required this.title,
    required this.hint,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String hint;
  final Color color;
}
