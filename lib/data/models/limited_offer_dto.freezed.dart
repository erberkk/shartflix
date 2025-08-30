// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'limited_offer_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LimitedOfferDto _$LimitedOfferDtoFromJson(Map<String, dynamic> json) {
  return _LimitedOfferDto.fromJson(json);
}

/// @nodoc
mixin _$LimitedOfferDto {
  bool get enabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'title_en')
  String get titleEn => throw _privateConstructorUsedError;
  @JsonKey(name: 'title_tr')
  String get titleTr => throw _privateConstructorUsedError;
  @JsonKey(name: 'body_en')
  String get bodyEn => throw _privateConstructorUsedError;
  @JsonKey(name: 'body_tr')
  String get bodyTr => throw _privateConstructorUsedError;
  @JsonKey(name: 'cta_en')
  String get ctaEn => throw _privateConstructorUsedError;
  @JsonKey(name: 'cta_tr')
  String get ctaTr => throw _privateConstructorUsedError;
  @JsonKey(name: 'deep_link')
  String? get deepLink => throw _privateConstructorUsedError;
  @JsonKey(name: 'once_per_day')
  bool get oncePerDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this LimitedOfferDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LimitedOfferDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LimitedOfferDtoCopyWith<LimitedOfferDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LimitedOfferDtoCopyWith<$Res> {
  factory $LimitedOfferDtoCopyWith(
    LimitedOfferDto value,
    $Res Function(LimitedOfferDto) then,
  ) = _$LimitedOfferDtoCopyWithImpl<$Res, LimitedOfferDto>;
  @useResult
  $Res call({
    bool enabled,
    @JsonKey(name: 'title_en') String titleEn,
    @JsonKey(name: 'title_tr') String titleTr,
    @JsonKey(name: 'body_en') String bodyEn,
    @JsonKey(name: 'body_tr') String bodyTr,
    @JsonKey(name: 'cta_en') String ctaEn,
    @JsonKey(name: 'cta_tr') String ctaTr,
    @JsonKey(name: 'deep_link') String? deepLink,
    @JsonKey(name: 'once_per_day') bool oncePerDay,
    @JsonKey(name: 'created_at') @TimestampConverter() DateTime? createdAt,
    @JsonKey(name: 'updated_at') @TimestampConverter() DateTime? updatedAt,
  });
}

/// @nodoc
class _$LimitedOfferDtoCopyWithImpl<$Res, $Val extends LimitedOfferDto>
    implements $LimitedOfferDtoCopyWith<$Res> {
  _$LimitedOfferDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LimitedOfferDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? titleEn = null,
    Object? titleTr = null,
    Object? bodyEn = null,
    Object? bodyTr = null,
    Object? ctaEn = null,
    Object? ctaTr = null,
    Object? deepLink = freezed,
    Object? oncePerDay = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            titleEn: null == titleEn
                ? _value.titleEn
                : titleEn // ignore: cast_nullable_to_non_nullable
                      as String,
            titleTr: null == titleTr
                ? _value.titleTr
                : titleTr // ignore: cast_nullable_to_non_nullable
                      as String,
            bodyEn: null == bodyEn
                ? _value.bodyEn
                : bodyEn // ignore: cast_nullable_to_non_nullable
                      as String,
            bodyTr: null == bodyTr
                ? _value.bodyTr
                : bodyTr // ignore: cast_nullable_to_non_nullable
                      as String,
            ctaEn: null == ctaEn
                ? _value.ctaEn
                : ctaEn // ignore: cast_nullable_to_non_nullable
                      as String,
            ctaTr: null == ctaTr
                ? _value.ctaTr
                : ctaTr // ignore: cast_nullable_to_non_nullable
                      as String,
            deepLink: freezed == deepLink
                ? _value.deepLink
                : deepLink // ignore: cast_nullable_to_non_nullable
                      as String?,
            oncePerDay: null == oncePerDay
                ? _value.oncePerDay
                : oncePerDay // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LimitedOfferDtoImplCopyWith<$Res>
    implements $LimitedOfferDtoCopyWith<$Res> {
  factory _$$LimitedOfferDtoImplCopyWith(
    _$LimitedOfferDtoImpl value,
    $Res Function(_$LimitedOfferDtoImpl) then,
  ) = __$$LimitedOfferDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool enabled,
    @JsonKey(name: 'title_en') String titleEn,
    @JsonKey(name: 'title_tr') String titleTr,
    @JsonKey(name: 'body_en') String bodyEn,
    @JsonKey(name: 'body_tr') String bodyTr,
    @JsonKey(name: 'cta_en') String ctaEn,
    @JsonKey(name: 'cta_tr') String ctaTr,
    @JsonKey(name: 'deep_link') String? deepLink,
    @JsonKey(name: 'once_per_day') bool oncePerDay,
    @JsonKey(name: 'created_at') @TimestampConverter() DateTime? createdAt,
    @JsonKey(name: 'updated_at') @TimestampConverter() DateTime? updatedAt,
  });
}

