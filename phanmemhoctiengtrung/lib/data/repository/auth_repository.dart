import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  // 🖥️ Đổi lại IP nếu bạn test trên máy thật
  // - Emulator Android: 10.0.2.2
  // - Chrome / web: localhost
  final String baseUrl = 'http://10.0.2.2:8000';

  /// ----------------------------
  /// ĐĂNG KÝ → gọi API backend
  /// ----------------------------
  Future<Map<String, dynamic>> signup(String email, String password) async {
    try {
      final url = Uri.parse('$baseUrl/auth/signup');

      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          // nếu backend có ho_ten thì sau này truyền thêm
          // 'ho_ten': hoTen,
        }),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        // Backend trả: access_token, token_type, user_id
        final token = data['access_token'];
        final userId = data['user_id'];

        print("✅ Đăng ký thành công: $email (user_id = $userId)");

        return {
          "success": true,
          "email": email,
          "token": token,
          "user_id": userId,
        };
      } else {
        print("❌ Đăng ký thất bại: ${res.statusCode} - ${res.body}");
        return {
          "success": false,
          "message": "Đăng ký thất bại (${res.statusCode})",
        };
      }
    } catch (e) {
      print("❌ Lỗi kết nối khi đăng ký: $e");
      return {
        "success": false,
        "message": "Lỗi kết nối: $e",
      };
    }
  }

  /// ----------------------------
  /// ĐĂNG NHẬP → gọi API backend
  /// ----------------------------
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final url = Uri.parse('$baseUrl/auth/login');

      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        final token = data['access_token'];
        final userId = data['user_id'];

        print("✅ Đăng nhập thành công: $email (user_id = $userId)");

        return {
          "success": true,
          "email": email,
          "token": token,
          "user_id": userId,
        };
      } else {
        print("❌ Sai tài khoản hoặc mật khẩu: ${res.statusCode} - ${res.body}");
        return {
          "success": false,
          "message": "Sai tài khoản hoặc mật khẩu",
        };
      }
    } catch (e) {
      print("❌ Lỗi kết nối khi đăng nhập: $e");
      return {
        "success": false,
        "message": "Lỗi kết nối: $e",
      };
    }
  }

  /// ----------------------------
  /// ĐĂNG XUẤT
  /// (xoá token local cho auto login)
  /// ----------------------------
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    // dùng cùng key với AuthLocalStorage: user_token
    await prefs.remove('user_token');
    print("🚪 Đã đăng xuất");
  }

  /// ----------------------------
  /// KIỂM TRA AUTO LOGIN
  /// ----------------------------
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    // kiểm tra tồn tại token
    return prefs.getString('user_token') != null;
  }
}
