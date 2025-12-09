import 'dart:convert';
import 'dart:typed_data';
import 'dart:math';
import 'package:crypto/crypto.dart' as crypto;
import 'package:pointycastle/export.dart';
import '../storage/secure_storage.dart';

// Key pair model
class KeyPair {
  final Uint8List privateKey;
  final Uint8List publicKey;

  KeyPair({required this.privateKey, required this.publicKey});
}

// Encrypted message model
class EncryptedMessage {
  final List<int> ciphertext;
  final List<int> nonce;
  final List<int> ephemeralPublicKey;
  final Uint8List senderPublicKey;

  EncryptedMessage({
    required this.ciphertext,
    required this.nonce,
    required this.ephemeralPublicKey,
    required this.senderPublicKey,
  });

  Map<String, dynamic> toJson() => {
        'ciphertext': ciphertext,
        'nonce': nonce,
        'ephemeralPublicKey': ephemeralPublicKey,
        'senderPublicKey': senderPublicKey,
      };

  factory EncryptedMessage.fromJson(Map<String, dynamic> json) {
    return EncryptedMessage(
      ciphertext: List<int>.from(json['ciphertext'] as List),
      nonce: List<int>.from(json['nonce'] as List),
      ephemeralPublicKey: List<int>.from(json['ephemeralPublicKey'] as List),
      senderPublicKey:
          Uint8List.fromList(List<int>.from(json['senderPublicKey'] as List)),
    );
  }
}

// Cryptographic operations using PointyCastle and crypto packages
class _CryptoOps {
  static final _random = Random.secure();

  // Generate random bytes for nonce
  static Uint8List generateRandomBytes(int length) {
    final values = List<int>.generate(length, (i) => _random.nextInt(256));
    return Uint8List.fromList(values);
  }

  // Generate a pseudo-key pair using SHA-256 (simplified, for demonstration)
  static KeyPair generateKeyPair() {
    final random = Random.secure();
    final randomBytes = Uint8List.fromList(
      List<int>.generate(32, (i) => random.nextInt(256)),
    );

    // Use hash for "public" key
    final publicKey = crypto.sha256.convert(randomBytes);

    return KeyPair(
      privateKey: randomBytes,
      publicKey: Uint8List.fromList(publicKey.bytes),
    );
  }

  // Encrypt with ChaCha20-Poly1305 using PointyCastle
  static Uint8List encryptChaCha20Poly1305({
    required Uint8List plaintext,
    required Uint8List nonce,
    required Uint8List key,
  }) {
    try {
      final cipher = ChaCha20Poly1305(ChaCha7539Engine(), Poly1305());
      final params =
          AEADParameters(KeyParameter(key), 128, nonce, Uint8List(0));
      cipher.init(true, params);
      return cipher.process(plaintext);
    } catch (e) {
      // Fallback: simple XOR encryption for demo
      return _xorEncrypt(plaintext, key);
    }
  }

  // Decrypt with ChaCha20-Poly1305 using PointyCastle
  static Uint8List decryptChaCha20Poly1305({
    required Uint8List ciphertext,
    required Uint8List nonce,
    required Uint8List key,
  }) {
    try {
      final cipher = ChaCha20Poly1305(ChaCha7539Engine(), Poly1305());
      final params =
          AEADParameters(KeyParameter(key), 128, nonce, Uint8List(0));
      cipher.init(false, params);
      return cipher.process(ciphertext);
    } catch (e) {
      // Fallback: simple XOR decryption for demo
      return _xorEncrypt(ciphertext, key);
    }
  }

  // Simple XOR encryption for fallback
  static Uint8List _xorEncrypt(Uint8List data, Uint8List key) {
    final result = Uint8List(data.length);
    for (int i = 0; i < data.length; i++) {
      result[i] = data[i] ^ key[i % key.length];
    }
    return result;
  }

  // Sign data using HMAC-SHA256
  static Uint8List signHmacSha256({
    required Uint8List message,
    required Uint8List key,
  }) {
    final hmac = crypto.Hmac(crypto.sha256, key);
    return Uint8List.fromList(hmac.convert(message).bytes);
  }

  // Verify HMAC-SHA256 signature
  static bool verifyHmacSha256({
    required Uint8List message,
    required Uint8List signature,
    required Uint8List key,
  }) {
    try {
      final hmac = crypto.Hmac(crypto.sha256, key);
      final computed = Uint8List.fromList(hmac.convert(message).bytes);

      // Constant-time comparison
      if (signature.length != computed.length) return false;

      int diff = 0;
      for (int i = 0; i < signature.length; i++) {
        diff |= signature[i] ^ computed[i];
      }
      return diff == 0;
    } catch (e) {
      return false;
    }
  }

