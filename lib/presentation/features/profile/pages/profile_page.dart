import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../l10n/app_localizations.dart';
import '../bloc/profile_bloc.dart';
import '../../../common/cubit/locale_cubit.dart';
import '../../../common/cubit/theme_cubit.dart';
import '../../../common/services/scroll_service.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../../common/widgets/limited_offer_bottom_sheet.dart';
import '../../../../domain/entities/limited_offer.dart';
import '../../../common/cubit/limited_offer_cubit.dart';
import '../../../../app/di.dart';
import '../../../../data/remote/analytics_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();
  final ScrollService _scrollService = ScrollService();
  static const String _pageKey = 'profile';

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // Register scroll controller with ScrollService
    _scrollService.registerController(_pageKey, _scrollController);
    
    // Check for limited offers when profile page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LimitedOfferCubit>().checkLimitedOffer();
    });
  }

  @override
  void dispose() {
    _scrollService.unregisterController(_pageKey);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          // Show error snackbar if there's an error
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                action: SnackBarAction(
                  label: l10n.dismiss,
                  onPressed: () {
                    context.read<ProfileBloc>().add(
                      const ProfileEvent.clearError(),
                    );
                  },
                ),
              ),
            );
          }

          // Show info snackbar if there's an info message
          if (state.info != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.info!),
                backgroundColor: Theme.of(context).colorScheme.primary,
                duration: const Duration(seconds: 3),
              ),
            );
          }
        },
        builder: (context, state) {
          return CustomScrollView(
            controller: _scrollController,
            slivers: [
              // App Bar with Profile Header
              SliverAppBar(
                expandedHeight: 280,
                pinned: true,
                title: Text(l10n.tabProfile),

                flexibleSpace: FlexibleSpaceBar(
                  background: _buildProfileHeader(context, state, l10n),
                ),
              ),

              // Profile Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Limited Offer Button
                      _buildLimitedOfferButton(context, l10n),

                      const SizedBox(height: 24),

                      // Settings Section
                      _buildSettingsSection(context, l10n),

                      const SizedBox(height: 24),

                      // Logout Button
                      _buildLogoutSection(context, l10n),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProfileHeader(
    BuildContext context,
    ProfileState state,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 60), // Account for app bar
          // Profile Photo
          Stack(
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: state.user?.photoData != null
                      ? Image.memory(
                          base64Decode(
                            state.user!.photoData!.split(',')[1],
                          ), // Remove data URL prefix
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                color: Theme.of(context).colorScheme.outline,
                                child: Icon(
                                  Icons.person,
                                  size: 60,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                              ),
                        )
                      : Container(
                          color: Theme.of(context).colorScheme.outline,
                          child: Icon(
                            Icons.person,
                            size: 60,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                        ),
                ),
              ),

              // Upload Photo Button
              Positioned(
                bottom: 0,
                right: 0,
                child: Material(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    onTap: state.isUploadingPhoto
                        ? null
                        : () => _showPhotoOptions(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      child: state.isUploadingPhoto
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                            )
                          : Icon(
                              Icons.camera_alt,
                              color: Theme.of(context).colorScheme.onPrimary,
                              size: 20,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // User Info
          Text(
            state.user?.displayName ?? l10n.anonymousUser,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            state.user?.email ?? '',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.8),
            ),
          ),

          if (state.uploadProgress != null) ...[
            const SizedBox(height: 8),
            Text(
              state.uploadProgress!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.settings,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 16),

        // Language setting
        Card(
          child: ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.language),
            subtitle: Text(
              context.read<LocaleCubit>().state.locale.languageCode == 'tr'
                  ? l10n.languageTurkish
                  : l10n.languageEnglish,
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _showLanguageDialog(context, l10n),
          ),
        ),

        const SizedBox(height: 12),

        // Theme setting
        Card(
          child: ListTile(
            leading: const Icon(Icons.palette),
            title: Text(l10n.theme),
            subtitle: Text(
              _getThemeModeText(
                context.read<ThemeCubit>().state.themeMode,
                l10n,
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _showThemeDialog(context, l10n),
          ),
        ),
      ],
    );
  }

  String _getThemeModeText(ThemeMode themeMode, AppLocalizations l10n) {
    switch (themeMode) {
      case ThemeMode.light:
        return l10n.themeLight;
      case ThemeMode.dark:
        return l10n.themeDark;
      case ThemeMode.system:
        return l10n.themeSystem;
    }
  }

  Widget _buildLogoutSection(BuildContext context, AppLocalizations l10n) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.logout, color: Theme.of(context).colorScheme.error),
        title: Text(
          l10n.logout,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
        onTap: () => _showLogoutDialog(context, l10n),
      ),
    );
  }

  void _showPhotoOptions(BuildContext context) {
    // Capture the ProfileBloc reference before showing the BottomSheet
    final profileBloc = context.read<ProfileBloc>();

    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(AppLocalizations.of(context)!.chooseFromGallery),
              onTap: () {
                Navigator.pop(context);
                profileBloc.pickAndUploadProfilePhoto();
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(AppLocalizations.of(context)!.takePhoto),
              onTap: () {
                Navigator.pop(context);
                profileBloc.takeAndUploadProfilePhoto();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppLocalizations l10n) {
    String selectedLanguage = context
        .read<LocaleCubit>()
        .state
        .locale
        .languageCode;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.language),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // English Language Option
              InkWell(
                onTap: () {
                  setState(() {
                    selectedLanguage = 'en';
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedLanguage == 'en'
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.outline,
                            width: 2,
                          ),
                        ),
                        child: selectedLanguage == 'en'
                            ? Container(
                                margin: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).primaryColor,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Text(l10n.languageEnglish),
                    ],
                  ),
                ),
              ),
              // Turkish Language Option
              InkWell(
                onTap: () {
                  setState(() {
                    selectedLanguage = 'tr';
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedLanguage == 'tr'
                                ? Theme.of(context).primaryColor
                                : Colors.grey,
                            width: 2,
                          ),
                        ),
                        child: selectedLanguage == 'tr'
                            ? Container(
                                margin: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).primaryColor,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Text(l10n.languageTurkish),
                    ],
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () {
                context.read<LocaleCubit>().changeLanguage(selectedLanguage);
                Navigator.of(dialogContext).pop();
              },
              child: Text(l10n.language),
            ),
          ],
        ),
      ),
    );
  }

  void _showThemeDialog(BuildContext context, AppLocalizations l10n) {
    ThemeMode selectedTheme = context.read<ThemeCubit>().state.themeMode;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.theme),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Light Theme Option
              InkWell(
                onTap: () {
                  setState(() {
                    selectedTheme = ThemeMode.light;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedTheme == ThemeMode.light
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.outline,
                            width: 2,
                          ),
                        ),
                        child: selectedTheme == ThemeMode.light
                            ? Container(
                                margin: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).primaryColor,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Text(l10n.themeLight),
                    ],
                  ),
                ),
              ),
              // Dark Theme Option
              InkWell(
                onTap: () {
                  setState(() {
                    selectedTheme = ThemeMode.dark;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedTheme == ThemeMode.dark
                                ? Theme.of(context).primaryColor
                                : Colors.grey,
                            width: 2,
                          ),
                        ),
                        child: selectedTheme == ThemeMode.dark
                            ? Container(
                                margin: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).primaryColor,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Text(l10n.themeDark),
                    ],
                  ),
                ),
              ),
              // System Theme Option
              InkWell(
                onTap: () {
                  setState(() {
                    selectedTheme = ThemeMode.system;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedTheme == ThemeMode.system
                                ? Theme.of(context).primaryColor
                                : Colors.grey,
                            width: 2,
                          ),
                        ),
                        child: selectedTheme == ThemeMode.system
                            ? Container(
                                margin: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).primaryColor,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Text(l10n.themeSystem),
                    ],
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () {
                context.read<ThemeCubit>().changeThemeMode(selectedTheme);
                Navigator.of(dialogContext).pop();
              },
              child: Text(l10n.apply),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.areYouSureLogout),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<AuthBloc>().add(const AuthEvent.signOutRequested());
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
  }

  Widget _buildLimitedOfferButton(BuildContext context, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withValues(alpha: 0.2),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showLimitedOffer(context, l10n),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.red, Colors.redAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                // Diamond icon with subtle glow
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.diamond,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.limitedOfferTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.limitedOfferSubtitle,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLimitedOffer(BuildContext context, AppLocalizations l10n) async {
    // Show the limited offer bottom sheet immediately with placeholder data
    final languageCode = context.read<LocaleCubit>().state.locale.languageCode;

    const mockOffer = LimitedOffer(
      enabled: true,
      titleEn: 'Limited Time Offer!',
      titleTr: 'Sınırlı Süre Teklifi!',
      bodyEn: 'Choose the best package and enjoy special discounts!',
      bodyTr: 'En iyi paketi seçin ve özel indirimlerden yararlanın!',
      ctaEn: 'Get Premium Now',
      ctaTr: 'Premium Al',
      deepLink: null,
      oncePerDay: false,
      createdAt: null,
      updatedAt: null,
    );

    await LimitedOfferBottomSheet.show(
      context: context,
      offer: mockOffer,
      languageCode: languageCode,
      analyticsService: getIt<AnalyticsService>(),
      onCTAPressed: () {
        debugPrint('Limited offer CTA pressed from profile page');
      },
      onDismissed: () {
        debugPrint('Limited offer dismissed from profile page');
      },
    );
  }
}
