import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Package extends Equatable {
  const Package({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.features,
    required this.icon,
    required this.isPopular,
    this.discount,
  });

  final String id;
  final String name;
  final double price;
  final double originalPrice;
  final List<String> features;
  final IconData icon;
  final bool isPopular;
  final String? discount;

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    originalPrice,
    features,
    icon,
    isPopular,
    discount,
  ];
}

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