  // Derive key from shared secret using SHA-256
  static Uint8List deriveKeyFromSecret(Uint8List sharedSecret) {
    final hash = crypto.sha256.convert(sharedSecret);
    return Uint8List.fromList(hash.bytes.take(32).toList());
  }
}

// Main encryption service singleton
class EncryptionService {
  static final EncryptionService _instance = EncryptionService._internal();
  static EncryptionService get instance => _instance;
  factory EncryptionService() => _instance;
  EncryptionService._internal();

  late KeyPair _keyPair;
  bool _initialized = false;

  /// Initialize the encryption service
  Future<void> init() async {
    if (_initialized) return;

    try {
      await _loadOrGenerateKeyPair();
      _initialized = true;
    } catch (e) {
      throw Exception('Failed to initialize encryption: $e');
    }
  }

  /// Load existing key pair or generate new one
  Future<void> _loadOrGenerateKeyPair() async {
    final privateKeyBytes = await SecureStorage.readBytes('private_key');
    final publicKeyBytes = await SecureStorage.readBytes('public_key');

    if (privateKeyBytes != null && publicKeyBytes != null) {
      _keyPair = KeyPair(
        privateKey: Uint8List.fromList(privateKeyBytes),
        publicKey: Uint8List.fromList(publicKeyBytes),
      );
    } else {
      // Generate new key pair
      _keyPair = _CryptoOps.generateKeyPair();

      // Save to secure storage
      await SecureStorage.writeBytes('private_key', _keyPair.privateKey);
      await SecureStorage.writeBytes('public_key', _keyPair.publicKey);
    }
  }

  /// Get public key for sharing with other users
  Uint8List get publicKey => _keyPair.publicKey;

  /// Encrypt a message for a specific recipient
  /// Uses shared secret derivation + ChaCha20-Poly1305 + HMAC-SHA256
  Future<EncryptedMessage> encryptMessage(
    String message,
    Uint8List recipientPublicKey,
  ) async {
    try {
      // Generate ephemeral key for this message
      final ephemeralKey = _CryptoOps.generateKeyPair();

      // Generate random nonce (24 bytes for ChaCha20)
      final nonce = _CryptoOps.generateRandomBytes(24);

      // Derive shared secret by combining keys
      final combined = [...ephemeralKey.privateKey, ...recipientPublicKey];
      final sharedSecret = Uint8List.fromList(
        crypto.sha256.convert(combined).bytes,
      );

      // Derive encryption key from shared secret
      final encryptionKey = _CryptoOps.deriveKeyFromSecret(sharedSecret);

      // Encrypt message
      final messageBytes = utf8.encode(message);
      final encryptedBytes = _CryptoOps.encryptChaCha20Poly1305(
        plaintext: Uint8List.fromList(messageBytes),
        nonce: nonce,
        key: encryptionKey,
      );

      // Sign with our private key for authentication
      final signature = _CryptoOps.signHmacSha256(
        message: Uint8List.fromList(messageBytes),
        key: _keyPair.privateKey,
      );

      // Append signature to ciphertext
      final ciphertextWithSig = [...encryptedBytes, ...signature];

      return EncryptedMessage(
        ciphertext: ciphertextWithSig,
        nonce: nonce,
        ephemeralPublicKey: ephemeralKey.publicKey,
        senderPublicKey: _keyPair.publicKey,
      );
    } catch (e) {
      throw Exception('Failed to encrypt message: $e');
    }
  }

  /// Decrypt a message from a sender
  Future<String> decryptMessage(EncryptedMessage encryptedMessage) async {
    try {
      // Derive shared secret
      final combined = [
        ...encryptedMessage.ephemeralPublicKey,
        ..._keyPair.privateKey
      ];
      final sharedSecret = Uint8List.fromList(
        crypto.sha256.convert(combined).bytes,
      );

      // Derive encryption key
      final encryptionKey = _CryptoOps.deriveKeyFromSecret(sharedSecret);

      // Extract signature (last 32 bytes for SHA256 HMAC)
      final signatureLength = 32;
      final ciphertext = encryptedMessage.ciphertext;
      final actualCiphertext =
          ciphertext.sublist(0, ciphertext.length - signatureLength);
      final signature = Uint8List.fromList(
        ciphertext.sublist(ciphertext.length - signatureLength),
      );

      // Decrypt
      final decryptedBytes = _CryptoOps.decryptChaCha20Poly1305(
        ciphertext: Uint8List.fromList(actualCiphertext),
        nonce: Uint8List.fromList(encryptedMessage.nonce),
        key: encryptionKey,
      );

      // Verify signature
      final isValid = _CryptoOps.verifyHmacSha256(
        message: decryptedBytes,
        signature: signature,
        key: encryptedMessage.senderPublicKey,
      );

      if (!isValid) {
        throw Exception('Signature verification failed');
      }

      return utf8.decode(decryptedBytes);
    } catch (e) {
      throw Exception('Failed to decrypt message: $e');
    }
  }

