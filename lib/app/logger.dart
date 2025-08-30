import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';
import 'package:uuid/uuid.dart';

class GelfMessage {
  final String shortMessage;
  final String? fullMessage;
  final int level;
  final double timestamp;
  final Map<String, dynamic> additionalFields;

  GelfMessage({
    required this.shortMessage,
    this.fullMessage,
    required this.level,
    required this.timestamp,
    this.additionalFields = const {},
  });

  Map<String, dynamic> toJson() {
    return {
      'version': '1.1',
      'short_message': shortMessage,
      if (fullMessage != null) 'full_message': fullMessage,
      'level': level,
      'timestamp': timestamp,
      ...additionalFields,
    };
  }
}

class GelfClient {
  final String host;
  final int port;
  final String appName;
  late final InternetAddress _address;
  late final RawDatagramSocket _socket;

  GelfClient({required this.host, required this.port, required this.appName}) {
    _initialize();
  }

  void _initialize() {
    try {
      _address = InternetAddress(host);
      RawDatagramSocket.bind(InternetAddress.anyIPv4, 0).then((socket) {
        _socket = socket;
      });
    } catch (e) {
      // Handle initialization errors
    }
  }

  void send(GelfMessage message) {
    try {
      final jsonString = jsonEncode(message.toJson());
      final bytes = utf8.encode(jsonString);

      if (bytes.length > 8192) {
        final truncated = jsonString.substring(0, 8000);
        final truncatedBytes = utf8.encode(truncated);
        _socket.send(truncatedBytes, _address, port);
      } else {
        _socket.send(bytes, _address, port);
      }
    } catch (e) {
      // Handle send errors
    }
  }

  void dispose() {
    _socket.close();
  }
}

class AppLogger {
  static AppLogger? _instance;
  static const String _logFileName = 'app.log';
  static const int _maxLogFileSize = 10 * 1024 * 1024;

  late final Logger _logger;
  late final String _environment;
  late final bool _isDevelopment;
  late final bool _isProduction;
  late final GelfClient? _gelfClient;
  late final File _logFile;

  AppLogger._() {
    _environment = dotenv.env['ENVIRONMENT'] ?? 'development';
    _isDevelopment = _environment == 'development';
    _isProduction = _environment == 'production';

    _initializeLogger();
    _initializeGelfClient();
    _initializeLogFile();
  }

  static AppLogger get instance {
    _instance ??= AppLogger._();
    return _instance!;
  }
  
  static void initialize() {
    _instance = AppLogger._();
  }

  void _initializeLogger() {
    _logger = Logger(
      filter: _AppLogFilter(),
      printer: _AppLogPrinter(),
      output: _AppLogOutput(),
    );
  }

  void _initializeGelfClient() {
    if (_isProduction) {
      try {
        final host = dotenv.env['GRAYLOG_HOST'] ?? 'localhost';
        final port =
            int.tryParse(dotenv.env['GRAYLOG_PORT'] ?? '12201') ?? 12201;
        final appName = dotenv.env['GRAYLOG_APP_NAME'] ?? 'shartflix';

        _gelfClient = GelfClient(host: host, port: port, appName: appName);
      } catch (e) {
        _gelfClient = null;
      }
    } else {
      _gelfClient = null;
    }
  }

  void _initializeLogFile() {
    if (_isDevelopment) {
      try {
        final directory = Directory.systemTemp;
        _logFile = File('${directory.path}/$_logFileName');

        if (!_logFile.existsSync()) {
          _logFile.createSync();
        }

        _rotateLogFileIfNeeded();
      } catch (e) {
        _logFile = File('');
      }
    } else {
      _logFile = File('');
    }
  }

  void _rotateLogFileIfNeeded() {
    try {
      if (_logFile.existsSync() && _logFile.lengthSync() > _maxLogFileSize) {
        final backupFile = File('${_logFile.path}.backup');
        if (backupFile.existsSync()) {
          backupFile.deleteSync();
        }
        _logFile.renameSync(backupFile.path);
        _logFile.createSync();
      }
    } catch (e) {
      // Ignore rotation errors
    }
  }

  Logger get logger => _logger;

