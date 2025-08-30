import 'package:dio/dio.dart';
import 'package:shartflix/app/logger.dart';

/// Dio interceptor for automatic logging of API requests, responses, and errors
class LoggingInterceptor extends Interceptor {
  final AppLogger _logger = AppLogger.instance;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestId = _logger.generateRequestId();

    // Store request ID for later use
    options.extra['request_id'] = requestId;
    options.extra['start_time'] = DateTime.now().millisecondsSinceEpoch;

    // Log the request
    _logger.logApiRequest(
      method: options.method,
      endpoint: options.path,
      requestId: requestId,
      headers: options.headers,
      queryParams: options.queryParameters,
      body: options.data,
      context: {
        'base_url': options.baseUrl,
        'connect_timeout': options.connectTimeout?.inMilliseconds,
        'receive_timeout': options.receiveTimeout?.inMilliseconds,
        'send_timeout': options.sendTimeout?.inMilliseconds,
      },
    );

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final requestId =
        response.requestOptions.extra['request_id'] as String? ?? 'unknown';
    final startTime = response.requestOptions.extra['start_time'] as int? ?? 0;
    final endTime = DateTime.now().millisecondsSinceEpoch;
    final responseTime = endTime - startTime;

    // Log the response
    _logger.logApiResponse(
      method: response.requestOptions.method,
      endpoint: response.requestOptions.path,
      requestId: requestId,
      statusCode: response.statusCode ?? 0,
      headers: response.headers.map,
      body: response.data,
      responseTime: responseTime,
      context: {
        'base_url': response.requestOptions.baseUrl,
        'real_url': response.realUri.toString(),
        'content_type': response.headers.value('content-type'),
        'content_length': response.headers.value('content-length'),
      },
    );

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final requestId =
        err.requestOptions.extra['request_id'] as String? ?? 'unknown';

    // Log the error
    _logger.logApiError(
      method: err.requestOptions.method,
      endpoint: err.requestOptions.path,
      requestId: requestId,
      error: err,
      stackTrace: err.stackTrace,
      context: {
        'base_url': err.requestOptions.baseUrl,
        'error_type': err.type.name,
        'error_message': err.message,
        'status_code': err.response?.statusCode,
        'response_data': err.response?.data,
        'response_headers': err.response?.headers.map,
      },
    );

    handler.next(err);
  }
}
