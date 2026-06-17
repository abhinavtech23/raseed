import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Manages AES-256 encryption key for Hive boxes.
/// The key is stored in platform-secure storage:
/// - iOS: Keychain
/// - Android: Android Keystore
/// - Windows: DPAPI
/// - macOS: Keychain
/// - Web: localStorage (not truly secure — fallback)
class EncryptionService {
  static const _keyName = 'raseed_hive_encryption_key';
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  /// Get or generate the AES-256 encryption key
  static Future<Uint8List> getEncryptionKey() async {
    final storedKey = await _secureStorage.read(key: _keyName);

    if (storedKey != null) {
      return base64Url.decode(storedKey);
    }

    // Generate a new 256-bit key
    final key = Hive.generateSecureKey();
    await _secureStorage.write(
      key: _keyName,
      value: base64UrlEncode(key),
    );
    return Uint8List.fromList(key);
  }

  /// Open an encrypted Hive box
  static Future<Box<T>> openEncryptedBox<T>(
    String name, {
    Uint8List? encryptionKey,
  }) async {
    final key = encryptionKey ?? await getEncryptionKey();
    return await Hive.openBox<T>(
      name,
      encryptionCipher: HiveAesCipher(key),
    );
  }

  /// Delete the encryption key (used for full data wipe)
  static Future<void> deleteEncryptionKey() async {
    await _secureStorage.delete(key: _keyName);
  }

  /// Check if encryption key exists
  static Future<bool> hasEncryptionKey() async {
    final key = await _secureStorage.read(key: _keyName);
    return key != null;
  }
}
