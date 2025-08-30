import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';

import '../data/local/prefs.dart';
import '../data/local/secure_storage.dart';
import '../data/local/token_storage_helper.dart';
import '../data/local/movie_cache.dart';
import '../data/remote/firebase_auth_service.dart';
import '../data/remote/firestore_user_service.dart';
import '../data/remote/tmdb_api.dart';
import '../data/repositories_impl/movie_repository_impl.dart';
import '../data/repositories_impl/favorites_repository_impl.dart';
import '../data/repositories_impl/profile_repository_impl.dart';
import '../data/remote/limited_offer_service.dart';
import '../domain/repositories/movie_repository.dart';
import '../domain/repositories/favorites_repository.dart';
import '../presentation/common/cubit/locale_cubit.dart';
import '../presentation/features/auth/bloc/auth_bloc.dart';
import '../presentation/features/home/bloc/home_bloc.dart';
import '../presentation/features/profile/bloc/profile_bloc.dart';
import '../presentation/common/services/scroll_service.dart';
import '../presentation/common/cubit/limited_offer_cubit.dart';
import '../data/remote/analytics_service.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:image_picker/image_picker.dart';
import 'logger.dart';
import '../presentation/features/favorites/bloc/favorites_bloc.dart';
import '../presentation/common/cubit/theme_cubit.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  AppLogger.initialize();

  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  getIt.registerSingleton<FlutterSecureStorage>(const FlutterSecureStorage());

  getIt.registerSingleton<Dio>(Dio());

  getIt.registerSingleton<Logger>(AppLogger.instance.logger);

  getIt.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  getIt.registerSingleton<FirebaseFirestore>(FirebaseFirestore.instance);
  getIt.registerSingleton<FirebaseAnalytics>(FirebaseAnalytics.instance);

  getIt.registerSingleton<Prefs>(Prefs(getIt<SharedPreferences>()));
  getIt.registerSingleton<SecureStorage>(
    SecureStorage(getIt<FlutterSecureStorage>()),
  );

  getIt.registerSingleton<FirebaseAuthService>(
    FirebaseAuthService(getIt<FirebaseAuth>()),
  );

  getIt.registerSingleton<FirestoreUserService>(
    FirestoreUserService(getIt<FirebaseFirestore>()),
  );

  getIt.registerSingleton<TokenStorageHelper>(
    TokenStorageHelper(
      getIt<SecureStorage>(),
      getIt<FirebaseAuthService>(),
    ),
  );

  getIt.registerSingleton<MovieCache>(MovieCache());

  getIt.registerSingleton<TmdbApi>(TmdbApi(getIt<Dio>()));

  getIt.registerSingleton<MovieRepositoryImpl>(
    MovieRepositoryImpl(
      getIt<TmdbApi>(),
      getIt<MovieCache>(),
      getIt<Prefs>(),
    ),
  );

  getIt.registerSingleton<MovieRepository>(getIt<MovieRepositoryImpl>());

  getIt.registerSingleton<FavoritesRepositoryImpl>(
    FavoritesRepositoryImpl(
      getIt<FirestoreUserService>(),
      getIt<FirebaseAuth>(),
      getIt<MovieRepository>(),
    ),
  );

  getIt.registerSingleton<FavoritesRepository>(
    getIt<FavoritesRepositoryImpl>(),
  );

  getIt.registerSingleton<ProfileRepositoryImpl>(
    ProfileRepositoryImpl(
      getIt<FirebaseAuthService>(),
      getIt<FirestoreUserService>(),
    ),
  );

  getIt.registerSingleton<ImagePicker>(ImagePicker());

  getIt.registerSingleton<ScrollService>(ScrollService());

  getIt.registerSingleton<LimitedOfferService>(
    LimitedOfferService(
      getIt<FirebaseFirestore>(),
      getIt<FirebaseAuth>(),
      getIt<SharedPreferences>(),
    ),
  );

  getIt.registerSingleton<AnalyticsService>(
    AnalyticsService(getIt<FirebaseAnalytics>()),
  );

  getIt.registerFactory<LocaleCubit>(() => LocaleCubit(getIt<Prefs>()));

  getIt.registerFactory<ThemeCubit>(() => ThemeCubit(getIt<Prefs>()));

  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      getIt<FirebaseAuthService>(),
      getIt<FirestoreUserService>(),
      getIt<TokenStorageHelper>(),
      getIt<AnalyticsService>(),
      getIt<LimitedOfferService>(),
    ),
  );

  getIt.registerFactory<HomeBloc>(
    () => HomeBloc(
      getIt<MovieRepository>(),
      getIt<FavoritesRepositoryImpl>(),
      getIt<AnalyticsService>(),
    ),
  );

  getIt.registerFactory<ProfileBloc>(
    () => ProfileBloc(
      getIt<ProfileRepositoryImpl>(),
      getIt<ImagePicker>(),
      getIt<AnalyticsService>(),
      getIt<LimitedOfferService>(),
    ),
  );

  getIt.registerFactory<LimitedOfferCubit>(
    () => LimitedOfferCubit(getIt<LimitedOfferService>()),
  );

  getIt.registerFactory<FavoritesBloc>(
    () => FavoritesBloc(getIt<FavoritesRepository>()),
  );
}