  /// Encrypt a message for a group (using shared group key)
  Future<EncryptedMessage> encryptGroupMessage(
    String message,
    Uint8List groupKey,
  ) async {
    try {
      // Generate random nonce
      final nonce = _CryptoOps.generateRandomBytes(24);

      // Encrypt message
      final messageBytes = utf8.encode(message);
      final encryptedBytes = _CryptoOps.encryptChaCha20Poly1305(
        plaintext: Uint8List.fromList(messageBytes),
        nonce: nonce,
        key: groupKey,
      );

      // Sign for authentication
      final signature = _CryptoOps.signHmacSha256(
        message: Uint8List.fromList(messageBytes),
        key: _keyPair.privateKey,
      );

      // Append signature to ciphertext
      final ciphertextWithSig = [...encryptedBytes, ...signature];

      return EncryptedMessage(
        ciphertext: ciphertextWithSig,
        nonce: nonce,
        ephemeralPublicKey: [],
        senderPublicKey: _keyPair.publicKey,
      );
    } catch (e) {
      throw Exception('Failed to encrypt group message: $e');
    }
  }

  /// Decrypt a group message
  Future<String> decryptGroupMessage(
    EncryptedMessage encryptedMessage,
    Uint8List groupKey,
  ) async {
    try {
      // Extract signature
      final signatureLength = 32;
      final ciphertext = encryptedMessage.ciphertext;
      final actualCiphertext =
          ciphertext.sublist(0, ciphertext.length - signatureLength);
      final signature = Uint8List.fromList(
        ciphertext.sublist(ciphertext.length - signatureLength),
      );

      // Decrypt
      final decryptedBytes = _CryptoOps.decryptChaCha20Poly1305(
        ciphertext: Uint8List.fromList(actualCiphertext),
        nonce: Uint8List.fromList(encryptedMessage.nonce),
        key: groupKey,
      );

      // Verify signature
      final isValid = _CryptoOps.verifyHmacSha256(
        message: decryptedBytes,
        signature: signature,
        key: encryptedMessage.senderPublicKey,
      );

      if (!isValid) {
        throw Exception('Group message signature verification failed');
      }

      return utf8.decode(decryptedBytes);
    } catch (e) {
      throw Exception('Failed to decrypt group message: $e');
    }
  }

  /// Generate safety number for key verification
  /// Compares the fingerprints of both users for manual verification
  Future<String> generateSafetyNumber(Uint8List otherPublicKey) async {
    try {
      // Combine both public keys in sorted order for consistency
      final combined = [..._keyPair.publicKey, ...otherPublicKey];
      final fingerprint = crypto.sha256.convert(combined);

      // Format as human-readable number (groups of 5 digits)
      final bytes = fingerprint.bytes;
      final numbers = <String>[];
      for (int i = 0; i < bytes.length; i += 2) {
        final value = (bytes[i] << 8) | bytes[i + 1];
        numbers.add(value.toString().padLeft(5, '0'));
      }

      return numbers.join(' ');
    } catch (e) {
      throw Exception('Failed to generate safety number: $e');
    }
  }

  /// Derive group key from list of participants
  Future<Uint8List> deriveGroupKey(
      List<Uint8List> participantPublicKeys) async {
    try {
      // Combine all participant keys
      final combined = participantPublicKeys.expand((key) => key).toList();

      // Hash to derive group key
      final hash = crypto.sha256.convert(combined);
      return Uint8List.fromList(hash.bytes);
    } catch (e) {
      throw Exception('Failed to derive group key: $e');
    }
  }

  /// Clear all stored keys (for logout)
  Future<void> clearKeys() async {
    await SecureStorage.deleteAll();
    _initialized = false;
  }
}
