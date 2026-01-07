// lib/UI/login/login_viewmodel.dart
import 'package:flutter/material.dart';
import '../../data/repository/auth_repository.dart';
import '../../data/local/auth_local_storage.dart';
import '../home/main_screen.dart';
import '../Profile/choose_avatar_screen.dart';

class LoginViewModel {
  final _authRepo = AuthRepository();
  final _local = AuthLocalStorage();

  Future<void> login(BuildContext context, String email, String password) async {
    final data = await _authRepo.login(email, password);

    if (data["success"] == true) {
      // Lấy dữ liệu từ API
      final String emailFromApi = data["email"];
      final String token = data["token"];
      final int userId = data["user_id"];

      // ✅ Lưu email + token + userId sau khi đăng nhập
      await _local.saveUser(
        email: emailFromApi,
        token: token,
        userId: userId,
      );

      // Kiểm tra xem user đã chọn avatar + nickname chưa
      final avatar = await _local.getAvatar();
      final nickname = await _local.getNickname();

      if (avatar == null || nickname == null) {
        // ➜ Nếu chưa có avatar hoặc nickname → bắt buộc chọn avatar
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ChooseAvatarScreen()),
        );
      } else {
        // ➜ Nếu có rồi → vào MainScreen luôn
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      }
    } else {
      // Hiển thị message từ backend (nếu có), fallback về message mặc định
      final msg = data["message"] ?? "Sai tài khoản hoặc mật khẩu";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
    }
  }
}
