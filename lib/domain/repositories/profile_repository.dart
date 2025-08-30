import '../entities/user.dart';

abstract class ProfileRepository {
  Future<User> updateProfile({
    String? displayName,
    String? photoData, // Changed from photoUrl to photoData for base64 storage
  });
  Future<void> updateEmail(String newEmail);
  Future<void> updatePassword(String newPassword);
  Future<void> deleteAccount();
}
