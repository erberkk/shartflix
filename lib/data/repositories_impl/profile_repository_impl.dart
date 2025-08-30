import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:logger/logger.dart';
import '../../app/logger.dart';
import 'dart:io';
import 'dart:convert';
import '../../domain/entities/user.dart';
import '../../domain/repositories/profile_repository.dart';
import '../remote/firebase_auth_service.dart';
import '../remote/firestore_user_service.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final FirebaseAuthService _authService;
  final FirestoreUserService _firestoreService;

  const ProfileRepositoryImpl(
    this._authService,
    this._firestoreService,
  );

  auth.User? get _currentUser => _authService.currentUser;

  @override
  Future<User> updateProfile({String? displayName, String? photoData}) async {
    final user = _currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    try {
      await user.updateDisplayName(displayName);

      await _firestoreService.updateUserProfile(
        userId: user.uid,
        displayName: displayName,
        photoData: photoData,
      );

      await user.reload();
      final updatedUser = _authService.currentUser;

      if (updatedUser == null) {
        throw Exception('Failed to reload user after profile update');
      }

      return User(
        id: updatedUser.uid,
        email: updatedUser.email ?? '',
        displayName: updatedUser.displayName,
        photoData: photoData,
        emailVerified: updatedUser.emailVerified,
        createdAt: updatedUser.metadata.creationTime,
        updatedAt: DateTime.now(),
      );
    } catch (e, stackTrace) {
      // Log profile update error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error updating profile',
        requestId: null,
        context: {
          'action': 'profile_update_error',
          'user_id': user.uid,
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

  @override
  Future<void> updateEmail(String newEmail) async {
    final user = _currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    try {
      await user.verifyBeforeUpdateEmail(newEmail);
    } catch (e, stackTrace) {
      // Log email update error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error updating email',
        requestId: null,
        context: {
          'action': 'email_update_error',
          'user_id': user.uid,
          'new_email': newEmail,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    final user = _currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    try {
      await user.updatePassword(newPassword);
    } catch (e, stackTrace) {
      // Log password update error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error updating password',
        requestId: null,
        context: {
          'action': 'password_update_error',
          'user_id': user.uid,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<void> deleteAccount() async {
    final user = _currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    try {
      await _firestoreService.deleteUserData(user.uid);

      await user.delete();
    } catch (e, stackTrace) {
      // Log account deletion error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error deleting account',
        requestId: null,
        context: {
          'action': 'account_deletion_error',
          'user_id': user.uid,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<String> uploadProfilePhoto({
    required String imagePath,
    Function(double progress)? onProgress,
  }) async {
    final user = _currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }

    try {
      final File imageFile = File(imagePath);
      if (!await imageFile.exists()) {
        throw Exception('Image file not found: $imagePath');
      }

      final List<int> imageBytes = await imageFile.readAsBytes();
      final String base64String = base64Encode(imageBytes);

      final String mimeType = _getMimeType(imagePath);
      final String photoData = 'data:$mimeType;base64,$base64String';

      await updateProfile(photoData: photoData);

      return photoData;
    } catch (e, stackTrace) {
      // Log photo conversion error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error converting profile photo to base64',
        requestId: null,
        context: {
          'action': 'photo_conversion_error',
          'user_id': user.uid,
          'image_path': imagePath,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<User?> getCurrentUserProfile() async {
    final user = _currentUser;
    if (user == null) {
      return null;
    }

    try {
      final firestoreUser = await _firestoreService.getUserData(user.uid);

      return User(
        id: user.uid,
        email: user.email ?? '',
        displayName: firestoreUser?.displayName ?? user.displayName, // Use Firestore displayName first, fallback to Firebase Auth
        photoData: firestoreUser?.photoData,
        emailVerified: user.emailVerified,
        createdAt: user.metadata.creationTime,
        updatedAt: DateTime.now(),
      );
    } catch (e, stackTrace) {
      // Log get current user profile error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error getting current user profile',
        requestId: null,
        context: {
          'action': 'get_current_user_profile_error',
          'user_id': user.uid,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  Future<int> getFavoritesCount() async {
    final user = _currentUser;
    if (user == null) {
      return 0;
    }

    try {
      return await _firestoreService.getFavoritesCount(user.uid);
    } catch (e, stackTrace) {
      // Log get favorites count error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error getting favorites count',
        requestId: null,
        context: {
          'action': 'get_favorites_count_error',
          'user_id': user.uid,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      return 0;
    }
  }

  String _getMimeType(String filePath) {
    final extension = filePath.split('.').last.toLowerCase();
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      default:
        return 'image/jpeg';
    }
  }
}
