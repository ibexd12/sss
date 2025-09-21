import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsState {
  final bool isDarkMode;
  final bool notificationsEnabled;
  final bool soundEffectsEnabled;
  final bool autoSyncEnabled;
  final String videoQuality;

  const SettingsState({
    this.isDarkMode = false,
    this.notificationsEnabled = true,
    this.soundEffectsEnabled = true,
    this.autoSyncEnabled = true,
    this.videoQuality = 'Auto',
  });

  SettingsState copyWith({
    bool? isDarkMode,
    bool? notificationsEnabled,
    bool? soundEffectsEnabled,
    bool? autoSyncEnabled,
    String? videoQuality,
  }) {
    return SettingsState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      soundEffectsEnabled: soundEffectsEnabled ?? this.soundEffectsEnabled,
      autoSyncEnabled: autoSyncEnabled ?? this.autoSyncEnabled,
      videoQuality: videoQuality ?? this.videoQuality,
    );
  }
}

class SettingsController extends StateNotifier<SettingsState> {
  final SharedPreferences _prefs;

  SettingsController(this._prefs) : super(const SettingsState()) {
    _loadSettings();
  }

  void _loadSettings() {
    state = SettingsState(
      isDarkMode: _prefs.getBool('isDarkMode') ?? false,
      notificationsEnabled: _prefs.getBool('notificationsEnabled') ?? true,
      soundEffectsEnabled: _prefs.getBool('soundEffectsEnabled') ?? true,
      autoSyncEnabled: _prefs.getBool('autoSyncEnabled') ?? true,
      videoQuality: _prefs.getString('videoQuality') ?? 'Auto',
    );
  }

  Future<void> toggleDarkMode() async {
    await _prefs.setBool('isDarkMode', !state.isDarkMode);
    state = state.copyWith(isDarkMode: !state.isDarkMode);
  }

  Future<void> toggleNotifications() async {
    await _prefs.setBool('notificationsEnabled', !state.notificationsEnabled);
    state = state.copyWith(notificationsEnabled: !state.notificationsEnabled);
  }

  Future<void> toggleSoundEffects() async {
    await _prefs.setBool('soundEffectsEnabled', !state.soundEffectsEnabled);
    state = state.copyWith(soundEffectsEnabled: !state.soundEffectsEnabled);
  }

  Future<void> toggleAutoSync() async {
    await _prefs.setBool('autoSyncEnabled', !state.autoSyncEnabled);
    state = state.copyWith(autoSyncEnabled: !state.autoSyncEnabled);
  }

  Future<void> setVideoQuality(String quality) async {
    await _prefs.setString('videoQuality', quality);
    state = state.copyWith(videoQuality: quality);
  }

  Future<void> signOut() async {
    // Clear all settings
    await _prefs.clear();
    state = const SettingsState();
  }
}

final settingsControllerProvider = StateNotifierProvider<SettingsController, SettingsState>((ref) {
  throw UnimplementedError('SettingsController must be overridden');
});

final settingsControllerInitProvider = FutureProvider<SettingsController>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return SettingsController(prefs);
});
