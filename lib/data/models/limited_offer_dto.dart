import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'limited_offer_dto.freezed.dart';
part 'limited_offer_dto.g.dart';

@freezed
class LimitedOfferDto with _$LimitedOfferDto {
  const factory LimitedOfferDto({
    @Default(false) bool enabled,
    @JsonKey(name: 'title_en') @Default('') String titleEn,
    @JsonKey(name: 'title_tr') @Default('') String titleTr,
    @JsonKey(name: 'body_en') @Default('') String bodyEn,
    @JsonKey(name: 'body_tr') @Default('') String bodyTr,
    @JsonKey(name: 'cta_en') @Default('') String ctaEn,
    @JsonKey(name: 'cta_tr') @Default('') String ctaTr,
    @JsonKey(name: 'deep_link') String? deepLink,
    @JsonKey(name: 'once_per_day') @Default(true) bool oncePerDay,
    @JsonKey(name: 'created_at') @TimestampConverter() DateTime? createdAt,
    @JsonKey(name: 'updated_at') @TimestampConverter() DateTime? updatedAt,
  }) = _LimitedOfferDto;

  factory LimitedOfferDto.fromJson(Map<String, dynamic> json) =>
      _$LimitedOfferDtoFromJson(json);
}

/// Converter for Firestore Timestamp to DateTime
class TimestampConverter implements JsonConverter<DateTime?, dynamic> {
  const TimestampConverter();

  @override
  DateTime? fromJson(dynamic json) {
    if (json == null) return null;
    if (json is Timestamp) return json.toDate();
    if (json is String) return DateTime.tryParse(json);
    return null;
  }

  @override
  dynamic toJson(DateTime? dateTime) {
    return dateTime != null ? Timestamp.fromDate(dateTime) : null;
  }
}
