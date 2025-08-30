import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';
import '../../app/logger.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../models/user_dto.dart';

class FirestoreUserService {
  final FirebaseFirestore _firestore;

  FirestoreUserService(this._firestore);

  static const String _usersCollection = 'users';
  static const String _favoritesCollection = 'favorites';

  Future<UserDto?> getUserDoc(String userId) async {
    try {
      final docSnapshot = await _firestore
          .collection(_usersCollection)
          .doc(userId)
          .get();

      if (!docSnapshot.exists) {
        // Log user document not found warning
        AppLogger.instance.logWithContext(
          Level.warning,
          'User document not found for ID: ${_maskUserId(userId)}',
          requestId: null,
          context: {
            'action': 'user_document_not_found_warning',
            'user_id': _maskUserId(userId),
          },
        );
        return null;
      }

      final data = docSnapshot.data();
      if (data == null) {
        // Log user document data null warning
        AppLogger.instance.logWithContext(
          Level.warning,
          'User document data is null for ID: ${_maskUserId(userId)}',
          requestId: null,
          context: {
            'action': 'user_document_data_null_warning',
            'user_id': _maskUserId(userId),
          },
        );
        return null;
      }

      return UserDto.fromJson({'id': docSnapshot.id, ...data});
    } catch (e, stackTrace) {
      // Log user document fetch error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching user document',
        requestId: null,
        context: {
          'action': 'user_document_fetch_error',
          'user_id': _maskUserId(userId),
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<UserDto?> getUserData(String userId) async {
    return getUserDoc(userId);
  }

  Future<void> ensureUserDocumentExists({
    required String userId,
    required String email,
    String? displayName,
    String? photoData,
  }) async {
    try {
      final userRef = _firestore.collection(_usersCollection).doc(userId);
      final docSnapshot = await userRef.get();

      if (!docSnapshot.exists) {
        await createUserProfile(
          userId: userId,
          email: email,
          displayName: displayName,
          photoData: photoData,
        );
      } else {
        // Log user document already exists debug info
        AppLogger.instance.logWithContext(
          Level.debug,
          'User document already exists',
          requestId: null,
          context: {
            'action': 'user_document_already_exists_debug',
            'user_id': userId,
          },
        );
      }
    } catch (e, stackTrace) {
      // Log ensure user document exists error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error ensuring user document exists',
        requestId: null,
        context: {
          'action': 'ensure_user_document_exists_error',
          'user_id': userId,
          'email': email,
          'has_display_name': displayName != null,
          'has_photo_data': photoData != null,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> upsertUserProfile(UserDto userDto) async {
    try {
      final userRef = _firestore.collection(_usersCollection).doc(userDto.id);

      final data = userDto.toJson();
      data.remove('id');

      await userRef.set({
        ...data,
        'updated_at': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e, stackTrace) {
      // Log upsert user profile error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error upserting user profile',
        requestId: null,
        context: {
          'action': 'upsert_user_profile_error',
          'user_id': userDto.id,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> createUserProfile({
    required String userId,
    required String email,
    String? displayName,
    String? photoData,
  }) async {
    try {
      final userDto = UserDto(
        id: userId,
        email: email,
        displayName: displayName,
        photoData: photoData,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        emailVerified: false,
      );

      await upsertUserProfile(userDto);
    } catch (e, stackTrace) {
      // Log create user profile error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error creating user profile',
        requestId: null,
        context: {
          'action': 'create_user_profile_error',
          'user_id': userId,
          'email': email,
          'has_display_name': displayName != null,
          'has_photo_data': photoData != null,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> updateUserProfile({
    required String userId,
    String? displayName,
    String? photoData,
    bool? emailVerified,
  }) async {
    try {
      final currentUser = await getUserDoc(userId);
      if (currentUser == null) {
        final firebaseUser = firebase_auth.FirebaseAuth.instance.currentUser;
        if (firebaseUser != null) {
          await ensureUserDocumentExists(
            userId: userId,
            email: firebaseUser.email ?? '',
            displayName: displayName ?? firebaseUser.displayName,
            photoData: photoData,
          );
        }
      }

      final userRef = _firestore.collection(_usersCollection).doc(userId);

      final updates = <String, dynamic>{
        'updated_at': FieldValue.serverTimestamp(),
      };

      if (displayName != null) updates['displayName'] = displayName;
      if (photoData != null) updates['photoData'] = photoData;
      if (emailVerified != null) updates['emailVerified'] = emailVerified;

      await userRef.set(updates, SetOptions(merge: true));
    } catch (e, stackTrace) {
      // Log update user profile error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error updating user profile',
        requestId: null,
        context: {
          'action': 'update_user_profile_error',
          'user_id': userId,
          'has_display_name': displayName != null,
          'has_photo_data': photoData != null,
          'has_email_verified': emailVerified != null,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getFavoriteMovies(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection(_usersCollection)
          .doc(userId)
          .collection(_favoritesCollection)
          .orderBy('added_at', descending: true)
          .get();

      final favorites = querySnapshot.docs
          .map((doc) => {'id': doc.id, ...doc.data()})
          .toList();

      return favorites;
    } catch (e, stackTrace) {
      // Log fetch favorite movies error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error fetching favorite movies',
        requestId: null,
        context: {
          'action': 'fetch_favorite_movies_error',
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> addToFavorites({
    required String userId,
    required int movieId,
    required Map<String, dynamic> movieData,
  }) async {
    try {
      await _firestore
          .collection(_usersCollection)
          .doc(userId)
          .collection(_favoritesCollection)
          .doc(movieId.toString())
          .set({...movieData, 'added_at': FieldValue.serverTimestamp()});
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
            'user_id': userId,
            'movie_id': movieId,
          },
        );
        return;
      }

      // Log add to favorites error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error adding movie to favorites',
        requestId: null,
        context: {
          'action': 'add_to_favorites_error',
          'user_id': userId,
          'movie_id': movieId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> removeFromFavorites({
    required String userId,
    required int movieId,
  }) async {
    try {
      await _firestore
          .collection(_usersCollection)
          .doc(userId)
          .collection(_favoritesCollection)
          .doc(movieId.toString())
          .delete();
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
            'user_id': userId,
            'movie_id': movieId,
          },
        );
        return;
      }

      // Log remove from favorites error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error removing movie from favorites',
        requestId: null,
        context: {
          'action': 'remove_from_favorites_error',
          'user_id': userId,
          'movie_id': movieId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<bool> isFavorite({
    required String userId,
    required int movieId,
  }) async {
    try {
      final docSnapshot = await _firestore
          .collection(_usersCollection)
          .doc(userId)
          .collection(_favoritesCollection)
          .doc(movieId.toString())
          .get();

      final isFav = docSnapshot.exists;

      return isFav;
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
            'user_id': userId,
            'movie_id': movieId,
          },
        );
        return false;
      }

      // Log check favorite status error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error checking favorite status',
        requestId: null,
        context: {
          'action': 'check_favorite_status_error',
          'user_id': userId,
          'movie_id': movieId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<int> getFavoritesCount(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection(_usersCollection)
          .doc(userId)
          .collection(_favoritesCollection)
          .count()
          .get();

      final count = querySnapshot.count ?? 0;

      return count;
    } catch (e, stackTrace) {
      // Log get favorites count error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error getting favorites count',
        requestId: null,
        context: {
          'action': 'get_favorites_count_error',
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> deleteUserData(String userId) async {
    try {
      final favoritesQuery = await _firestore
          .collection(_usersCollection)
          .doc(userId)
          .collection(_favoritesCollection)
          .get();

      final batch = _firestore.batch();

      for (final doc in favoritesQuery.docs) {
        batch.delete(doc.reference);
      }

      batch.delete(_firestore.collection(_usersCollection).doc(userId));

      await batch.commit();
    } catch (e, stackTrace) {
      // Log delete user data error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error deleting user data',
        requestId: null,
        context: {
          'action': 'delete_user_data_error',
          'user_id': userId,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  String _maskUserId(String userId) {
    if (userId.length <= 8) return '***masked***';
    return '${userId.substring(0, 4)}...${userId.substring(userId.length - 4)}';
  }
}
