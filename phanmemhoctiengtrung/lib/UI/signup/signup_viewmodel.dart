import 'package:flutter/material.dart';
import '../../data/repository/auth_repository.dart';
import '../../data/local/auth_local_storage.dart';
import '../home/main_screen.dart';

class SignupViewModel {
  final _authRepo = AuthRepository();
  final _local = AuthLocalStorage();

  Future<void> signup(
      BuildContext context,
      String email,
      String password,
      ) async {
    final data = await _authRepo.signup(email, password);

    if (data["success"] == true) {
      // lấy data từ API
      final String emailFromApi = data["email"];
      final String token = data["token"];
      final int userId = data["user_id"];

      // ✅ Lưu email + token + userId
      await _local.saveUser(
        email: emailFromApi,
        token: token,
        userId: userId,
      );

      // Sau khi đăng ký xong → cho vào MainScreen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    } else {
      final msg = data["message"] ?? "Đăng ký thất bại!";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
    }
  }
}
