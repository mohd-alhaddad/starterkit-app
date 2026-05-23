import 'dart:convert';

import 'package:starterkit_mobile/src/core/local/local_storage.dart';
import 'package:starterkit_mobile/src/core/utils/global_function.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/session.dart';

/// A class for local storage of authentication data.
///
/// This class provides methods to save and retrieve user information from local storage.
class AuthLocalStorage {
  AuthLocalStorage(this._localStorage);
  final LocalStorage _localStorage;
  static const String _hasSeenOnboardingScreenKey =
      'has_seen_onboarding_screen';
  static const sessionKey = 'session';

  /// Saves user information to local storage.
  ///
  /// This method saves the user information to local storage.
  Future<void> insertSession(Session session) async {
    await _localStorage.insert(sessionKey, jsonEncode(session.toJson()));
  }

  /// Gets user information from local storage.
  ///
  /// This method gets the user information from local storage.
  Session? getSession() {
    try {
      final authString = _localStorage.get(sessionKey);
      if (true != authString?.isNotEmpty) return null;
      final sessionData = jsonDecode(authString!);
      final session = Session.fromJson(toMap(sessionData));
      return session;
    } catch (e) {
      return null;
    }
  }

  /// Deletes user information from local storage.
  ///
  /// This method deletes the user information from local storage.
  Future<void> deleteSession() async {
    await _localStorage.delete(sessionKey);
  }

  /// This method gets the splash screen status from local storage.
  bool getHasSeenSplashScreen() {
    final value = _localStorage.getBool(_hasSeenOnboardingScreenKey);
    return value ?? false;
  }

  /// Marks the splash screen as seen in local storage.
  ///
  /// This method marks the splash screen as seen in local storage.
  void markSplashScreenAsSeen() {
    _localStorage.insertBool(_hasSeenOnboardingScreenKey, true);
  }
}
