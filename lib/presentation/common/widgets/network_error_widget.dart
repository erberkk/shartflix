import 'package:flutter/material.dart';

/// Widget for displaying network errors with retry functionality
class NetworkErrorWidget extends StatelessWidget {
  final String? title;
  final String? message;
  final VoidCallback? onRetry;
  final String? retryButtonText;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const NetworkErrorWidget({
    super.key,
    this.title,
    this.message,
    this.onRetry,
    this.retryButtonText,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding ?? const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Error Icon
          Icon(Icons.wifi_off_rounded, size: 64, color: Colors.grey[400]),

          const SizedBox(height: 16),

          // Title
          Text(
            title ?? 'Connection Error',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.grey[700],
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          // Message
          Text(
            message ?? 'Please check your internet connection and try again.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),

          if (onRetry != null) ...[
            const SizedBox(height: 24),

            // Retry Button
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(retryButtonText ?? 'Retry'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Widget for displaying specific network error types
class NetworkErrorType extends StatelessWidget {
  final NetworkErrorKind errorKind;
  final VoidCallback? onRetry;
  final String? customMessage;

  const NetworkErrorType({
    super.key,
    required this.errorKind,
    this.onRetry,
    this.customMessage,
  });

  @override
  Widget build(BuildContext context) {
    return NetworkErrorWidget(
      title: _getTitle(),
      message: customMessage ?? _getMessage(),
      onRetry: onRetry,
      retryButtonText: _getRetryText(),
    );
  }

  String _getTitle() {
    switch (errorKind) {
      case NetworkErrorKind.noInternet:
        return 'No Internet Connection';
      case NetworkErrorKind.timeout:
        return 'Request Timeout';
      case NetworkErrorKind.serverError:
        return 'Server Error';
      case NetworkErrorKind.notFound:
        return 'Not Found';
      case NetworkErrorKind.unauthorized:
        return 'Unauthorized';
      case NetworkErrorKind.forbidden:
        return 'Access Denied';
      case NetworkErrorKind.unknown:
        return 'Something Went Wrong';
    }
  }

  String _getMessage() {
    switch (errorKind) {
      case NetworkErrorKind.noInternet:
        return 'Please check your internet connection and try again.';
      case NetworkErrorKind.timeout:
        return 'The request took too long to complete. Please try again.';
      case NetworkErrorKind.serverError:
        return 'Our servers are experiencing issues. Please try again later.';
      case NetworkErrorKind.notFound:
        return 'The requested resource could not be found.';
      case NetworkErrorKind.unauthorized:
        return 'You need to sign in to access this content.';
      case NetworkErrorKind.forbidden:
        return 'You don\'t have permission to access this content.';
      case NetworkErrorKind.unknown:
        return 'An unexpected error occurred. Please try again.';
    }
  }

  String _getRetryText() {
    switch (errorKind) {
      case NetworkErrorKind.unauthorized:
        return 'Sign In';
      case NetworkErrorKind.notFound:
        return 'Go Back';
      default:
        return 'Retry';
    }
  }
}

/// Enum for different types of network errors
enum NetworkErrorKind {
  noInternet,
  timeout,
  serverError,
  notFound,
  unauthorized,
  forbidden,
  unknown,
}

/// Helper class to determine error type from exception
class NetworkErrorHelper {
  static NetworkErrorKind getErrorKind(dynamic error) {
    final errorString = error.toString().toLowerCase();

    if (errorString.contains('socketexception') ||
        errorString.contains('network is unreachable')) {
      return NetworkErrorKind.noInternet;
    }

    if (errorString.contains('timeout')) {
      return NetworkErrorKind.timeout;
    }

    if (errorString.contains('500') ||
        errorString.contains('502') ||
        errorString.contains('503') ||
        errorString.contains('504')) {
      return NetworkErrorKind.serverError;
    }

    if (errorString.contains('404')) {
      return NetworkErrorKind.notFound;
    }

    if (errorString.contains('401')) {
      return NetworkErrorKind.unauthorized;
    }

    if (errorString.contains('403')) {
      return NetworkErrorKind.forbidden;
    }

    return NetworkErrorKind.unknown;
  }

  static bool isNetworkError(dynamic error) {
    final errorString = error.toString().toLowerCase();
    return errorString.contains('socketexception') ||
        errorString.contains('network') ||
        errorString.contains('timeout') ||
        errorString.contains('connection') ||
        errorString.contains('http');
  }
}

/// Extension to show network error dialog
extension NetworkErrorDialog on BuildContext {
  void showNetworkErrorDialog({
    required dynamic error,
    VoidCallback? onRetry,
    String? customMessage,
  }) {
    final errorKind = NetworkErrorHelper.getErrorKind(error);

    showDialog(
      context: this,
      builder: (context) => AlertDialog(
        title: Text(NetworkErrorType(errorKind: errorKind)._getTitle()),
        content: Text(
          customMessage ?? NetworkErrorType(errorKind: errorKind)._getMessage(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          if (onRetry != null)
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                onRetry();
              },
              child: Text(
                NetworkErrorType(errorKind: errorKind)._getRetryText(),
              ),
            ),
        ],
      ),
    );
  }
}
