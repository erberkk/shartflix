import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger/logger.dart';
import '../../../../app/logger.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../domain/entities/user.dart';
import '../../../../data/repositories_impl/profile_repository_impl.dart';
import '../../../../data/remote/analytics_service.dart';
import '../../../../data/remote/limited_offer_service.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepositoryImpl _profileRepository;
  final ImagePicker _imagePicker;
  final AnalyticsService _analyticsService;
  final LimitedOfferService _limitedOfferService;

  ProfileBloc(
    this._profileRepository,
    this._imagePicker,
    this._analyticsService,
    this._limitedOfferService,
  ) : super(const ProfileState()) {
    on<ProfileLoaded>(_onProfileLoaded);
    on<ProfilePhotoUploadStarted>(_onProfilePhotoUploadStarted);
    on<ProfilePhotoUploadCompleted>(_onProfilePhotoUploadCompleted);
    on<ProfilePhotoUploadFailed>(_onProfilePhotoUploadFailed);
    on<ProfileUpdated>(_onProfileUpdated);
    on<ProfileResetLimitedOffer>(_onResetLimitedOffer);
    on<ProfileClearError>(_onClearError);

    add(const ProfileEvent.loaded());
  }

  Future<void> _onProfileLoaded(
    ProfileLoaded event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true, error: null));

      final userProfile = await _profileRepository.getCurrentUserProfile();

      emit(state.copyWith(user: userProfile, isLoading: false));
    } catch (e, stackTrace) {
      // Log profile loading error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error loading profile',
        requestId: AppLogger.instance.generateRequestId(),
        context: {
          'action': 'profile_loading_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Failed to load profile. Please try again.',
        ),
      );
    }
  }

  Future<void> _onProfilePhotoUploadStarted(
    ProfilePhotoUploadStarted event,
    Emitter<ProfileState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    // Log photo upload attempt
    AppLogger.instance.logWithContext(
      Level.info,
      'Profile photo upload started',
      requestId: requestId,
      context: {
        'action': 'profile_photo_upload_started',
        'image_path': event.imagePath,
        'user_id': firebase_auth.FirebaseAuth.instance.currentUser?.uid,
      },
    );
    
    try {
      emit(
        state.copyWith(
          isUploadingPhoto: true,
          uploadProgress: 'Converting photo...',
          error: null,
        ),
      );

      final photoData = await _profileRepository.uploadProfilePhoto(
        imagePath: event.imagePath,
        onProgress: (progress) {
          final percentage = (progress * 100).toInt();
          emit(state.copyWith(uploadProgress: 'Converting... $percentage%'));
        },
      );

      add(ProfileEvent.photoUploadCompleted(photoData));
    } catch (e, stackTrace) {
      // Log photo upload error
      AppLogger.instance.logWithContext(
        Level.error,
        'Profile photo upload failed',
        requestId: requestId,
        context: {
          'action': 'profile_photo_upload_error',
          'image_path': event.imagePath,
          'user_id': firebase_auth.FirebaseAuth.instance.currentUser?.uid,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      // Error already logged above with AppLogger
      add(ProfileEvent.photoUploadFailed(e.toString()));
    }
  }

  Future<void> _onProfilePhotoUploadCompleted(
    ProfilePhotoUploadCompleted event,
    Emitter<ProfileState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    try {
      await _analyticsService.logPhotoUploaded(
        uploadType: 'profile_photo',
        fileSizeBytes: 0,
        fileFormat: 'image/jpeg',
        success: true,
        userId: firebase_auth.FirebaseAuth.instance.currentUser?.uid,
      );

      // Log successful photo upload
      AppLogger.instance.logWithContext(
        Level.info,
        'Profile photo upload successful',
        requestId: requestId,
        context: {
          'action': 'profile_photo_upload_success',
          'user_id': firebase_auth.FirebaseAuth.instance.currentUser?.uid,
          'upload_type': 'profile_photo',
          'file_format': 'image/jpeg',
        },
      );

      final updatedUser = await _profileRepository.getCurrentUserProfile();

      emit(
        state.copyWith(
          user: updatedUser,
          isUploadingPhoto: false,
          uploadProgress: null,
        ),
      );
          } catch (e, stackTrace) {
        // Log profile update after photo conversion error
        AppLogger.instance.logWithContext(
          Level.error,
          'Error updating profile after photo conversion',
          requestId: requestId,
          context: {
            'action': 'profile_update_after_photo_error',
            'error_message': e.toString(),
          },
          error: e,
          stackTrace: stackTrace,
        );
      emit(
        state.copyWith(
          isUploadingPhoto: false,
          uploadProgress: null,
          error:
              'Photo converted but failed to update profile. Please refresh.',
        ),
      );
    }
  }

  Future<void> _onProfilePhotoUploadFailed(
    ProfilePhotoUploadFailed event,
    Emitter<ProfileState> emit,
  ) async {
    // Log photo upload failure
    AppLogger.instance.logWithContext(
      Level.error,
      'Profile photo upload failed',
      requestId: null,
      context: {
        'action': 'profile_photo_upload_failure',
        'error_message': event.error,
      },
    );

    emit(
      state.copyWith(
        isUploadingPhoto: false,
        uploadProgress: null,
        error: 'Failed to upload photo: ${event.error}',
      ),
    );
  }

  Future<void> _onProfileUpdated(
    ProfileUpdated event,
    Emitter<ProfileState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      emit(state.copyWith(isLoading: true, error: null));

      await _profileRepository.updateProfile(
        displayName: event.displayName,
        photoData: event.photoData,
      );

      // Reload profile data
      add(const ProfileEvent.loaded());
    } catch (e, stackTrace) {
      // Log profile update error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error updating profile',
        requestId: requestId,
        context: {
          'action': 'profile_update_error',
          'display_name': event.displayName,
          'has_photo_data': event.photoData != null,
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Failed to update profile. Please try again.',
        ),
      );
    }
  }

  Future<void> _onResetLimitedOffer(
    ProfileResetLimitedOffer event,
    Emitter<ProfileState> emit,
  ) async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      await _limitedOfferService.clearLastSeenDate();

      // Log successful limited offer reset
      AppLogger.instance.logWithContext(
        Level.info,
        'Limited offer reset successful',
        requestId: requestId,
        context: {
          'action': 'limited_offer_reset_success',
        },
      );

      emit(
        state.copyWith(
          error: null,
          info: 'Limited offer reset successfully. You can now see it again.',
        ),
      );

      Future.delayed(const Duration(seconds: 3), () {
        if (state.info != null) {
          emit(state.copyWith(info: null));
        }
      });
    } catch (e, stackTrace) {
      // Log limited offer reset error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error resetting limited offer',
        requestId: requestId,
        context: {
          'action': 'limited_offer_reset_error',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      emit(
        state.copyWith(
          error: 'Failed to reset limited offer. Please try again.',
        ),
      );
    }
  }

  Future<void> pickAndUploadProfilePhoto() async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image != null) {
        add(ProfileEvent.photoUploadStarted(image.path));
      }
    } catch (e, stackTrace) {
      // Log image picking error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error picking image',
        requestId: requestId,
        context: {
          'action': 'image_picking_error',
          'source': 'gallery',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      add(ProfileEvent.photoUploadFailed('Failed to pick image'));
    }
  }

  Future<void> takeAndUploadProfilePhoto() async {
    final requestId = AppLogger.instance.generateRequestId();
    
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image != null) {
        add(ProfileEvent.photoUploadStarted(image.path));
      }
    } catch (e, stackTrace) {
      // Log photo taking error
      AppLogger.instance.logWithContext(
        Level.error,
        'Error taking photo',
        requestId: requestId,
        context: {
          'action': 'photo_taking_error',
          'source': 'camera',
          'error_message': e.toString(),
        },
        error: e,
        stackTrace: stackTrace,
      );
      
      add(ProfileEvent.photoUploadFailed('Failed to take photo'));
    }
  }

  Future<void> _onClearError(
    ProfileClearError event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(error: null));
  }
}
