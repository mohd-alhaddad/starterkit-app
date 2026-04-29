import 'package:encrypt/encrypt.dart' as encrypt;

class EncryptionService {
  factory EncryptionService() => _instance;

  EncryptionService._internal();
  static final EncryptionService _instance = EncryptionService._internal();

  encrypt.Key? _key;

  bool get isInitialized => _key != null;

  void init(String base64Key) {
    // Idempotent: if already initialized, do nothing
    if (_key != null) return;
    _key = encrypt.Key.fromBase64(base64Key);
  }

  encrypt.Key _requireKey() {
    if (_key == null) {
      throw StateError(
        'EncryptionService is not initialized. Call init(base64Key) first.',
      );
    }
    return _key!;
  }

  String encryptText(String plainText) {
    final key = _requireKey();
    final iv = encrypt.IV.fromLength(16);

    final encrypter = encrypt.Encrypter(
      encrypt.AES(key, mode: encrypt.AESMode.cbc),
    );

    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return '${iv.base64}:${encrypted.base64}';
  }

  String decryptText(String encryptedData) {
    final key = _requireKey();

    final parts = encryptedData.split(':');
    if (parts.length != 2) {
      throw const FormatException('Invalid encrypted data format');
    }

    final iv = encrypt.IV.fromBase64(parts[0]);
    final encrypted = encrypt.Encrypted.fromBase64(parts[1]);

    final encrypter = encrypt.Encrypter(
      encrypt.AES(key, mode: encrypt.AESMode.cbc),
    );

    return encrypter.decrypt(encrypted, iv: iv);
  }
}
