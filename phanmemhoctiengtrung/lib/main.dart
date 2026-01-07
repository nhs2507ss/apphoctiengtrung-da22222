import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'UI/login/login_screen.dart';
import 'UI/signup/sign_up_screen.dart';
import 'UI/home/main_screen.dart';
import 'UI/chat/chat_screen.dart';
import 'UI/speaking/speaking_screen.dart';
import 'UI/speaking/speaking_topic_screen.dart';
import 'UI/Profile/choose_avatar_screen.dart';   // 🆕 thêm màn chọn avatar

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  // 🔥 Kiểm tra đăng nhập
  final hasToken = prefs.getString('user_token') != null;

  // 🔥 Kiểm tra đã chọn avatar + nickname chưa
  final hasAvatar = prefs.getString('user_avatar') != null;
  final hasNickname = prefs.getString('user_nickname') != null;

  final isProfileDone = hasAvatar && hasNickname;

  runApp(
    MyApp(
      isLoggedIn: hasToken,
      isProfileDone: isProfileDone,
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final bool isProfileDone;

  const MyApp({
    super.key,
    required this.isLoggedIn,
    required this.isProfileDone,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Học tiếng Trung",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepOrange,
      ),

      // ⭐ Điều hướng ban đầu
      initialRoute: _getInitialRoute(),

      routes: {
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const SignUpScreen(),
        '/main': (_) => const MainScreen(),
        '/chat': (_) => const ChatScreen(),
        '/speaking': (_) => const SpeakingTopicScreen(),
        '/speaking_topics': (_) => const SpeakingTopicScreen(),
        '/choose_avatar': (_) => const ChooseAvatarScreen(), // 🆕
      },
    );
  }

  // 🎯 Hàm chọn màn hình đầu tiên
  String _getInitialRoute() {
    if (!isLoggedIn) return '/login';

    if (!isProfileDone) return '/choose_avatar';

    return '/main';
  }
}
