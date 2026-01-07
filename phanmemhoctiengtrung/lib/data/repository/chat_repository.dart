import '../../services/api_service.dart';

class ChatRepository {
  final ApiService _api = ApiService();

  Future<String> sendMessage(String message, {String? sessionId}) async {
    final reply = await _api.sendMessage(message);
    return reply;
  }
}
