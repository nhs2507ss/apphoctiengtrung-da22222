// lib/data/model/message.dart
class Message {
  final String text;
  final bool fromUser;
  final DateTime timestamp;

  Message({required this.text, required this.fromUser, DateTime? timestamp})
      : timestamp = timestamp ?? DateTime.now();
}
