import 'package:flutter/material.dart';

/// Service to handle scroll-to-top functionality across the app
class ScrollService {
  static final ScrollService _instance = ScrollService._internal();
  factory ScrollService() => _instance;
  ScrollService._internal();

  final Map<String, ScrollController> _controllers = {};

  /// Register a scroll controller for a specific page
  void registerController(String pageKey, ScrollController controller) {
    _controllers[pageKey] = controller;
  }

  /// Unregister a scroll controller
  void unregisterController(String pageKey) {
    _controllers.remove(pageKey);
  }

  /// Scroll to top for a specific page
  void scrollToTop(String pageKey) {
    final controller = _controllers[pageKey];
    if (controller != null && controller.hasClients) {
      controller.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Get current scroll position for a page
  double getCurrentPosition(String pageKey) {
    final controller = _controllers[pageKey];
    if (controller != null && controller.hasClients) {
      return controller.offset;
    }
    return 0.0;
  }

  /// Check if a page can scroll
  bool canScroll(String pageKey) {
    final controller = _controllers[pageKey];
    return controller != null && controller.hasClients;
  }
}
