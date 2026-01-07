//api_service.dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class ApiService {
  // ⚠️ Sửa URL này theo backend của bạn
  static const String baseUrl = "http://10.0.2.2:8000";

  // ==========================
  // 1) API ChatBot
  // ==========================
  Future<String> sendMessage(String message) async {
    final url = Uri.parse("$baseUrl/chat");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"user_message": message}),
    );

    final data = jsonDecode(res.body);
    return data["reply"] ?? "";
  }

  // ==========================
  // 2) API luyện nói
  // ==========================
  static Future<Map<String, dynamic>> evaluateSpeaking({
    required File audioFile,
    required String expectedText,
  }) async {
    final uri = Uri.parse("$baseUrl/speaking/evaluate");

    final request = http.MultipartRequest("POST", uri);

    request.fields["expected_text"] = expectedText;

    request.files.add(
      await http.MultipartFile.fromPath(
        "audio",
        audioFile.path,
        contentType: MediaType("audio", "wav"),
      ),
    );

    final streamed = await request.send();
    final response = await http.Response.fromStream(streamed);

    return jsonDecode(response.body);
  }
}
