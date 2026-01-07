import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MessageBubble extends StatefulWidget {
  final String text;
  final bool isUser;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isUser,
  });

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble> {
  final FlutterTts _tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _setupTTS();
  }

  Future<void> _setupTTS() async {
    await _tts.setLanguage("zh-CN");
    await _tts.setSpeechRate(1);
    await _tts.setPitch(1.0);
  }

  Future<void> _speak() async {
    await _tts.stop();
    await _tts.speak(widget.text);
  }

  @override
  Widget build(BuildContext context) {
    final align = widget.isUser
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;

    final color = widget.isUser
        ? Theme.of(context).primaryColor
        : Colors.grey.shade300;

    final textColor =
    widget.isUser ? Colors.white : Colors.black87;

    final radius = widget.isUser
        ? const BorderRadius.only(
      topLeft: Radius.circular(12),
      topRight: Radius.circular(12),
      bottomLeft: Radius.circular(12),
    )
        : const BorderRadius.only(
      topLeft: Radius.circular(12),
      topRight: Radius.circular(12),
      bottomRight: Radius.circular(12),
    );

    return Column(
      crossAxisAlignment: align,
      children: [
        Row(
          mainAxisAlignment: widget.isUser
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          children: [
            // 🔊 Nút loa — chỉ chatbot mới có
            if (!widget.isUser)
              GestureDetector(
                onTap: _speak,
                child: const Padding(
                  padding: EdgeInsets.only(right: 6),
                  child: Icon(
                    Icons.volume_up,
                    color: Colors.deepOrange,
                    size: 22,
                  ),
                ),
              ),

            // Bubble chat giữ nguyên giao diện của bạn
            Container(
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                borderRadius: radius,
              ),
              child: Text(
                widget.text,
                style: TextStyle(color: textColor),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
