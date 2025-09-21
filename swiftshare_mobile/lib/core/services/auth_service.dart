import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _authEnabledKey = 'auth_enabled';
  static const String _tokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';
  
  final SharedPreferences _prefs;
  
  AuthService(this._prefs);
  
  // Auth state
  bool get isAuthEnabled => _prefs.getBool(_authEnabledKey) ?? false;
  String? get token => isAuthEnabled ? (_prefs.getString(_tokenKey) ?? 'Bearer demo-token') : null;
  String get userId => _prefs.getString(_userIdKey) ?? 'anonymous';
  
  // Public getters for DioClient
  String? getToken() => token;
  String? getUserId() => userId;
  
  // Settings
  Future<void> setAuthEnabled(bool enabled) async {
    await _prefs.setBool(_authEnabledKey, enabled);
  }
  
  Future<void> setToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }
  
  Future<void> setUserId(String userId) async {
    await _prefs.setString(_userIdKey, userId);
  }
  
  Future<void> clearAuth() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_userIdKey);
  }
}

// Provider
final authServiceProvider = Provider<AuthService>((ref) {
  throw UnimplementedError('AuthService must be overridden');
});

// Initialize provider
final authServiceInitProvider = FutureProvider<AuthService>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return AuthService(prefs);
});