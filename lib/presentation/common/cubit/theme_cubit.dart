import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/local/prefs.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final Prefs _prefs;

  ThemeCubit(this._prefs)
    : super(
        ThemeState(themeMode: _getThemeModeFromString(_prefs.getThemeMode())),
      );

  void changeThemeMode(ThemeMode themeMode) {
    _prefs.setThemeMode(_getThemeModeString(themeMode));
    emit(ThemeState(themeMode: themeMode));
  }

  void loadSavedTheme() {
    final themeModeString = _prefs.getThemeMode();
    final themeMode = _getThemeModeFromString(themeModeString);
    emit(ThemeState(themeMode: themeMode));
  }

  static String _getThemeModeString(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }

  static ThemeMode _getThemeModeFromString(String themeModeString) {
    switch (themeModeString) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }
}
