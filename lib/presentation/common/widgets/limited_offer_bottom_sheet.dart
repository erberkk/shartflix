import 'package:flutter/material.dart';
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
      barrierColor: Colors.black.withValues(alpha: 0.7),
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
  late AnimationController _packageController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _packageAnimation;

  // Sample packages data
  late final List<Package> _packages;

  @override
  void initState() {
    super.initState();
    _initializePackages();
    _initializeAnimations();
    _logOfferViewed();
  }

  void _initializePackages() {
    _packages = [
      Package(
        id: 'basic',
        name: widget.languageCode == 'tr' ? 'Temel Paket' : 'Basic Package',
        price: 29.99,
        originalPrice: 49.99,
        features: widget.languageCode == 'tr' 
          ? ['HD Kalite', '2 Cihaz', 'Reklamsız İzleme']
          : ['HD Quality', '2 Devices', 'Ad-Free Viewing'],
        icon: Icons.star_outline,
        isPopular: false,
        discount: '40%',
      ),
      Package(
        id: 'premium',
        name: widget.languageCode == 'tr' ? 'Premium Paket' : 'Premium Package',
        price: 49.99,
        originalPrice: 79.99,
        features: widget.languageCode == 'tr'
          ? ['4K Kalite', '4 Cihaz', 'Reklamsız İzleme', 'Özel İçerik']
          : ['4K Quality', '4 Devices', 'Ad-Free Viewing', 'Exclusive Content'],
        icon: Icons.star_half,
        isPopular: true,
        discount: '38%',
      ),
      Package(
        id: 'ultimate',
        name: widget.languageCode == 'tr' ? 'Ultimate Paket' : 'Ultimate Package',
        price: 79.99,
        originalPrice: 129.99,
        features: widget.languageCode == 'tr'
          ? ['8K Kalite', 'Sınırsız Cihaz', 'Reklamsız İzleme', 'Özel İçerik', 'Öncelikli Destek']
          : ['8K Quality', 'Unlimited Devices', 'Ad-Free Viewing', 'Exclusive Content', 'Priority Support'],
        icon: Icons.star,
        isPopular: false,
        discount: '38%',
      ),
    ];
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _packageController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _packageAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _packageController, curve: Curves.easeOut),
    );

    _fadeController.forward();
    _slideController.forward();
    
    // Delay package animation for staggered effect
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        _packageController.forward();
      }
    });
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    _packageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        color: Colors.black.withValues(alpha: 0.7),
        child: SlideTransition(
          position: _slideAnimation,
          child: DraggableScrollableSheet(
            initialChildSize: 0.75,
            minChildSize: 0.6,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(32),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Drag handle
                    Container(
                      width: 50,
                      height: 5,
                      margin: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: Colors.grey[600],
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),

                    // Header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          // Fire icon with glow effect
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Colors.red, Colors.orange],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.red.withValues(alpha: 0.4),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.local_fire_department,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Title
                          Text(
                            widget.languageCode == 'tr' 
                              ? 'Sınırlı Süre Teklifi!'
                              : 'Limited Time Offer!',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),

                          // Subtitle
                          Text(
                            widget.languageCode == 'tr'
                              ? 'En iyi paketi seçin ve özel indirimlerden yararlanın!'
                              : 'Choose the best package and enjoy special discounts!',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[400],
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Packages
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _packages.length,
                        itemBuilder: (context, index) {
                          final package = _packages[index];
                          return AnimatedBuilder(
                            animation: _packageAnimation,
                            builder: (context, child) {
                              // Clamp values to prevent overflow
                              final clampedValue = _packageAnimation.value.clamp(0.0, 1.0);
                              return Transform.scale(
                                scale: clampedValue,
                                child: Opacity(
                                  opacity: clampedValue,
                                  child: _buildPackageCard(package, index),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),

                    // Action buttons
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          // Buy button
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () {
                                // No action - just visual as requested
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      widget.languageCode == 'tr' 
                                        ? 'Özellik yakında gelecek!'
                                        : 'Feature coming soon!'
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                elevation: 8,
                                shadowColor: Colors.red.withValues(alpha: 0.4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.shopping_cart, size: 24),
                                  const SizedBox(width: 12),
                                  Text(
                                    widget.languageCode == 'tr' ? 'Satın Al' : 'Buy Now',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Cancel button
                          TextButton(
                            onPressed: _onDismiss,
                            child: Text(
                              widget.languageCode == 'tr' ? 'İptal' : 'Cancel',
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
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

  Widget _buildPackageCard(Package package, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: package.isPopular 
            ? [Colors.red.withValues(alpha: 0.1), Colors.red.withValues(alpha: 0.05)]
            : [Colors.grey[900]!, Colors.grey[800]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: package.isPopular 
          ? Border.all(color: Colors.red, width: 2)
          : null,
        boxShadow: [
          BoxShadow(
            color: package.isPopular 
              ? Colors.red.withValues(alpha: 0.2)
              : Colors.black.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Popular badge
          if (package.isPopular)
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.languageCode == 'tr' ? 'POPÜLER' : 'POPULAR',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Package header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: package.isPopular 
                          ? Colors.red.withValues(alpha: 0.2)
                          : Colors.grey[700],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        package.icon,
                        color: package.isPopular ? Colors.red : Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            package.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          if (package.discount != null)
                            Text(
                              '${package.discount} İndirim',
                              style: TextStyle(
                                color: Colors.red[400],
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Price section
                Row(
                  children: [
                    Text(
                      '\$${package.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '\$${package.originalPrice.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[500],
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Features
                ...package.features.map((feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Colors.red[400],
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          feature,
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onDismiss() {
    widget.onDismissed?.call();
    Navigator.of(context).pop();
  }

  void _logOfferViewed() {
    try {
      widget.analyticsService.logLimitedOfferViewed(
        offerId: 'limited_offer_${DateTime.now().millisecondsSinceEpoch}',
        offerTitle: widget.offer.getLocalizedTitle(widget.languageCode),
        language: widget.languageCode,
      );
    } catch (e) {
      debugPrint('Error logging offer viewed: $e');
    }
  }
}
