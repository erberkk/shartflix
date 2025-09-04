import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';
import '../../app/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/limited_offer.dart';
import '../models/limited_offer_dto.dart';
import '../models/limited_offer_mapper.dart';

class LimitedOfferService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;
  final SharedPreferences _prefs;

  static const String _collectionPath = 'app_config';
  static const String _documentId = 'limited_offer';
  static const String _lastSeenKeyPrefix = 'last_seen_limited_offer_';

  LimitedOfferService(
    this._firestore,
    this._firebaseAuth,
    this._prefs,
  );

  String? get _currentUserId => _firebaseAuth.currentUser?.uid;

  String get _lastSeenKey {
    final userId = _currentUserId;
    if (userId == null) {
      return '${_lastSeenKeyPrefix}device';
    }
    return '${_lastSeenKeyPrefix}user_$userId';
  }

  Future<LimitedOffer?> getLimitedOfferConfig() async {
    try {
      final docSnapshot = await _firestore
          .collection(_collectionPath)
          .doc(_documentId)
          .get();

      if (!docSnapshot.exists) {
        // Return mock data when no Firebase data exists
        return _getMockLimitedOffer();
      }

      final data = docSnapshot.data();
      if (data == null) {
        // Return mock data when Firebase data is null
        return _getMockLimitedOffer();
      }

      final dto = LimitedOfferDto.fromJson(data);
      final entity = dto.toEntity();

      return entity;
    } catch (e, stackTrace) {
      if (e.toString().contains('PERMISSION_DENIED') &&
          e.toString().contains('Cloud Firestore API has not been used')) {
        // Log Firestore API not enabled warning
        AppLogger.instance.logWithContext(
          Level.warning,
          'Firebase Firestore API not enabled yet. This is normal for new projects.',
          requestId: null,
          context: {
            'action': 'firestore_api_not_enabled_warning',
            'user_id': _currentUserId,
          },
        );
        // Return mock data when Firebase is not available
        return _getMockLimitedOffer();
      }

      // Log limited offer configuration fetch error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching limited offer configuration',
        requestId: null,
        context: {
          'action': 'limited_offer_config_fetch_error',
          'user_id': _currentUserId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      // Return mock data when there's an error
      return _getMockLimitedOffer();
    }
  }

  /// Returns mock limited offer data for development and fallback purposes
  LimitedOffer _getMockLimitedOffer() {
    return const LimitedOffer(
      enabled: true,
      titleEn: 'Limited Time Offer!',
      titleTr: 'Sınırlı Süre Teklifi!',
      bodyEn: 'Choose the best package and enjoy special discounts!',
      bodyTr: 'En iyi paketi seçin ve özel indirimlerden yararlanın!',
      ctaEn: 'Get Premium Now',
      ctaTr: 'Premium Al',
      deepLink: null,
      oncePerDay: false, // Disabled for development - always show
      createdAt: null,
      updatedAt: null,
    );
  }

  Future<bool> shouldShowOffer(LimitedOffer offer) async {
    try {
      if (!offer.enabled) {
        return false;
      }

      if (!offer.oncePerDay) {
        return true;
      }

      final lastSeenTimestamp = _prefs.getInt(_lastSeenKey);
      if (lastSeenTimestamp == null) {
        return true;
      }

      final lastSeenDate = DateTime.fromMillisecondsSinceEpoch(
        lastSeenTimestamp,
      );
      final today = DateTime.now();

      final isSameDay =
          lastSeenDate.year == today.year &&
          lastSeenDate.month == today.month &&
          lastSeenDate.day == today.day;

      if (isSameDay) {
        return false;
      }
      return true;
    } catch (e, stackTrace) {
      // Log should show offer check error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error checking if should show offer',
        requestId: null,
        context: {
          'action': 'should_show_offer_check_error',
          'user_id': _currentUserId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  Future<void> markOfferAsSeen() async {
    try {
      final now = DateTime.now().millisecondsSinceEpoch;
      await _prefs.setInt(_lastSeenKey, now);
    } catch (e, stackTrace) {
      // Log mark offer as seen error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error marking offer as seen',
        requestId: null,
        context: {
          'action': 'mark_offer_as_seen_error',
          'user_id': _currentUserId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  DateTime? getLastSeenDate() {
    try {
      final timestamp = _prefs.getInt(_lastSeenKey);
      if (timestamp == null) return null;
      return DateTime.fromMillisecondsSinceEpoch(timestamp);
    } catch (e, stackTrace) {
      // Log get last seen date error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error getting last seen date',
        requestId: null,
        context: {
          'action': 'get_last_seen_date_error',
          'user_id': _currentUserId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  Future<void> clearLastSeenDate() async {
    try {
      await _prefs.remove(_lastSeenKey);
    } catch (e, stackTrace) {
      // Log clear last seen date error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error clearing last seen date',
        requestId: null,
        context: {
          'action': 'clear_last_seen_date_error',
          'user_id': _currentUserId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> clearAllUserLastSeenDates() async {
    try {
      final keys = _prefs.getKeys();
      final limitedOfferKeys = keys.where(
        (key) => key.startsWith(_lastSeenKeyPrefix),
      );

      for (final key in limitedOfferKeys) {
        await _prefs.remove(key);
      }
    } catch (e, stackTrace) {
      // Log clear all user last seen dates error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error clearing all user last seen dates',
        requestId: null,
        context: {
          'action': 'clear_all_user_last_seen_dates_error',
          'user_id': _currentUserId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Stream<LimitedOffer?> watchLimitedOfferConfig() {
    return _firestore
        .collection(_collectionPath)
        .doc(_documentId)
        .snapshots()
        .map((snapshot) {
          try {
            if (!snapshot.exists || snapshot.data() == null) {
              return null;
            }

            final dto = LimitedOfferDto.fromJson(snapshot.data()!);
            return dto.toEntity();
          } catch (e, stackTrace) {
            // Log limited offer stream parsing error
            AppLogger.instance.logWithContext(
              Level.error,
              'Error parsing limited offer from stream',
              requestId: null,
              context: {
                'action': 'limited_offer_stream_parsing_error',
                'user_id': _currentUserId,
                'error_message': e.toString(),
              },
              error: e,
              stackTrace: stackTrace,
            );
            return null;
          }
        });
  }
}
