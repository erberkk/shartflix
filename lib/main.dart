import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'l10n/app_localizations.dart';
import 'app/di.dart';
import 'app/router.dart';
import 'app/theme.dart';
import 'app/bloc_observer.dart';
import 'firebase_options.dart';
import 'app/logger.dart';
import 'presentation/common/cubit/locale_cubit.dart';
import 'presentation/common/cubit/theme_cubit.dart';
import 'presentation/features/auth/bloc/auth_bloc.dart';
import 'presentation/common/widgets/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(
    fileName: ".env",
  );

  AppLogger.initialize();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  FirebaseAnalytics analytics = FirebaseAnalytics.instance;

  analytics.logAppOpen();

  await setupDependencyInjection();

  Bloc.observer = AppBlocObserver(
    FirebaseCrashlytics.instance,
  );

  runApp(const ShartflixApp());
}

class ShartflixApp extends StatefulWidget {
  const ShartflixApp({super.key});

  @override
  State<ShartflixApp> createState() => _ShartflixAppState();
}

class _ShartflixAppState extends State<ShartflixApp> {
  bool _showSplash = true;

  void _onSplashComplete() {
    setState(() {
      _showSplash = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showSplash) {
      return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => getIt<LocaleCubit>()..loadSavedLanguage(),
          ),
          BlocProvider(
            create: (context) => getIt<ThemeCubit>()..loadSavedTheme(),
          ),
          BlocProvider(create: (context) => getIt<AuthBloc>()),
        ],
        child: BlocBuilder<LocaleCubit, LocaleState>(
          builder: (context, localeState) {
            return BlocBuilder<ThemeCubit, ThemeState>(
              builder: (context, themeState) {
                return MaterialApp(
                  title: 'Shartflix',
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: themeState.themeMode,
                  locale: localeState.locale,
                  localizationsDelegates: [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  supportedLocales: const [Locale('en'), Locale('tr')],
                  home: SplashScreen(onSplashComplete: _onSplashComplete),
                );
              },
            );
          },
        ),
      );
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<LocaleCubit>()..loadSavedLanguage(),
        ),
        BlocProvider(
          create: (context) => getIt<ThemeCubit>()..loadSavedTheme(),
        ),
        BlocProvider(create: (context) => getIt<AuthBloc>()),
      ],
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, localeState) {
          return BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, themeState) {
              return MaterialApp.router(
                title: 'Shartflix',
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeState.themeMode,
                routerConfig: AppRouter.router,
                locale: localeState.locale,
                localizationsDelegates: [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [Locale('en'), Locale('tr')],
              );
            },
          );
        },
      ),
    );
  }
}
