part of 'profile_bloc.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState({
    User? user,
    @Default(false) bool isLoading,
    @Default(false) bool isUploadingPhoto,
    String? error,
    String? info,
    String? uploadProgress,
  }) = _ProfileState;
}
