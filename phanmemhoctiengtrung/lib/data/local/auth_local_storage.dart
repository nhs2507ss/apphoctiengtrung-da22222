// lib/data/local/auth_local_storage.dart
import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalStorage {
  static const String _keyEmail = "user_email";
  static const String _keyToken = "user_token";
  static const String _keyUserId = "user_id";

  // 🔥 NEW: lưu avatar + nickname
  static const String _keyNickname = "user_nickname";
  static const String _keyAvatar = "user_avatar";

  /// Lưu email + token + userId khi đăng nhập/đăng ký
  Future<void> saveUser({
    required String email,
    required String token,
    required int userId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyEmail, email);
    await prefs.setString(_keyToken, token);
    await prefs.setInt(_keyUserId, userId);
  }

  /// Lưu profile (avatar + nickname)
  Future<void> saveUserProfile({
    required String nickname,
    required String avatarPath,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyNickname, nickname);
    await prefs.setString(_keyAvatar, avatarPath);
  }

  /// Lấy nickname
  Future<String?> getNickname() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyNickname);
  }

  /// Lấy avatar
  Future<String?> getAvatar() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyAvatar);
  }

  /// Lấy email
  Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyEmail);
  }

  /// Lấy token
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyToken);
  }

  /// Lấy userId (nguoiDungID trong DB)
  Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUserId);
  }

  /// Kiểm tra user đã đăng nhập chưa
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyToken) != null;
  }

  /// Xoá toàn bộ dữ liệu user
  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyEmail);
    await prefs.remove(_keyToken);
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyNickname);
    await prefs.remove(_keyAvatar);
  }
}
