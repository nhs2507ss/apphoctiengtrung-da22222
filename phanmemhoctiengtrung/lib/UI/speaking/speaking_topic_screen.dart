// lib/UI/speaking/speaking_topic_screen.dart

import 'package:flutter/material.dart';
import 'speaking_screen.dart';

class SpeakingTopicScreen extends StatelessWidget {
  const SpeakingTopicScreen({super.key});

  final List<String> topics = const [
    'Giới thiệu bản thân',
    'Du lịch',
    'Ăn uống',
    'Học tập',
    'Gia đình',
    'Mua sắm',
    'Sức khỏe',
    'Công việc',
    'Bạn bè',
    'Thời tiết',
    'Thời gian biểu',
    'Phương tiện giao thông',
    'Công nghệ',
    'Thể thao',
    'Thú cưng',
  ];

  @override
  Widget build(BuildContext context) {
    final List<Color> iconColors = [
      const Color(0xFF377DFF),
      const Color(0xFF9B51E0),
      const Color(0xFFFF8A3C),
      const Color(0xFF27AE60),
      const Color(0xFFE91E63),
    ];

    final List<IconData> icons = [
      Icons.person,
      Icons.flight_takeoff,
      Icons.restaurant,
      Icons.menu_book,
      Icons.home,
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Luyện nói theo chủ đề",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Chọn một chủ đề để bắt đầu luyện tập',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: topics.length,
                itemBuilder: (context, index) {
                  final color = iconColors[index % iconColors.length];
                  final icon = icons[index % icons.length];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SpeakingScreen(topic: topics[index]),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(icon, color: color),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                topics[index],
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
