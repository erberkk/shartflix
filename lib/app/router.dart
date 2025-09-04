import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../l10n/app_localizations.dart';
import '../presentation/features/home/pages/home_page.dart';
import '../presentation/features/home/bloc/home_bloc.dart';
import '../presentation/features/favorites/pages/favorites_page.dart';
import '../presentation/features/favorites/bloc/favorites_bloc.dart';
import '../presentation/features/profile/pages/profile_page.dart';
import '../presentation/features/profile/bloc/profile_bloc.dart';
import '../presentation/features/auth/pages/login_page.dart';
import '../presentation/features/auth/pages/register_page.dart';
import '../presentation/common/guards/auth_guard.dart';
import '../presentation/common/services/scroll_service.dart';
import '../presentation/common/cubit/limited_offer_cubit.dart';
import 'di.dart';

class AppRouter {
  static const String home = '/';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String login = '/login';
  static const String register = '/register';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    redirect: (context, state) {
      final isAuthenticated = AuthGuard.isAuthenticated;
      final isLoginRoute = state.matchedLocation == login;
      final isRegisterRoute = state.matchedLocation == register;
      final isAuthRoute = isLoginRoute || isRegisterRoute;

      // If not authenticated and not on auth pages, redirect to login
      if (!isAuthenticated && !isAuthRoute) {
        return login;
      }

      // If authenticated and on auth pages, redirect to home and clear stack
      if (isAuthenticated && isAuthRoute) {
        return home;
      }

      // No redirect needed
      return null;
    },
    refreshListenable: AuthStateNotifier(),
    routes: [
      // Auth routes
      GoRoute(path: login, builder: (context, state) => const LoginPage()),
      GoRoute(
        path: register,
        builder: (context, state) => const RegisterPage(),
      ),

      // Main app shell (protected routes)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: GlobalKey<NavigatorState>(),
            routes: [
              GoRoute(
                path: home,
                name: 'home',
                builder: (context, state) => MultiBlocProvider(
                  providers: [
                    BlocProvider(create: (context) => getIt<HomeBloc>()),
                    BlocProvider(
                      create: (context) => getIt<LimitedOfferCubit>(),
                    ),
                    BlocProvider(
                      create: (context) => getIt<ProfileBloc>(),
                    ),
                  ],
                  child: const HomePage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: GlobalKey<NavigatorState>(),
            routes: [
              GoRoute(
                path: favorites,
                name: 'favorites',
                builder: (context, state) => BlocProvider(
                  create: (context) => getIt<FavoritesBloc>(),
                  child: const FavoritesPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: GlobalKey<NavigatorState>(),
            routes: [
              GoRoute(
                path: profile,
                name: 'profile',
                builder: (context, state) => MultiBlocProvider(
                  providers: [
                    BlocProvider(create: (context) => getIt<ProfileBloc>()),
                    BlocProvider(create: (context) => getIt<LimitedOfferCubit>()),
                  ],
                  child: const ProfilePage(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

/// Notifier to refresh router when auth state changes
class AuthStateNotifier extends ChangeNotifier {
  AuthStateNotifier() {
    AuthGuard.authStateChanges.listen((user) {
      notifyListeners();
    });
  }
}

class ScaffoldWithNavBar extends StatefulWidget {
  const ScaffoldWithNavBar({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  State<ScaffoldWithNavBar> createState() => _ScaffoldWithNavBarState();
}

class _ScaffoldWithNavBarState extends State<ScaffoldWithNavBar>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: _canPop(),
      onPopInvokedWithResult: (didPop, result) => _onPopInvoked(didPop),
      child: Scaffold(
        body: widget.navigationShell,
        bottomNavigationBar: FadeTransition(
          opacity: _animation,
          child: BottomNavigationBar(
            currentIndex: widget.navigationShell.currentIndex,
            onTap: _onTap,
            type: BottomNavigationBarType.fixed,
            elevation: 8,
            selectedItemColor: Theme.of(context).colorScheme.primary,
            unselectedItemColor: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
            showSelectedLabels: true,
            showUnselectedLabels: true,
            items: [
              BottomNavigationBarItem(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    widget.navigationShell.currentIndex == 0
                        ? Icons.home
                        : Icons.home_outlined,
                    key: ValueKey(widget.navigationShell.currentIndex == 0),
                  ),
                ),
                label: l10n.tabHome,
              ),
              BottomNavigationBarItem(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    widget.navigationShell.currentIndex == 1
                        ? Icons.favorite
                        : Icons.favorite_border,
                    key: ValueKey(widget.navigationShell.currentIndex == 1),
                  ),
                ),
                label: l10n.tabFavorites,
              ),
              BottomNavigationBarItem(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    widget.navigationShell.currentIndex == 2
                        ? Icons.person
                        : Icons.person_outline,
                    key: ValueKey(widget.navigationShell.currentIndex == 2),
                  ),
                ),
                label: l10n.tabProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _canPop() {
    // Prevent popping if we're on the home tab
    // This prevents going back to login after authentication
    return widget.navigationShell.currentIndex != 0;
  }

  void _onPopInvoked(bool didPop) {
    if (!didPop && widget.navigationShell.currentIndex != 0) {
      // If not on home tab, go to home tab instead of popping
      _onTap(0);
    }
  }

  void _onTap(int index) {
    if (index == widget.navigationShell.currentIndex) {
      // If tapping the same tab, scroll to top or refresh
      _handleSameTabTap(index);
    } else {
      // Switch to different tab
      widget.navigationShell.goBranch(index);
    }
  }

  void _handleSameTabTap(int index) {
    final scrollService = ScrollService();

    switch (index) {
      case 0:
        // Home tab - scroll to top
        scrollService.scrollToTop('home');
        break;
      case 1:
        // Favorites tab - scroll to top
        scrollService.scrollToTop('favorites');
        break;
      case 2:
        // Profile tab - scroll to top (if it has scroll content)
        scrollService.scrollToTop('profile');
        break;
    }
  }
}
