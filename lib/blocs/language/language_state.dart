import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class LanguageState extends Equatable {
  const LanguageState({required this.locale});

  final Locale locale;

  static const Locale englishLocale = Locale('en');
  static const Locale portugueseLocale = Locale('pt');

  static const List<Locale> supportedLocales = [
    englishLocale,
    portugueseLocale,
  ];

  @override
  List<Object> get props => [locale];
}
