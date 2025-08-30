import 'dart:async';
import 'dart:convert';
import 'package:logger/logger.dart';
import '../../app/logger.dart';
import 'secure_storage.dart';
import '../remote/firebase_auth_service.dart';

class TokenStorageHelper {
  final SecureStorage _secureStorage;
  final FirebaseAuthService _authService;

  static const String _tokenKey = 'id_token';
  static const String _tokenExpiryKey = 'token_expiry';
  static const String _refreshTokenKey = 'refresh_token';

  TokenStorageHelper(this._secureStorage, this._authService);

  Future<void> storeToken(String token) async {
    try {
      final parts = token.split('.');
      if (parts.length != 3) {
        throw Exception('Invalid JWT token format');
      }

      String payload = parts[1];
      while (payload.length % 4 != 0) {
        payload += '=';
      }

      final decodedPayload = utf8.decode(base64Decode(payload));
      final payloadMap = jsonDecode(decodedPayload) as Map<String, dynamic>;

      final exp = payloadMap['exp'] as int?;
      if (exp == null) {
        throw Exception('Token does not contain expiry time');
      }

      final expiryTime = DateTime.fromMillisecondsSinceEpoch(exp * 1000);

      await _secureStorage.write(_tokenKey, token);
      await _secureStorage.write(_tokenExpiryKey, expiryTime.toIso8601String());
    } catch (e, stackTrace) {
      // Log token storage error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error storing ID token',
        requestId: null,
        context: {
          'action': 'token_storage_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<String?> getValidToken() async {
    try {
      final storedToken = await _secureStorage.read(_tokenKey);
      if (storedToken == null) {
        return null;
      }

      final expiryString = await _secureStorage.read(_tokenExpiryKey);
      if (expiryString == null) {
        // Log token expiry time missing warning
        AppLogger.instance.logWithContext(
          Level.warning,
          'Token found but no expiry time, removing token',
          requestId: null,
          context: {
            'action': 'token_expiry_time_missing_warning',
          },
        );
        await clearToken();
        return null;
      }

      final expiryTime = DateTime.parse(expiryString);
      final now = DateTime.now();

      final bufferTime = now.add(const Duration(minutes: 5));
      if (expiryTime.isAfter(bufferTime)) {
        return storedToken;
      }

      return await _refreshToken();
    } catch (e, stackTrace) {
      // Log get valid token error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error getting valid token',
        requestId: null,
        context: {
          'action': 'get_valid_token_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      await clearToken();
      return null;
    }
  }

  Future<String?> _refreshToken() async {
    try {
      final newToken = await _authService.getIdToken(forceRefresh: true);
      if (newToken == null) {
        // Log token refresh failed warning
        AppLogger.instance.logWithContext(
          Level.warning,
          'Failed to refresh token, user might be signed out',
          requestId: null,
          context: {
            'action': 'token_refresh_failed_warning',
          },
        );
        await clearToken();
        return null;
      }

      await storeToken(newToken);
      return newToken;
    } catch (e, stackTrace) {
      // Log token refresh error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error refreshing token',
        requestId: null,
        context: {
          'action': 'token_refresh_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      await clearToken();
      return null;
    }
  }

  Future<void> clearToken() async {
    try {
      await _secureStorage.delete(_tokenKey);
      await _secureStorage.delete(_tokenExpiryKey);
      await _secureStorage.delete(_refreshTokenKey);
    } catch (e, stackTrace) {
      // Log clear tokens error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error clearing tokens',
        requestId: null,
        context: {
          'action': 'clear_tokens_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future<bool> hasValidToken() async {
    try {
      final storedToken = await _secureStorage.read(_tokenKey);
      if (storedToken == null) return false;

      final expiryString = await _secureStorage.read(_tokenExpiryKey);
      if (expiryString == null) return false;

      final expiryTime = DateTime.parse(expiryString);
      final now = DateTime.now();

      final bufferTime = now.add(const Duration(minutes: 5));
      return expiryTime.isAfter(bufferTime);
    } catch (e) {
      // Log token validity check warning
      AppLogger.instance.logWithContext(
        Level.warning,
        'Error checking token validity',
        requestId: null,
        context: {
          'action': 'token_validity_check_warning',
          'error_message': e.toString(),
        },
        error: e,
      );
      return false;
    }
  }

  Future<DateTime?> getTokenExpiry() async {
    try {
      final expiryString = await _secureStorage.read(_tokenExpiryKey);
      if (expiryString == null) return null;

      return DateTime.parse(expiryString);
    } catch (e) {
      // Log get token expiry warning
      AppLogger.instance.logWithContext(
        Level.warning,
        'Error getting token expiry',
        requestId: null,
        context: {
          'action': 'get_token_expiry_warning',
          'error_message': e.toString(),
        },
        error: e,
      );
      return null;
    }
  }

  Future<Duration?> getTimeUntilExpiry() async {
    try {
      final expiry = await getTokenExpiry();
      if (expiry == null) return null;

      final now = DateTime.now();
      if (expiry.isBefore(now)) return Duration.zero;

      return expiry.difference(now);
    } catch (e) {
      // Log calculate time until expiry warning
      AppLogger.instance.logWithContext(
        Level.warning,
        'Error calculating time until expiry',
        requestId: null,
        context: {
          'action': 'calculate_time_until_expiry_warning',
          'error_message': e.toString(),
        },
        error: e,
      );
      return null;
    }
  }

  Timer? _refreshTimer;

  void setupAutoRefresh() {
    _refreshTimer?.cancel();

    _getNextRefreshTime().then((nextRefresh) {
      if (nextRefresh != null) {
        final delay = nextRefresh.difference(DateTime.now());
        if (delay.isNegative) {
          _refreshToken();
        } else {
          _refreshTimer = Timer(delay, () {
            _refreshToken().then((_) {
              setupAutoRefresh();
            });
          });
        }
      }
    });
  }

  Future<DateTime?> _getNextRefreshTime() async {
    final expiry = await getTokenExpiry();
    if (expiry == null) return null;

    return expiry.subtract(const Duration(minutes: 10));
  }

  void cancelAutoRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = null;
  }

  void dispose() {
    cancelAutoRefresh();
  }
}