/// @nodoc
class __$$LimitedOfferDtoImplCopyWithImpl<$Res>
    extends _$LimitedOfferDtoCopyWithImpl<$Res, _$LimitedOfferDtoImpl>
    implements _$$LimitedOfferDtoImplCopyWith<$Res> {
  __$$LimitedOfferDtoImplCopyWithImpl(
    _$LimitedOfferDtoImpl _value,
    $Res Function(_$LimitedOfferDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LimitedOfferDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? titleEn = null,
    Object? titleTr = null,
    Object? bodyEn = null,
    Object? bodyTr = null,
    Object? ctaEn = null,
    Object? ctaTr = null,
    Object? deepLink = freezed,
    Object? oncePerDay = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$LimitedOfferDtoImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        titleEn: null == titleEn
            ? _value.titleEn
            : titleEn // ignore: cast_nullable_to_non_nullable
                  as String,
        titleTr: null == titleTr
            ? _value.titleTr
            : titleTr // ignore: cast_nullable_to_non_nullable
                  as String,
        bodyEn: null == bodyEn
            ? _value.bodyEn
            : bodyEn // ignore: cast_nullable_to_non_nullable
                  as String,
        bodyTr: null == bodyTr
            ? _value.bodyTr
            : bodyTr // ignore: cast_nullable_to_non_nullable
                  as String,
        ctaEn: null == ctaEn
            ? _value.ctaEn
            : ctaEn // ignore: cast_nullable_to_non_nullable
                  as String,
        ctaTr: null == ctaTr
            ? _value.ctaTr
            : ctaTr // ignore: cast_nullable_to_non_nullable
                  as String,
        deepLink: freezed == deepLink
            ? _value.deepLink
            : deepLink // ignore: cast_nullable_to_non_nullable
                  as String?,
        oncePerDay: null == oncePerDay
            ? _value.oncePerDay
            : oncePerDay // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LimitedOfferDtoImpl implements _LimitedOfferDto {
  const _$LimitedOfferDtoImpl({
    this.enabled = false,
    @JsonKey(name: 'title_en') this.titleEn = '',
    @JsonKey(name: 'title_tr') this.titleTr = '',
    @JsonKey(name: 'body_en') this.bodyEn = '',
    @JsonKey(name: 'body_tr') this.bodyTr = '',
    @JsonKey(name: 'cta_en') this.ctaEn = '',
    @JsonKey(name: 'cta_tr') this.ctaTr = '',
    @JsonKey(name: 'deep_link') this.deepLink,
    @JsonKey(name: 'once_per_day') this.oncePerDay = true,
    @JsonKey(name: 'created_at') @TimestampConverter() this.createdAt,
    @JsonKey(name: 'updated_at') @TimestampConverter() this.updatedAt,
  });

  factory _$LimitedOfferDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$LimitedOfferDtoImplFromJson(json);

  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey(name: 'title_en')
  final String titleEn;
  @override
  @JsonKey(name: 'title_tr')
  final String titleTr;
  @override
  @JsonKey(name: 'body_en')
  final String bodyEn;
  @override
  @JsonKey(name: 'body_tr')
  final String bodyTr;
  @override
  @JsonKey(name: 'cta_en')
  final String ctaEn;
  @override
  @JsonKey(name: 'cta_tr')
  final String ctaTr;
  @override
  @JsonKey(name: 'deep_link')
  final String? deepLink;
  @override
  @JsonKey(name: 'once_per_day')
  final bool oncePerDay;
  @override
  @JsonKey(name: 'created_at')
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'LimitedOfferDto(enabled: $enabled, titleEn: $titleEn, titleTr: $titleTr, bodyEn: $bodyEn, bodyTr: $bodyTr, ctaEn: $ctaEn, ctaTr: $ctaTr, deepLink: $deepLink, oncePerDay: $oncePerDay, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LimitedOfferDtoImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.titleEn, titleEn) || other.titleEn == titleEn) &&
            (identical(other.titleTr, titleTr) || other.titleTr == titleTr) &&
            (identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn) &&
            (identical(other.bodyTr, bodyTr) || other.bodyTr == bodyTr) &&
            (identical(other.ctaEn, ctaEn) || other.ctaEn == ctaEn) &&
            (identical(other.ctaTr, ctaTr) || other.ctaTr == ctaTr) &&
            (identical(other.deepLink, deepLink) ||
                other.deepLink == deepLink) &&
            (identical(other.oncePerDay, oncePerDay) ||
                other.oncePerDay == oncePerDay) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    enabled,
    titleEn,
    titleTr,
    bodyEn,
    bodyTr,
    ctaEn,
    ctaTr,
    deepLink,
    oncePerDay,
    createdAt,
    updatedAt,
  );

  /// Create a copy of LimitedOfferDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LimitedOfferDtoImplCopyWith<_$LimitedOfferDtoImpl> get copyWith =>
      __$$LimitedOfferDtoImplCopyWithImpl<_$LimitedOfferDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LimitedOfferDtoImplToJson(this);
  }
}

