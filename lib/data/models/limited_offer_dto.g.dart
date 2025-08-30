// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'limited_offer_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LimitedOfferDtoImpl _$$LimitedOfferDtoImplFromJson(
  Map<String, dynamic> json,
) => _$LimitedOfferDtoImpl(
  enabled: json['enabled'] as bool? ?? false,
  titleEn: json['title_en'] as String? ?? '',
  titleTr: json['title_tr'] as String? ?? '',
  bodyEn: json['body_en'] as String? ?? '',
  bodyTr: json['body_tr'] as String? ?? '',
  ctaEn: json['cta_en'] as String? ?? '',
  ctaTr: json['cta_tr'] as String? ?? '',
  deepLink: json['deep_link'] as String?,
  oncePerDay: json['once_per_day'] as bool? ?? true,
  createdAt: const TimestampConverter().fromJson(json['created_at']),
  updatedAt: const TimestampConverter().fromJson(json['updated_at']),
);

Map<String, dynamic> _$$LimitedOfferDtoImplToJson(
  _$LimitedOfferDtoImpl instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'title_en': instance.titleEn,
  'title_tr': instance.titleTr,
  'body_en': instance.bodyEn,
  'body_tr': instance.bodyTr,
  'cta_en': instance.ctaEn,
  'cta_tr': instance.ctaTr,
  'deep_link': instance.deepLink,
  'once_per_day': instance.oncePerDay,
  'created_at': const TimestampConverter().toJson(instance.createdAt),
  'updated_at': const TimestampConverter().toJson(instance.updatedAt),
};
