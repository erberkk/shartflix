import 'package:equatable/equatable.dart';

class LimitedOffer extends Equatable {
  const LimitedOffer({
    required this.enabled,
    required this.titleEn,
    required this.titleTr,
    required this.bodyEn,
    required this.bodyTr,
    required this.ctaEn,
    required this.ctaTr,
    this.deepLink,
    this.oncePerDay = true,
    this.createdAt,
    this.updatedAt,
  });

  final bool enabled;
  final String titleEn;
  final String titleTr;
  final String bodyEn;
  final String bodyTr;
  final String ctaEn;
  final String ctaTr;
  final String? deepLink;
  final bool oncePerDay;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// Get localized title based on locale
  String getLocalizedTitle(String languageCode) {
    switch (languageCode) {
      case 'tr':
        return titleTr;
      default:
        return titleEn;
    }
  }

  /// Get localized body based on locale
  String getLocalizedBody(String languageCode) {
    switch (languageCode) {
      case 'tr':
        return bodyTr;
      default:
        return bodyEn;
    }
  }

  /// Get localized CTA based on locale
  String getLocalizedCta(String languageCode) {
    switch (languageCode) {
      case 'tr':
        return ctaTr;
      default:
        return ctaEn;
    }
  }

  /// Check if offer should be displayed
  bool shouldDisplay() {
    return enabled;
  }

  @override
  List<Object?> get props => [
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
  ];
}