abstract class _LimitedOfferDto implements LimitedOfferDto {
  const factory _LimitedOfferDto({
    final bool enabled,
    @JsonKey(name: 'title_en') final String titleEn,
    @JsonKey(name: 'title_tr') final String titleTr,
    @JsonKey(name: 'body_en') final String bodyEn,
    @JsonKey(name: 'body_tr') final String bodyTr,
    @JsonKey(name: 'cta_en') final String ctaEn,
    @JsonKey(name: 'cta_tr') final String ctaTr,
    @JsonKey(name: 'deep_link') final String? deepLink,
    @JsonKey(name: 'once_per_day') final bool oncePerDay,
    @JsonKey(name: 'created_at')
    @TimestampConverter()
    final DateTime? createdAt,
    @JsonKey(name: 'updated_at')
    @TimestampConverter()
    final DateTime? updatedAt,
  }) = _$LimitedOfferDtoImpl;

  factory _LimitedOfferDto.fromJson(Map<String, dynamic> json) =
      _$LimitedOfferDtoImpl.fromJson;

  @override
  bool get enabled;
  @override
  @JsonKey(name: 'title_en')
  String get titleEn;
  @override
  @JsonKey(name: 'title_tr')
  String get titleTr;
  @override
  @JsonKey(name: 'body_en')
  String get bodyEn;
  @override
  @JsonKey(name: 'body_tr')
  String get bodyTr;
  @override
  @JsonKey(name: 'cta_en')
  String get ctaEn;
  @override
  @JsonKey(name: 'cta_tr')
  String get ctaTr;
  @override
  @JsonKey(name: 'deep_link')
  String? get deepLink;
  @override
  @JsonKey(name: 'once_per_day')
  bool get oncePerDay;
  @override
  @JsonKey(name: 'created_at')
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of LimitedOfferDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LimitedOfferDtoImplCopyWith<_$LimitedOfferDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
