import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../l10n/app_localizations.dart';
import '../bloc/home_bloc.dart';
import '../widgets/movie_poster_widget.dart';
import '../../../common/widgets/loading_widget.dart';
import '../../../common/widgets/empty_state_widget.dart';
import '../../../common/widgets/limited_offer_bottom_sheet.dart';
import '../../../common/widgets/movie_detail_popup.dart';
import '../../../common/widgets/movie_filter_bottom_sheet.dart';
import '../../../common/services/scroll_service.dart';
import '../../../common/cubit/limited_offer_cubit.dart';
import '../../../common/cubit/locale_cubit.dart';
import '../../../../data/remote/analytics_service.dart';
import '../../profile/bloc/profile_bloc.dart';
import 'dart:convert';
import '../../../../app/di.dart';
import '../../../../domain/entities/limited_offer.dart';
import '../../auth/bloc/auth_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();
  final ScrollService _scrollService = ScrollService();
  static const double _scrollThreshold = 200.0;
  static const String _pageKey = 'home';

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _scrollService.registerController(_pageKey, _scrollController);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Trigger initial data load in a non-blocking way
      context.read<HomeBloc>().add(const HomeEvent.refreshed());
      _checkLimitedOffer();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollService.unregisterController(_pageKey);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (maxScroll - currentScroll <= _scrollThreshold) {
      context.read<HomeBloc>().add(const HomeEvent.fetchedNextChunk());
    }
  }

  void _checkLimitedOffer() async {
    if (!mounted) return;

    // Check if the offer should be shown before actually showing it
    final shouldShow = await context
        .read<LimitedOfferCubit>()
        .shouldShowOffer();

    if (shouldShow && mounted) {
      context.read<LimitedOfferCubit>().checkLimitedOffer();
    }
  }

  void _showLimitedOffer(LimitedOffer offer) {
    if (!mounted) return;

    final languageCode = context.read<LocaleCubit>().state.locale.languageCode;

    // Mark the offer as seen immediately when displayed to prevent showing again today
    context.read<LimitedOfferCubit>().markOfferAsSeen();

    LimitedOfferBottomSheet.show(
      context: context,
      offer: offer,
      languageCode: languageCode,
      analyticsService: getIt<AnalyticsService>(),
      onCTAPressed: () {
        debugPrint('Limited offer CTA pressed: ${offer.deepLink}');
      },
      onDismissed: () {
        // Offer is already marked as seen when displayed
        debugPrint('Limited offer dismissed');
      },
    );
  }

  void _showQuickLimitedOffer(BuildContext context) {
    if (!mounted) return;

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

    LimitedOfferBottomSheet.show(
      context: context,
      offer: mockOffer,
      languageCode: languageCode,
      analyticsService: getIt<AnalyticsService>(),
      onCTAPressed: () {
        debugPrint('Limited offer CTA pressed from home header');
      },
      onDismissed: () {
        debugPrint('Limited offer dismissed from home header');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 16,
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        title: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, authState) {
            final profileState = context.read<ProfileBloc>().state;
            String displayName = l10n.anonymousUser;
            String? photoData = profileState.user?.photoData;
            if ((profileState.user?.displayName ?? '').trim().isNotEmpty) {
              displayName = profileState.user!.displayName!.trim();
            }

            final containerColor = Theme.of(context).colorScheme.surface;
            final outline = Theme.of(context).colorScheme.outline;

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: containerColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: outline.withValues(alpha: 0.5)),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: 44,
                      height: 44,
                      color: Theme.of(context).colorScheme.outline,
                      child: (photoData != null && photoData.contains(','))
                          ? Image.memory(
                              const Base64Decoder().convert(photoData.split(',')[1]),
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Icon(
                                Icons.person,
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                            )
                          : Icon(
                              Icons.person,
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withValues(alpha: 0.4),
                          blurRadius: 14,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => _showQuickLimitedOffer(context),
                        child: const Center(
                          child: Icon(Icons.diamond, color: Colors.white, size: 22),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<LimitedOfferCubit, LimitedOfferState>(
            listener: (context, state) {
              state.maybeWhen(
                available: (offer) => _showLimitedOffer(offer),
                orElse: () {},
              );
            },
          ),
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              state.maybeWhen(
                unauthenticated: () {
                  // Reset limited offer state when user logs out
                  context.read<LimitedOfferCubit>().resetForLogout();
                },
                orElse: () {},
              );
            },
          ),
        ],
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            if (state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error!),
                  action: SnackBarAction(
                    label: l10n.dismiss,
                    onPressed: () {
                      context.read<HomeBloc>().add(
                        const HomeEvent.clearError(),
                      );
                    },
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.isLoading && state.items.isEmpty) {
              return LoadingWidget(message: l10n.loadingMovies);
            }

            if (state.items.isEmpty && !state.isLoading) {
              return EmptyStateWidget(
                title: l10n.noMoviesFound,
                subtitle: l10n.pullToRefresh,
                actionLabel: l10n.refresh,
                onActionPressed: () {
                  context.read<HomeBloc>().add(const HomeEvent.refreshed());
                },
              );
            }

            // Show content with loading indicator for pagination
            return Stack(
              children: [
                // Show loading indicator at top when refreshing
                if (state.isLoading && state.items.isNotEmpty)
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: SizedBox(
                      height: 4,
                      child: const LinearProgressIndicator(),
                    ),
                  ),
                RefreshIndicator(
                  onRefresh: () async {
                    context.read<HomeBloc>().add(const HomeEvent.refreshed());

                    await Future.delayed(const Duration(milliseconds: 500));
                  },
                  child: CustomScrollView(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      // Filter Button
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () =>
                                      _showFilterBottomSheet(context),
                                  icon: const Icon(Icons.filter_list),
                                  label: Text(l10n.filter),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.all(16.0),
                        sliver: SliverGrid(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.75,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                mainAxisExtent: 280,
                              ),
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            final movie = state.filteredItems[index];
                            final isFavorite = state.favorites.contains(
                              movie.id,
                            );

                            return MoviePosterWidget(
                              movie: movie,
                              isFavorite: isFavorite,
                              onFavoriteToggle: () {
                                context.read<HomeBloc>().add(
                                  HomeEvent.favoriteToggled(movie.id),
                                );
                              },
                              onTap: () {
                                MovieDetailPopup.show(
                                  context: context,
                                  movie: movie,
                                  isFavorite: isFavorite,
                                  onFavoriteToggle: () {
                                    context.read<HomeBloc>().add(
                                      HomeEvent.favoriteToggled(movie.id),
                                    );
                                  },
                                );
                              },
                            );
                          }, childCount: state.filteredItems.length),
                        ),
                      ),
                      if (state.isLoading && state.filteredItems.isNotEmpty)
                        const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                        ),
                      if (!state.hasMore && state.filteredItems.isNotEmpty)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Center(
                              child: Text(
                                l10n.noMoreMovies,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: Colors.grey[600]),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // Floating Action Button - Scroll to top
                Positioned(
                  right: 16,
                  bottom: 16,
                  child: FloatingActionButton(
                    onPressed: () {
                      _scrollController.animateTo(
                        0,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    },
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    child: const Icon(Icons.keyboard_arrow_up),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    MovieFilterBottomSheet.show(
      context: context,
      initialSearchQuery: context.read<HomeBloc>().state.searchQuery,
      initialSelectedGenre: context.read<HomeBloc>().state.selectedGenre,
      initialSelectedYear: context.read<HomeBloc>().state.selectedYear,
      initialShowOnlyUnliked: context.read<HomeBloc>().state.showOnlyUnliked,
      showUnlikedFilter: true,
      availableGenres: _getAvailableGenres(),
      onSearchQueryChanged: (query) {
        context.read<HomeBloc>().add(HomeEvent.searchQueryChanged(query));
      },
      onGenreChanged: (genreId) {
        context.read<HomeBloc>().add(HomeEvent.genreChanged(genreId));
      },
      onYearChanged: (year) {
        context.read<HomeBloc>().add(HomeEvent.yearChanged(year));
      },
      onShowOnlyUnlikedChanged: (show) {
        if (show != null) {
          context.read<HomeBloc>().add(HomeEvent.showOnlyUnlikedChanged(show));
        }
      },
      onClearFilters: () {
        context.read<HomeBloc>().add(const HomeEvent.filtersCleared());
      },
    );
  }

  List<GenreOption> _getAvailableGenres() {
    return const [
      GenreOption(id: 28, name: 'Action'),
      GenreOption(id: 12, name: 'Adventure'),
      GenreOption(id: 16, name: 'Animation'),
      GenreOption(id: 35, name: 'Comedy'),
      GenreOption(id: 80, name: 'Crime'),
      GenreOption(id: 99, name: 'Documentary'),
      GenreOption(id: 18, name: 'Drama'),
      GenreOption(id: 10751, name: 'Family'),
      GenreOption(id: 14, name: 'Fantasy'),
      GenreOption(id: 36, name: 'History'),
      GenreOption(id: 27, name: 'Horror'),
      GenreOption(id: 10402, name: 'Music'),
      GenreOption(id: 9648, name: 'Mystery'),
      GenreOption(id: 10749, name: 'Romance'),
      GenreOption(id: 878, name: 'Science Fiction'),
      GenreOption(id: 10770, name: 'TV Movie'),
      GenreOption(id: 53, name: 'Thriller'),
      GenreOption(id: 10752, name: 'War'),
      GenreOption(id: 37, name: 'Western'),
    ];
  }
}
