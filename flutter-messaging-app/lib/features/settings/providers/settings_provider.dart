import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/storage/secure_storage.dart';
import '../../chat/repositories/message_storage.dart';
import '../../chat/providers/chat_provider.dart';

class SettingsNotifier extends StateNotifier<AsyncValue<SettingsData>> {
  final MessageStorage _storage;

  SettingsNotifier(this._storage) : super(const AsyncValue.loading());

  Future<void> loadSettings() async {
    state = const AsyncValue.loading();
    try {
      final settings = await _loadSettingsFromStorage();
      state = AsyncValue.data(settings);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<SettingsData> _loadSettingsFromStorage() async {
    final theme = await SecureStorage.readString('theme') ?? 'system';
    final language = await SecureStorage.readString('language') ?? 'en';
    final notificationsEnabled =
        await SecureStorage.readString('notifications_enabled') ?? 'true';
    final soundEnabled =
        await SecureStorage.readString('sound_enabled') ?? 'true';
    final vibrationEnabled =
        await SecureStorage.readString('vibration_enabled') ?? 'true';
    final autoDownloadMedia =
        await SecureStorage.readString('auto_download_media') ?? 'wifi';
    final readReceiptsEnabled =
        await SecureStorage.readString('read_receipts_enabled') ?? 'true';
    final lastSeenEnabled =
        await SecureStorage.readString('last_seen_enabled') ?? 'true';
    final profilePhotoVisibility =
        await SecureStorage.readString('profile_photo_visibility') ?? 'friends';
    final dataUsage = await _storage.getChatStatistics();

    return SettingsData(
      theme: theme,
      language: language,
      notificationsEnabled: notificationsEnabled == 'true',
      soundEnabled: soundEnabled == 'true',
      vibrationEnabled: vibrationEnabled == 'true',
      autoDownloadMedia: autoDownloadMedia,
      readReceiptsEnabled: readReceiptsEnabled == 'true',
      lastSeenEnabled: lastSeenEnabled == 'true',
      profilePhotoVisibility: profilePhotoVisibility,
      dataUsage: dataUsage,
    );
  }

  Future<void> updateTheme(String theme) async {
    await SecureStorage.writeString('theme', theme);
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state = AsyncValue.data(currentSettings.copyWith(theme: theme));
  }

  Future<void> updateLanguage(String language) async {
    await SecureStorage.writeString('language', language);
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state = AsyncValue.data(currentSettings.copyWith(language: language));
  }

  Future<void> updateNotificationsEnabled(bool enabled) async {
    await SecureStorage.writeString(
        'notifications_enabled', enabled.toString());
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state = AsyncValue.data(
        currentSettings.copyWith(notificationsEnabled: enabled));
  }

  Future<void> updateSoundEnabled(bool enabled) async {
    await SecureStorage.writeString('sound_enabled', enabled.toString());
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state = AsyncValue.data(currentSettings.copyWith(soundEnabled: enabled));
  }

  Future<void> updateVibrationEnabled(bool enabled) async {
    await SecureStorage.writeString('vibration_enabled', enabled.toString());
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state =
        AsyncValue.data(currentSettings.copyWith(vibrationEnabled: enabled));
  }

  Future<void> updateAutoDownloadMedia(String mode) async {
    await SecureStorage.writeString('auto_download_media', mode);
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state = AsyncValue.data(currentSettings.copyWith(autoDownloadMedia: mode));
  }

  Future<void> updateReadReceiptsEnabled(bool enabled) async {
    await SecureStorage.writeString(
        'read_receipts_enabled', enabled.toString());
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state =
        AsyncValue.data(currentSettings.copyWith(readReceiptsEnabled: enabled));
  }

  Future<void> updateLastSeenEnabled(bool enabled) async {
    await SecureStorage.writeString('last_seen_enabled', enabled.toString());
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state = AsyncValue.data(currentSettings.copyWith(lastSeenEnabled: enabled));
  }

  Future<void> updateProfilePhotoVisibility(String visibility) async {
    await SecureStorage.writeString('profile_photo_visibility', visibility);
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state = AsyncValue.data(
        currentSettings.copyWith(profilePhotoVisibility: visibility));
  }

  Future<void> clearCache() async {
    await _storage.clearAllData();
    final currentSettings = state.value ?? await _loadSettingsFromStorage();
    state = AsyncValue.data(currentSettings.copyWith(
      dataUsage: <String, dynamic>{},
    ));
  }

  Future<void> exportData() async {
    final data = await _storage.exportData();
    // TODO: Implement file export
    print('Export data: ${data.keys}');
  }

  Future<void> deleteAccount() async {
    try {
      // Clear local data
      await _storage.clearAllData();
      await SecureStorage.deleteAll();

      // TODO: Call API to delete account
      state = AsyncValue.data(const SettingsData(
        theme: 'system',
        language: 'en',
        notificationsEnabled: true,
        soundEnabled: true,
        vibrationEnabled: true,
        autoDownloadMedia: 'wifi',
        readReceiptsEnabled: true,
        lastSeenEnabled: true,
        profilePhotoVisibility: 'friends',
        dataUsage: {},
      ));
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

class SettingsData {
  final String theme;
  final String language;
  final bool notificationsEnabled;
  final bool soundEnabled;
  final bool vibrationEnabled;
  final String autoDownloadMedia;
  final bool readReceiptsEnabled;
  final bool lastSeenEnabled;
  final String profilePhotoVisibility;
  final Map<String, dynamic> dataUsage;

  const SettingsData({
    required this.theme,
    required this.language,
    required this.notificationsEnabled,
    required this.soundEnabled,
    required this.vibrationEnabled,
    required this.autoDownloadMedia,
    required this.readReceiptsEnabled,
    required this.lastSeenEnabled,
    required this.profilePhotoVisibility,
    required this.dataUsage,
  });

  SettingsData copyWith({
    String? theme,
    String? language,
    bool? notificationsEnabled,
    bool? soundEnabled,
    bool? vibrationEnabled,
    String? autoDownloadMedia,
    bool? readReceiptsEnabled,
    bool? lastSeenEnabled,
    String? profilePhotoVisibility,
    Map<String, dynamic>? dataUsage,
  }) {
    return SettingsData(
      theme: theme ?? this.theme,
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      autoDownloadMedia: autoDownloadMedia ?? this.autoDownloadMedia,
      readReceiptsEnabled: readReceiptsEnabled ?? this.readReceiptsEnabled,
      lastSeenEnabled: lastSeenEnabled ?? this.lastSeenEnabled,
      profilePhotoVisibility:
          profilePhotoVisibility ?? this.profilePhotoVisibility,
      dataUsage: dataUsage ?? this.dataUsage,
    );
  }
}

// Providers
final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AsyncValue<SettingsData>>((ref) {
  return SettingsNotifier(ref.read(messageStorageProvider));
});
