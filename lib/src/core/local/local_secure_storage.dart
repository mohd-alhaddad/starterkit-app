import 'package:encrypt/encrypt.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:starterkit_mobile/src/core/local/local_storage.dart';
import 'package:starterkit_mobile/src/core/services/encryption/encryption_service.dart';

class LocalSecureStorage {
  LocalSecureStorage({
    required this.localStorage,
    required this.encryptionService,
  });

  final LocalStorage localStorage;
  final EncryptionService encryptionService;

  String? _secureKey;
  bool _didRunFirstRunLogic = false;

  final _storage = const FlutterSecureStorage();

  static const _keyStorageKey = 'key_encryption';

  /// this code is for ios persist data
  /// i delete the local storage data if the app run for the first time
  Future<void> init() async {
    await _ensureInitialized(runFirstRunLogic: true);
  }

  Future<void> _ensureInitialized({bool runFirstRunLogic = false}) async {
    // If we already have a key and EncryptionService is initialized, we’re done
    if (_secureKey != null && encryptionService.isInitialized) {
      // But we still might need to run the first-run cleanup once
      if (runFirstRunLogic && !_didRunFirstRunLogic) {
        await _handleFirstRun();
      }
      return;
    }

    // Get or create key
    final key = await _getOrCreateEncryptionKey();
    encryptionService.init(key);

    if (runFirstRunLogic && !_didRunFirstRunLogic) {
      await _handleFirstRun();
    }
  }

  Future<void> _handleFirstRun() async {
    _didRunFirstRunLogic = true;
    final firstRun = localStorage.getBool('first_run');
    if (firstRun == null || firstRun) {
      await _storage.deleteAll();
      await localStorage.updateBool('first_run', false);
    }
  }

  Future<void> insert(String key, String value) async {
    await _ensureInitialized();
    final encryptedValue = encryptionService.encryptText(value);
    return _storage.write(key: key, value: encryptedValue);
  }

  Future<void> update(String key, String value) async {
    await _ensureInitialized();
    final encryptedValue = encryptionService.encryptText(value);
    await _storage.delete(key: key);
    return _storage.write(key: key, value: encryptedValue);
  }

  Future<void> delete(String key) async {
    await _ensureInitialized();
    await _storage.delete(key: key);
  }

  Future<String?> get(String key) async {
    try {
      await _ensureInitialized();
      final encryptedValue = await _storage.read(key: key);
      if (encryptedValue == null) return null;
      return encryptionService.decryptText(encryptedValue);
    } catch (e) {
      // Optionally log the error
      return null;
    }
  }

  Future<void> clear() async {
    await _ensureInitialized();
    return _storage.deleteAll();
  }

  Future<String> _getOrCreateEncryptionKey() async {
    if (_secureKey != null) return _secureKey!;
    final existingKey = await _storage.read(key: _keyStorageKey);
    if (existingKey != null) {
      _secureKey = existingKey;
      return existingKey;
    }

    final newKey = _generateRandomKey();
    await _storage.write(key: _keyStorageKey, value: newKey);
    _secureKey = newKey;
    return newKey;
  }

  String _generateRandomKey() {
    // 32-byte AES key
    return Key.fromLength(32).base64;
  }
}
