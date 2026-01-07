// lib/UI/chat/chat_screen.dart

import 'package:flutter/material.dart';
import '../../data/model/message.dart';
import '../../data/repository/chat_repository.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _txtCtrl = TextEditingController();
  final ChatRepository _repo = ChatRepository();
  final List<Message> _messages = [];
  bool _sending = false;

  // GỬI TIN NHẮN
  void _send() async {
    if (_txtCtrl.text.trim().isEmpty) return;

    final text = _txtCtrl.text.trim();

    setState(() {
      _messages.add(Message(text: text, fromUser: true));
      _sending = true;
      _txtCtrl.clear();
    });

    try {
      final reply = await _repo.sendMessage(text);

      setState(() {
        _messages.add(Message(text: reply, fromUser: false));
      });

    } catch (e) {
      setState(() {
        _messages.add(
          Message(text: 'Lỗi: ${e.toString()}', fromUser: false),
        );
      });
    } finally {
      setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFFF5E57);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      body: Column(
        children: [
          // ===========================================================
          // 🔴 HEADER
          // ===========================================================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(8, 48, 16, 16),
            decoration: const BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
            ),
            child: Row(
              children: const [
                BackButton(color: Colors.white),
                SizedBox(width: 6),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chatbot tiếng Trung',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Luôn sẵn sàng hỗ trợ bạn',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ===========================================================
          // DANH SÁCH TIN NHẮN
          // ===========================================================
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              itemCount: _messages.length,
              itemBuilder: (context, idx) {
                final msg = _messages[idx];

                return MessageBubble(
                  text: msg.text,
                  isUser: msg.fromUser,
                );
              },
            ),
          ),

          // ===========================================================
          // Ô NHẬP TIN NHẮN
          // ===========================================================
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, -1),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  // INPUT
                  Expanded(
                    child: TextField(
                      controller: _txtCtrl,
                      decoration: InputDecoration(
                        hintText: 'Nhập tin nhắn...',
                        filled: true,
                        fillColor: const Color(0xFFF1F1F1),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // BUTTON SEND
                  InkWell(
                    onTap: _sending ? null : _send,
                    borderRadius: BorderRadius.circular(40),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: _sending
                          ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                          : const Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
