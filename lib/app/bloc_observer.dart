import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:logger/logger.dart';
import 'logger.dart';

/// Global BlocObserver for error handling and logging
class AppBlocObserver extends BlocObserver {
  final FirebaseCrashlytics _crashlytics;

  AppBlocObserver(this._crashlytics);

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);

    final maskedError = _maskSensitiveData(error.toString());

    AppLogger.instance.logWithContext(
      Level.error,
      'BlocObserver: ${bloc.runtimeType} error',
      requestId: null,
      context: {
        'bloc_type': bloc.runtimeType.toString(),
        'error': maskedError,
      },
      error: error,
      stackTrace: stackTrace,
    );

    if (kReleaseMode) {
      _crashlytics.recordError(
        maskedError,
        stackTrace,
        fatal: false,
        information: [
          'BlocType: ${bloc.runtimeType}',
          'Timestamp: ${DateTime.now().toIso8601String()}',
        ],
      );
    }

    _crashlytics.setCustomKey('last_bloc_error', bloc.runtimeType.toString());
    _crashlytics.setCustomKey(
      'error_timestamp',
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);
  }

  String _maskSensitiveData(String data) {
    if (kDebugMode) {
      return data;
    }

    String maskedData = data;

    // Mask email addresses
    maskedData = maskedData.replaceAllMapped(
      RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b'),
      (match) => '***@***.***',
    );

    // Mask phone numbers
    maskedData = maskedData.replaceAllMapped(
      RegExp(r'\b\d{3}[-.]?\d{3}[-.]?\d{4}\b'),
      (match) => '***-***-****',
    );

    // Mask tokens/keys (assuming they're longer than 10 chars and alphanumeric)
    maskedData = maskedData.replaceAllMapped(
      RegExp(r'\b[A-Za-z0-9]{20,}\b'),
      (match) => '***TOKEN***',
    );

    // Mask user IDs (Firebase UIDs are typically 28 characters)
    maskedData = maskedData.replaceAllMapped(
      RegExp(r'\buid:\s*[A-Za-z0-9]{20,}\b'),
      (match) => 'uid: ***USER_ID***',
    );

    // Mask URLs with sensitive info
    maskedData = maskedData.replaceAllMapped(
      RegExp(r'https?://[^\s]+'),
      (match) => '***URL***',
    );

    return maskedData;
  }

  void logCustomEvent(String event, Map<String, dynamic>? parameters) {
    if (parameters != null) {
      _crashlytics.setCustomKey('last_event', event);
      for (final entry in parameters.entries) {
        _crashlytics.setCustomKey('event_${entry.key}', entry.value.toString());
      }
    }
  }
}
