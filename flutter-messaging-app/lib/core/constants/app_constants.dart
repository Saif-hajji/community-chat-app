import 'package:flutter/material.dart';

class AppRoutes {
  static const String auth = '/auth';
  static const String otpVerification = '/auth/otp';
  static const String profileSetup = '/auth/profile-setup';

  static const String chatList = '/chats';
  static const String chat = '/chats/:chatId';
  static const String groups = '/groups';
  static const String groupChat = '/groups/:groupId';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String call = '/call';
}

class AppConstants {
  // API Configuration
  static const String baseUrl = 'http://localhost:3000';
  static const String wsUrl = 'ws://localhost:3000';

  // Encryption
  static const int keySize = 32; // 256 bits
  static const int nonceSize = 24; // 192 bits for XChaCha20
  static const int macSize = 16; // 128 bits

  // Storage Keys
  static const String userKey = 'user_data';
  static const String authTokenKey = 'auth_token';
  static const String encryptionKeyKey = 'encryption_key';
  static const String privateKeyKey = 'private_key';
  static const String publicKeyKey = 'public_key';

  // Hive Box Names
  static const String messagesBox = 'messages';
  static const String chatsBox = 'chats';
  static const String usersBox = 'users';
  static const String groupsBox = 'groups';
  static const String settingsBox = 'settings';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxMessageLength = 4096;

  // File Upload
  static const int maxFileSize = 100 * 1024 * 1024; // 100MB
  static const List<String> supportedImageTypes = [
    'jpg',
    'jpeg',
    'png',
    'gif',
    'webp',
  ];
  static const List<String> supportedVideoTypes = ['mp4', 'mov', 'avi', 'mkv'];
  static const List<String> supportedAudioTypes = ['mp3', 'wav', 'm4a', 'ogg'];
  static const List<String> supportedDocumentTypes = [
    'pdf',
    'doc',
    'docx',
    'txt',
    'rtf',
  ];

  // Geofencing
  static const double defaultRadiusKm = 5.0;
  static const double maxRadiusKm = 50.0;

  // Rate Limiting
  static const int maxOtpAttempts = 3;
  static const int otpCooldownMinutes = 5;
  static const int maxMessagesPerMinute = 30;

  // Call Configuration
  static const int maxCallDurationMinutes = 60;
  static const int maxGroupCallParticipants = 8;

  // Notification Channels
  static const String messagesChannel = 'messages';
  static const String callsChannel = 'calls';
  static const String groupsChannel = 'groups';
  static const String systemChannel = 'system';

  // UI Constants
  static const double borderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 16.0;
  static const EdgeInsets defaultPadding = EdgeInsets.all(16.0);
  static const EdgeInsets smallPadding = EdgeInsets.all(8.0);
  static const EdgeInsets largePadding = EdgeInsets.all(24.0);
}
