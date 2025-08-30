import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/local/prefs.dart';

part 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  final Prefs _prefs;

  LocaleCubit(this._prefs)
    : super(LocaleState(locale: Locale(_prefs.getLanguage())));

  void changeLanguage(String languageCode) {
    _prefs.setLanguage(languageCode);
    emit(LocaleState(locale: Locale(languageCode)));
  }

  void loadSavedLanguage() {
    final languageCode = _prefs.getLanguage();
    emit(LocaleState(locale: Locale(languageCode)));
  }
}
