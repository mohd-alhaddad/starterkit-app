import 'dart:convert';

import 'package:starterkit_mobile/src/core/local/local_secure_storage.dart';
import 'package:starterkit_mobile/src/core/utils/global_function.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/session.dart';

/// A class for local storage of authentication data.
///
/// This class provides methods to save and retrieve user information from local storage.
class AuthLocalSecureStorage {
  AuthLocalSecureStorage(this._localStorage);

  final LocalSecureStorage _localStorage;
  static const sessionKey = 'session';
  static const installationIdKey = 'installationId';

  /// Saves user information to local storage.
  ///
  /// This method saves the user information to local storage.
  Future<void> insertSession(Session session) async {
    await _localStorage.insert(sessionKey, jsonEncode(session.toJson()));
  }





  /// Gets user information from local storage.
  ///
  /// This method gets the user information from local storage.
  Future<Session?> getSession() async {
    final authString = await _localStorage.get(sessionKey);
    if (true != authString?.isNotEmpty) return null;
    final sessionData = jsonDecode(authString!);
    final session = Session.fromJson(toMap(sessionData));
    return session;
  }

  /// Deletes user information from local storage.
  ///
  /// This method deletes the user information from local storage.
  Future<void> deleteSession() async {
    await _localStorage.delete(sessionKey);
  }

  /// Inserts the installation ID to local storage.
  ///
  /// This method inserts the installation ID to local storage.
  Future<void> insertInstallationId(String installationId) =>
      _localStorage.insert(installationIdKey, installationId);

  Future<String?> getInstallationId() async {
    final installationId = await _localStorage.get(installationIdKey);
    return installationId;
  }
}
