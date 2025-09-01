import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'language_event.dart';
import 'language_state.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc()
    : super(const LanguageState(locale: LanguageState.englishLocale)) {
    on<LanguageInitialized>(_onLanguageInitialized);
    on<LanguageChanged>(_onLanguageChanged);
  }

  static const String _languagePreferenceKey = 'selectedLanguage';

  Future<void> _onLanguageInitialized(
    LanguageInitialized event,
    Emitter<LanguageState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languagePreferenceKey) ?? 'en';
    final locale = Locale(languageCode);
    emit(LanguageState(locale: locale));
  }

  Future<void> _onLanguageChanged(
    LanguageChanged event,
    Emitter<LanguageState> emit,
  ) async {
    emit(LanguageState(locale: event.locale));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languagePreferenceKey, event.locale.languageCode);
  }
}
