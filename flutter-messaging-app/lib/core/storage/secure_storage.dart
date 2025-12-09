import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  // Platform-specific options created on-demand to avoid compile-time issues
  static final FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: const AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );

  static Future<void> init() async {
    // Test secure storage availability
    try {
      await _storage.read(key: 'test');
    } catch (e) {
      throw Exception('Secure storage not available: $e');
    }
  }

  static Future<void> writeString(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      throw Exception('Failed to write secure data: $e');
    }
  }

  static Future<String?> readString(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      throw Exception('Failed to read secure data: $e');
    }
  }

  static Future<void> writeBytes(String key, List<int> bytes) async {
    try {
      final String value = String.fromCharCodes(bytes);
      await _storage.write(key: key, value: value);
    } catch (e) {
      throw Exception('Failed to write secure bytes: $e');
    }
  }

  static Future<List<int>?> readBytes(String key) async {
    try {
      final String? value = await _storage.read(key: key);
      return value?.codeUnits;
    } catch (e) {
      throw Exception('Failed to read secure bytes: $e');
    }
  }

  static Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      throw Exception('Failed to delete secure data: $e');
    }
  }

  static Future<void> deleteAll() async {
    try {
      await _storage.deleteAll();
    } catch (e) {
      throw Exception('Failed to delete all secure data: $e');
    }
  }

  static Future<bool> containsKey(String key) async {
    try {
      return await _storage.containsKey(key: key);
    } catch (e) {
      throw Exception('Failed to check secure key: $e');
    }
  }

  static Future<Map<String, String>> readAll() async {
    try {
      return await _storage.readAll();
    } catch (e) {
      throw Exception('Failed to read all secure data: $e');
    }
  }
}
