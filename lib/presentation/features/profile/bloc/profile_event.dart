part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.loaded() = ProfileLoaded;
  const factory ProfileEvent.photoUploadStarted(String imagePath) =
      ProfilePhotoUploadStarted;
  const factory ProfileEvent.photoUploadCompleted(String photoData) =
      ProfilePhotoUploadCompleted;
  const factory ProfileEvent.photoUploadFailed(String error) =
      ProfilePhotoUploadFailed;
  const factory ProfileEvent.profileUpdated({
    String? displayName,
    String? photoData,
  }) = ProfileUpdated;
  const factory ProfileEvent.resetLimitedOffer() = ProfileResetLimitedOffer;
  const factory ProfileEvent.clearError() = ProfileClearError;
}
