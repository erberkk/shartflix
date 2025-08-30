import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger/logger.dart';
import '../../../domain/entities/limited_offer.dart';
import '../../../data/remote/limited_offer_service.dart';
import '../../../app/logger.dart';

part 'limited_offer_state.dart';
part 'limited_offer_cubit.freezed.dart';

class LimitedOfferCubit extends Cubit<LimitedOfferState> {
  final LimitedOfferService _limitedOfferService;

  LimitedOfferCubit(this._limitedOfferService)
    : super(const LimitedOfferState.initial());

  /// Check if limited offer should be displayed
  Future<void> checkLimitedOffer() async {
    try {
      // Emit loading state immediately
      emit(const LimitedOfferState.loading());

      // Get limited offer configuration asynchronously
      final offer = await _limitedOfferService.getLimitedOfferConfig();

      if (offer == null) {
        emit(const LimitedOfferState.notAvailable());
        return;
      }

      // Check if should show offer asynchronously
      final shouldShow = await _limitedOfferService.shouldShowOffer(offer);

      if (shouldShow) {
        emit(LimitedOfferState.available(offer));
      } else {
        emit(const LimitedOfferState.notAvailable());
      }
    } catch (e, stackTrace) {
      AppLogger.instance.logWithContext(
        Level.error,
        'Error checking limited offer',
        requestId: null,
        context: {
          'operation': 'check_limited_offer',
        },
        error: e,
        stackTrace: stackTrace,
      );
      emit(LimitedOfferState.error(e.toString()));
    }
  }

  /// Check if limited offer should be displayed without emitting states
  /// This is useful for checking before showing the offer
  Future<bool> shouldShowOffer() async {
    try {
      final offer = await _limitedOfferService.getLimitedOfferConfig();

      if (offer == null) {
        return false;
      }

      return await _limitedOfferService.shouldShowOffer(offer);
    } catch (e, stackTrace) {
      AppLogger.instance.logWithContext(
        Level.error,
        'Error checking if should show offer',
        requestId: null,
        context: {
          'operation': 'should_show_offer',
        },
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  /// Mark offer as seen and hide it
  Future<void> markOfferAsSeen() async {
    try {
      await _limitedOfferService.markOfferAsSeen();
      emit(const LimitedOfferState.dismissed());
    } catch (e, stackTrace) {
      AppLogger.instance.logWithContext(
        Level.error,
        'Error marking offer as seen',
        requestId: null,
        context: {
          'operation': 'mark_offer_as_seen',
        },
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Get last seen date for debugging
  DateTime? getLastSeenDate() {
    return _limitedOfferService.getLastSeenDate();
  }

  /// Clear last seen date (for testing)
  Future<void> clearLastSeenDate() async {
    await _limitedOfferService.clearLastSeenDate();
    await checkLimitedOffer(); // Recheck after clearing
  }

  /// Reset state to initial
  void reset() {
    emit(const LimitedOfferState.initial());
  }

  /// Reset limited offer state when user logs out
  /// This allows the offer to be shown again on next login if it's a new day
  void resetForLogout() {
    emit(const LimitedOfferState.initial());
  }
}