  /// Log with request context
  void logWithContext(
    Level level,
    String message, {
    String? requestId,
    Map<String, dynamic>? context,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final logData = _buildLogData(
      level: level,
      message: message,
      requestId: requestId,
      context: context,
      error: error,
      stackTrace: stackTrace,
    );

    _writeLog(logData);
  }

  /// Log API request
  void logApiRequest({
    required String method,
    required String endpoint,
    required String requestId,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParams,
    dynamic body,
    Map<String, dynamic>? context,
  }) {
    final logData = _buildLogData(
      level: Level.info,
      message: 'API Request',
      requestId: requestId,
      context: {
        'type': 'api_request',
        'method': method,
        'endpoint': endpoint,
        'headers': _sanitizeHeaders(headers),
        'query_params': queryParams,
        'body': _sanitizeBody(body),
        ...?context,
      },
    );

    _writeLog(logData);
  }

  /// Log API response
  void logApiResponse({
    required String method,
    required String endpoint,
    required String requestId,
    required int statusCode,
    Map<String, dynamic>? headers,
    dynamic body,
    int? responseTime,
    Map<String, dynamic>? context,
  }) {
    final logData = _buildLogData(
      level: statusCode >= 200 && statusCode < 300 ? Level.info : Level.warning,
      message: 'API Response',
      requestId: requestId,
      context: {
        'type': 'api_response',
        'method': method,
        'endpoint': endpoint,
        'status_code': statusCode,
        'headers': _sanitizeHeaders(headers),
        'body': _sanitizeBody(body),
        'response_time_ms': responseTime,
        ...?context,
      },
    );

    _writeLog(logData);
  }

  /// Log API error
  void logApiError({
    required String method,
    required String endpoint,
    required String requestId,
    required Object error,
    StackTrace? stackTrace,
    Map<String, dynamic>? context,
  }) {
    final logData = _buildLogData(
      level: Level.error,
      message: 'API Error',
      requestId: requestId,
      context: {
        'type': 'api_error',
        'method': method,
        'endpoint': endpoint,
        'error': error.toString(),
        ...?context,
      },
      error: error,
      stackTrace: stackTrace,
    );

    _writeLog(logData);
  }

  /// Generate a new request ID
  String generateRequestId() {
    return const Uuid().v4();
  }

  Map<String, dynamic> _buildLogData({
    required Level level,
    required String message,
    String? requestId,
    Map<String, dynamic>? context,
    Object? error,
    StackTrace? stackTrace,
  }) {
    return {
      'timestamp': DateTime.now().toIso8601String(),
      'level': level.name.toUpperCase(),
      'message': message,
      'request_id': requestId ?? 'no_request',
      'environment': _environment,
      'app_version': '1.0.0',
      'platform': Platform.operatingSystem,
      'context': context ?? {},
      if (error != null) 'error': error.toString(),
      if (stackTrace != null) 'stack_trace': stackTrace.toString(),
    };
  }

  Map<String, dynamic>? _sanitizeHeaders(Map<String, dynamic>? headers) {
    if (headers == null) return null;

    final sanitized = <String, dynamic>{};
    for (final entry in headers.entries) {
      final key = entry.key.toLowerCase();
      if (key.contains('authorization') ||
          key.contains('token') ||
          key.contains('key')) {
        sanitized[entry.key] = '***masked***';
      } else {
        sanitized[entry.key] = entry.value;
      }
    }
    return sanitized;
  }

  dynamic _sanitizeBody(dynamic body) {
    if (body == null) return null;

    try {
      if (body is String) {
        return _maskSensitiveData(body);
      } else if (body is Map) {
        return _maskSensitiveDataInMap(body);
      } else {
        return body.toString();
      }
    } catch (e) {
      return '***error_serializing_body***';
    }
  }

  String _maskSensitiveData(String text) {
    String maskedText = text;
    
    // Mask emails
    maskedText = maskedText.replaceAllMapped(
      RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b'),
      (match) {
      final email = match.group(0)!;
      final parts = email.split('@');
      if (parts.length != 2) return '***@***.***';
      
      final username = parts[0];
      final domain = parts[1];
      
      if (username.length <= 2) {
        return '*${username.substring(username.length - 1)}@$domain';
      } else {
        return '${username.substring(0, 2)}***@$domain';
      }
      },
    );

    // Mask tokens
    maskedText = maskedText.replaceAllMapped(RegExp(r'\b[A-Za-z0-9]{20,}\b'), (
      match,
    ) {
      final token = match.group(0)!;
      if (token.length <= 10) return '***masked***';
      return '${token.substring(0, 4)}...${token.substring(token.length - 4)}';
    });
    
    // Mask passwords
    maskedText = maskedText.replaceAllMapped(
      RegExp(
        r'(password|pwd|pass)["\s]*[:=]["\s]*([^"\s,}]+)',
        caseSensitive: false,
      ),
      (match) => '${match.group(1)}": "***masked***"',
    );
    
    return maskedText;
  }

  Map<String, dynamic> _maskSensitiveDataInMap(Map map) {
    final masked = <String, dynamic>{};

    for (final entry in map.entries) {
      final key = entry.key.toLowerCase();
      if (key.contains('password') ||
          key.contains('token') ||
          key.contains('key') ||
          key.contains('secret')) {
        masked[entry.key] = '***masked***';
      } else if (entry.value is Map) {
        masked[entry.key] = _maskSensitiveDataInMap(entry.value as Map);
      } else if (entry.value is String) {
        masked[entry.key] = _maskSensitiveData(entry.value as String);
      } else {
        masked[entry.key] = entry.value;
      }
    }

    return masked;
  }

  /// Convert context map to GELF-compatible fields
  Map<String, dynamic> _convertContextToGelfFields(Map context) {
    final gelfFields = <String, dynamic>{};

    for (final entry in context.entries) {
      final key = entry.key.toString();
      final value = entry.value;

      if (value is Map) {
        final nestedFields = _convertContextToGelfFields(value);
        for (final nestedEntry in nestedFields.entries) {
          gelfFields['${key}_${nestedEntry.key}'] = nestedEntry.value;
        }
      } else {
        gelfFields[key] = value;
      }
    }

    return gelfFields;
  }

  void _writeLog(Map<String, dynamic> logData) {
    final logEntry = jsonEncode(logData);

    // Write to file in development
    if (_isDevelopment && _logFile.existsSync()) {
      try {
        _logFile.writeAsStringSync('$logEntry\n', mode: FileMode.append);
      } catch (e) {
        print(logEntry);
      }
    }

    // Send to Graylog in production
    if (_isProduction && _gelfClient != null) {
      try {
        final gelfMessage = GelfMessage(
          shortMessage: logData['message'] as String,
          fullMessage: logEntry,
          level: _convertLevelToGelf(logData['level'] as String),
          timestamp:
              DateTime.parse(
                logData['timestamp'] as String,
              ).millisecondsSinceEpoch /
              1000,
          additionalFields: {
            'request_id': logData['request_id'] as String,
            'environment': logData['environment'] as String,
            'app_version': logData['app_version'] as String,
            'platform': logData['platform'] as String,
            'timestamp_iso': logData['timestamp'] as String,
            'level_name': logData['level'] as String,
            ..._convertContextToGelfFields(logData['context'] as Map),
            if (logData['error'] != null) 'error': logData['error'] as String,
            if (logData['stack_trace'] != null)
              'stack_trace': logData['stack_trace'] as String,
          },
        );

        _gelfClient.send(gelfMessage);
      } catch (e) {
        print(logEntry);
      }
    }

    if (kDebugMode) {
      print(logEntry);
    }
  }

  int _convertLevelToGelf(String level) {
    switch (level.toUpperCase()) {
      case 'VERBOSE':
        return 7;
      case 'DEBUG':
        return 7;
      case 'INFO':
        return 6;
      case 'WARNING':
        return 4;
      case 'ERROR':
        return 3;
      case 'FATAL':
        return 2;
      default:
        return 6;
    }
  }
}

/// Custom log filter to control what gets logged based on environment
class _AppLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    if (kReleaseMode) {
      return event.level.index >= Level.warning.index;
    }

