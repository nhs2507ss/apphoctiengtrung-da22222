
// lib/data/repository/speaking_repository.dart
// import 'dart:typed_data';
// import '../source/api_service.dart';
//
// class SpeakingRepository {
//   final ApiService _api = ApiService();
//
//   // If backend accepts base64 in JSON, use post; if multipart, use postMultipart.
//   Future<Map<String, dynamic>> evaluatePronunciationMultipart(Uint8List audioBytes, String topic) async {
//     // example using multipart
//     final res = await _api.postMultipart('evaluate', audioBytes, 'speech.wav', {'topic': topic});
//     return res as Map<String, dynamic>;
//   }
//
//   Future<Map<String, dynamic>> evaluatePronunciationBase64(String base64Audio, String topic) async {
//     final res = await _api.post('evaluate', {'audio_base64': base64Audio, 'topic': topic});
//     return res as Map<String, dynamic>;
//   }
// }
class SpeakingRepository {
  Future<Map<String, dynamic>> evaluatePronunciationBase64(String base64Audio, String topic) async {
    await Future.delayed(const Duration(seconds: 2)); // mô phỏng API
    return {
      'score': (70 + (30 * (topic.length % 3))).toDouble(), // điểm ngẫu nhiên
      'detail': 'Phát âm khá tốt, cần cải thiện độ rõ ở vài âm tiết.'
    };
  }
}
