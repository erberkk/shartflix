part of 'limited_offer_cubit.dart';

@freezed
class LimitedOfferState with _$LimitedOfferState {
  const factory LimitedOfferState.initial() = _Initial;
  const factory LimitedOfferState.loading() = _Loading;
  const factory LimitedOfferState.available(LimitedOffer offer) = _Available;
  const factory LimitedOfferState.notAvailable() = _NotAvailable;
  const factory LimitedOfferState.dismissed() = _Dismissed;
  const factory LimitedOfferState.error(String message) = _Error;
}
