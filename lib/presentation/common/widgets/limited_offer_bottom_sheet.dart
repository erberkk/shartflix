import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../domain/entities/limited_offer.dart';
import '../../../data/remote/analytics_service.dart';

class LimitedOfferBottomSheet extends StatefulWidget {
  final LimitedOffer offer;
  final String languageCode;
  final AnalyticsService analyticsService;
  final VoidCallback? onCTAPressed;
  final VoidCallback? onDismissed;

  const LimitedOfferBottomSheet({
    super.key,
    required this.offer,
    required this.languageCode,
    required this.analyticsService,
    this.onCTAPressed,
    this.onDismissed,
  });

  /// ✅ static show artık **widget** sınıfında
  static Future<void> show({
    required BuildContext context,
    required LimitedOffer offer,
    required String languageCode,
    required AnalyticsService analyticsService,
    VoidCallback? onCTAPressed,
    VoidCallback? onDismissed,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) => LimitedOfferBottomSheet(
        offer: offer,
        languageCode: languageCode,
        analyticsService: analyticsService,
        onCTAPressed: onCTAPressed,
        onDismissed: onDismissed,
      ),
    );
  }

  @override
  State<LimitedOfferBottomSheet> createState() =>
      _LimitedOfferBottomSheetState();
}

class _LimitedOfferBottomSheetState extends State<LimitedOfferBottomSheet>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _fadeController.forward();
    _slideController.forward();

    _logOfferViewed();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        color: Colors.black.withValues(alpha: 0.5),
        child: SlideTransition(
          position: _slideAnimation,
          child: DraggableScrollableSheet(
            initialChildSize: 0.45,
            minChildSize: 0.35,
            maxChildSize: 0.7,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Drag handle
                    Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),

                    // Content
                    Expanded(
                      child: SingleChildScrollView(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 8,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildOfferIcon(theme, colorScheme),
                            const SizedBox(height: 20),

                            // Title
                            Text(
                              widget.offer.getLocalizedTitle(
                                widget.languageCode,
                              ),
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),

                            // Body
                            Text(
                              widget.offer.getLocalizedBody(
                                widget.languageCode,
                              ),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.4,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.8,
                                ),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),

                            // CTA Button
                            _buildCTAButton(theme, colorScheme),
                            const SizedBox(height: 16),

                            // Close button
                            TextButton(
                              onPressed: _onDismiss,
                              child: Text(
                                widget.languageCode == 'tr' ? 'Kapat' : 'Close',
                                style: TextStyle(
                                  color: colorScheme.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildOfferIcon(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primary.withValues(alpha: 0.2),
            colorScheme.primary.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Icon(
        Icons.local_offer_rounded,
        size: 40,
        color: colorScheme.primary,
      ),
    );
  }

  Widget _buildCTAButton(ThemeData theme, ColorScheme colorScheme) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _onCTAPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.offer.getLocalizedCta(widget.languageCode),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward_rounded, size: 20),
          ],
        ),
      ),
    );
  }

  void _onCTAPressed() {
    _logOfferClicked();
    widget.onCTAPressed?.call();

    final deepLink = widget.offer.deepLink;
    // ⬇️ Önce sheet’i kapat, sonra navigate et
    Navigator.of(context).pop();
    if (deepLink != null && deepLink.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _handleDeepLink(deepLink);
      });
    }

    widget.onDismissed?.call();
  }

  void _onDismiss() {
    widget.onDismissed?.call();
    Navigator.of(context).pop();
  }

  void _handleDeepLink(String deepLink) {
    try {
      if (deepLink.startsWith('/')) {
        context.go(deepLink);
      } else if (deepLink.startsWith('http')) {
        debugPrint('External URL: $deepLink');
      } else {
        debugPrint('Custom deep link: $deepLink');
      }
    } catch (e) {
      debugPrint('Error handling deep link: $e');
    }
  }

  void _logOfferViewed() {
    try {
      widget.analyticsService.logLimitedOfferViewed(
        // Not: mümkünse offer.id gibi stabil bir id kullan
        offerId: 'limited_offer_${DateTime.now().millisecondsSinceEpoch}',
        offerTitle: widget.offer.getLocalizedTitle(widget.languageCode),
        language: widget.languageCode,
      );
    } catch (e) {
      debugPrint('Error logging offer viewed: $e');
    }
  }

  void _logOfferClicked() {
    try {
      widget.analyticsService.logLimitedOfferClicked(
        offerId: 'limited_offer_${DateTime.now().millisecondsSinceEpoch}',
        offerTitle: widget.offer.getLocalizedTitle(widget.languageCode),
        ctaText: widget.offer.getLocalizedCta(widget.languageCode),
        language: widget.languageCode,
        deepLink: widget.offer.deepLink,
      );
    } catch (e) {
      debugPrint('Error logging offer clicked: $e');
    }
  }
}
