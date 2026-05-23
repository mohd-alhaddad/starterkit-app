import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:starterkit_mobile/src/config/app_router.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/session_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'language_state.g.dart';

@Riverpod(keepAlive: true)
class LanguageState extends _$LanguageState {
  @override
  String build() {
    return 'ar';
  }

  void init(String language) => state = language;

  void language(String value) {
    try {
      // Update the app locale immediately
      final context = Routers.navigatorKey.currentContext;
      if (context != null && context.locale.languageCode != value) {
        context.setLocale(Locale(value));
      }
      state = value;
    } catch (_) {}
  }

  Future<void> changeLanguage(String selectedLanguage) async {
    language(selectedLanguage);
    final user = ref.read(sessionStateProvider);
    if (user == null) return;
    state = selectedLanguage;
    return;
  }
  Future<void> switchLanguage() async {

    final currentLanguage = state;
    final selectedLanguage = 'en' == currentLanguage ? 'ar' : 'en';
    language(selectedLanguage);
    final user = ref.read(sessionStateProvider);
    if (user == null) return;
    state = selectedLanguage;
    return;
  }
}
