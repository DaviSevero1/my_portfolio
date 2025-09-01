import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class LanguageEvent extends Equatable {
  const LanguageEvent();

  @override
  List<Object> get props => [];
}

class LanguageChanged extends LanguageEvent {
  const LanguageChanged(this.locale);

  final Locale locale;

  @override
  List<Object> get props => [locale];
}

class LanguageInitialized extends LanguageEvent {
  const LanguageInitialized();
}
