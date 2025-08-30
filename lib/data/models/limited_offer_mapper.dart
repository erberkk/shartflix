import '../../domain/entities/limited_offer.dart';
import 'limited_offer_dto.dart';

class LimitedOfferMapper {
  /// Convert LimitedOfferDto to LimitedOffer entity
  static LimitedOffer fromDto(LimitedOfferDto dto) {
    return LimitedOffer(
      enabled: dto.enabled,
      titleEn: dto.titleEn,
      titleTr: dto.titleTr,
      bodyEn: dto.bodyEn,
      bodyTr: dto.bodyTr,
      ctaEn: dto.ctaEn,
      ctaTr: dto.ctaTr,
      deepLink: dto.deepLink,
      oncePerDay: dto.oncePerDay,
      createdAt: dto.createdAt,
      updatedAt: dto.updatedAt,
    );
  }

  /// Convert LimitedOffer entity to LimitedOfferDto
  static LimitedOfferDto toDto(LimitedOffer entity) {
    return LimitedOfferDto(
      enabled: entity.enabled,
      titleEn: entity.titleEn,
      titleTr: entity.titleTr,
      bodyEn: entity.bodyEn,
      bodyTr: entity.bodyTr,
      ctaEn: entity.ctaEn,
      ctaTr: entity.ctaTr,
      deepLink: entity.deepLink,
      oncePerDay: entity.oncePerDay,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}

extension LimitedOfferDtoMapper on LimitedOfferDto {
  /// Convert LimitedOfferDto to LimitedOffer entity
  LimitedOffer toEntity() {
    return LimitedOfferMapper.fromDto(this);
  }
}