    if (kDebugMode) {
      return true;
    }

    return event.level.index >= Level.info.index;
  }
}

/// Custom log printer with structured format
class _AppLogPrinter extends LogPrinter {
  @override
  List<String> log(LogEvent event) {
    final timestamp = event.time.toIso8601String();
    final level = event.level.name.toUpperCase();
    final message = event.message.toString();

    return ['[$timestamp] $level: $message'];
  }
}

/// Custom log output
class _AppLogOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    if (kDebugMode) {
      for (final line in event.lines) {
        print(line);
      }
    }
  }
}

/// Extension methods for easier logging
extension LoggerExtension on Logger {
  /// Log with request context
  void logWithContext(
    Level level,
    String message, {
    String? requestId,
    Map<String, dynamic>? context,
    Object? error,
    StackTrace? stackTrace,
  }) {
    AppLogger.instance.logWithContext(
      level,
      message,
      requestId: requestId,
      context: context,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Log API request
  void logApiRequest({
    required String method,
    required String endpoint,
    required String requestId,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParams,
    dynamic body,
    Map<String, dynamic>? context,
  }) {
    AppLogger.instance.logApiRequest(
      method: method,
      endpoint: endpoint,
      requestId: requestId,
      headers: headers,
      queryParams: queryParams,
      body: body,
      context: context,
    );
  }

  /// Log API response
  void logApiResponse({
    required String method,
    required String endpoint,
    required String requestId,
    required int statusCode,
    Map<String, dynamic>? headers,
    dynamic body,
    int? responseTime,
    Map<String, dynamic>? context,
  }) {
    AppLogger.instance.logApiResponse(
      method: method,
      endpoint: endpoint,
      requestId: requestId,
      statusCode: statusCode,
      headers: headers,
      body: body,
      responseTime: responseTime,
      context: context,
    );
  }

  /// Log API error
  void logApiError({
    required String method,
    required String endpoint,
    required String requestId,
    required Object error,
    StackTrace? stackTrace,
    Map<String, dynamic>? context,
  }) {
    AppLogger.instance.logApiError(
      method: method,
      endpoint: endpoint,
      requestId: requestId,
      error: error,
      stackTrace: stackTrace,
      context: context,
    );
  }
}
