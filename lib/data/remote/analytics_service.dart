import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:logger/logger.dart';
import '../../app/logger.dart';

/// Service for handling analytics events
class AnalyticsService {
  final FirebaseAnalytics _analytics;

  AnalyticsService(this._analytics);

  /// Log login success event
  Future<void> logLoginSuccess({
    required String method, // 'email', 'google', etc.
    String? userId,
  }) async {
    try {
      await _analytics.logLogin(loginMethod: method);

      // Custom event for more detailed tracking
      await _analytics.logEvent(
        name: 'login_success',
        parameters: {
          'login_method': method,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          if (userId != null) 'user_id': userId,
        },
      );
    } catch (e, stackTrace) {
      // Log analytics login success error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error logging login success',
        requestId: null,
        context: {
          'action': 'analytics_login_success_error',
          'login_method': method,
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log favorite toggle event
  Future<void> logFavoriteToggled({
    required int movieId,
    required String movieTitle,
    required bool isFavorited,
    String? userId,
  }) async {
    try {
      // Use Firebase's predefined event
      if (isFavorited) {
        await _analytics.logEvent(
          name: 'add_to_wishlist',
          parameters: {
            'item_id': movieId.toString(),
            'item_name': movieTitle,
            'item_category': 'movie',
          },
        );
      } else {
        await _analytics.logEvent(
          name: 'remove_from_wishlist',
          parameters: {
            'item_id': movieId.toString(),
            'item_name': movieTitle,
            'item_category': 'movie',
          },
        );
      }

      // Custom event for more detailed tracking
      await _analytics.logEvent(
        name: 'favorite_toggled',
        parameters: {
          'movie_id': movieId,
          'movie_title': movieTitle,
          'is_favorited': isFavorited.toString(),
          'action': isFavorited ? 'add' : 'remove',
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          if (userId != null) 'user_id': userId,
        },
      );
    } catch (e, stackTrace) {
      // Log analytics favorite toggle error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error logging favorite toggle',
        requestId: null,
        context: {
          'action': 'analytics_favorite_toggle_error',
          'movie_id': movieId,
          'movie_title': movieTitle,
          'is_favorited': isFavorited,
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log photo upload event
  Future<void> logPhotoUploaded({
    required String uploadType, // 'profile_photo', 'cover_photo', etc.
    required int fileSizeBytes,
    required String fileFormat,
    required bool success,
    String? errorMessage,
    String? userId,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'photo_uploaded',
        parameters: {
          'upload_type': uploadType,
          'file_size_bytes': fileSizeBytes,
          'file_format': fileFormat,
          'success': success
              .toString(), // Convert boolean to string for Firebase Analytics
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          if (errorMessage != null) 'error_message': errorMessage,
          if (userId != null) 'user_id': userId,
        },
      );
    } catch (e, stackTrace) {
      // Log analytics photo upload error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error logging photo upload',
        requestId: null,
        context: {
          'action': 'analytics_photo_upload_error',
          'upload_type': uploadType,
          'file_size_bytes': fileSizeBytes,
          'file_format': fileFormat,
          'success': success,
          'original_error_message': errorMessage,
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log limited offer viewed event
  Future<void> logLimitedOfferViewed({
    required String offerId,
    required String offerTitle,
    required String language,
    String? userId,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'view_promotion',
        parameters: {'promotion_id': offerId, 'promotion_name': offerTitle},
      );

      await _analytics.logEvent(
        name: 'limited_offer_viewed',
        parameters: {
          'offer_id': offerId,
          'offer_title': offerTitle,
          'language': language,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          if (userId != null) 'user_id': userId,
        },
      );
    } catch (e, stackTrace) {
      // Log analytics limited offer viewed error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error logging limited offer viewed',
        requestId: null,
        context: {
          'action': 'analytics_limited_offer_viewed_error',
          'offer_id': offerId,
          'offer_title': offerTitle,
          'language': language,
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log limited offer clicked event
  Future<void> logLimitedOfferClicked({
    required String offerId,
    required String offerTitle,
    required String ctaText,
    required String language,
    String? deepLink,
    String? userId,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'select_promotion',
        parameters: {'promotion_id': offerId, 'promotion_name': offerTitle},
      );

      await _analytics.logEvent(
        name: 'limited_offer_clicked',
        parameters: {
          'offer_id': offerId,
          'offer_title': offerTitle,
          'cta_text': ctaText,
          'language': language,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          if (deepLink != null) 'deep_link': deepLink,
          if (userId != null) 'user_id': userId,
        },
      );
    } catch (e, stackTrace) {
      // Log analytics limited offer clicked error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error logging limited offer clicked',
        requestId: null,
        context: {
          'action': 'analytics_limited_offer_clicked_error',
          'offer_id': offerId,
          'offer_title': offerTitle,
          'cta_text': ctaText,
          'language': language,
          'deep_link': deepLink,
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log screen view
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      await _analytics.logScreenView(
        screenName: screenName,
        screenClass: screenClass,
      );

      if (parameters != null) {
        await _analytics.logEvent(
          name: 'screen_view_detailed',
          parameters: {
            'screen_name': screenName,
            'timestamp': DateTime.now().millisecondsSinceEpoch,
            ...parameters,
          },
        );
      }
    } catch (e, stackTrace) {
      // Log analytics screen view error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error logging screen view',
        requestId: null,
        context: {
          'action': 'analytics_screen_view_error',
          'screen_name': screenName,
          'screen_class': screenClass,
          'has_parameters': parameters != null,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log custom event
  Future<void> logCustomEvent({
    required String eventName,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      await _analytics.logEvent(
        name: eventName,
        parameters: {
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          ...?parameters,
        },
      );
    } catch (e, stackTrace) {
      // Log analytics custom event error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error logging custom event',
        requestId: null,
        context: {
          'action': 'analytics_custom_event_error',
          'event_name': eventName,
          'has_parameters': parameters != null,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Set user properties
  Future<void> setUserProperties({
    String? userId,
    String? userType,
    String? language,
    int? favoriteCount,
  }) async {
    try {
      if (userId != null) {
        await _analytics.setUserId(id: userId);
      }

      await _analytics.setUserProperty(
        name: 'user_type',
        value: userType ?? 'regular',
      );

      if (language != null) {
        await _analytics.setUserProperty(
          name: 'preferred_language',
          value: language,
        );
      }

      if (favoriteCount != null) {
        await _analytics.setUserProperty(
          name: 'favorite_count',
          value: favoriteCount.toString(),
        );
      }
    } catch (e, stackTrace) {
      // Log analytics set user properties error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error setting user properties',
        requestId: null,
        context: {
          'action': 'analytics_set_user_properties_error',
          'user_id': userId,
          'user_type': userType,
          'language': language,
          'favorite_count': favoriteCount,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log error event
  Future<void> logError({
    required String errorType,
    required String errorMessage,
    String? errorCode,
    String? screenName,
    Map<String, dynamic>? additionalData,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'app_error',
        parameters: {
          'error_type': errorType,
          'error_message': errorMessage,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          if (errorCode != null) 'error_code': errorCode,
          if (screenName != null) 'screen_name': screenName,
          ...?additionalData,
        },
      );

      // Log analytics error logged info
      AppLogger.instance.logWithContext(
        Level.info,
        'Analytics: Error logged',
        requestId: null,
        context: {
          'action': 'analytics_error_logged_info',
          'error_type': errorType,
          'error_message': errorMessage,
        },
      );
    } catch (e, stackTrace) {
      // Log analytics error event logging error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error logging error event',
        requestId: null,
        context: {
          'action': 'analytics_error_event_logging_error',
          'error_type': errorType,
          'original_error_message': errorMessage,
          'error_code': errorCode,
          'screen_name': screenName,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Enable/disable analytics collection
  Future<void> setAnalyticsEnabled(bool enabled) async {
    try {
      await _analytics.setAnalyticsCollectionEnabled(enabled);
    } catch (e, stackTrace) {
      // Log analytics set enabled error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error setting analytics enabled',
        requestId: null,
        context: {
          'action': 'analytics_set_enabled_error',
          'enabled': enabled,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }
}
