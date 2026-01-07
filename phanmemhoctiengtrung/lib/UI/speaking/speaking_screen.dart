// lib/UI/speaking/speaking_screen.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../data/repository/speaking_data.dart';
import '../../services/api_service.dart';

class SpeakingScreen extends StatefulWidget {
  final String topic;

  const SpeakingScreen({super.key, required this.topic});

  @override
  State<SpeakingScreen> createState() => _SpeakingScreenState();
}

class _SpeakingScreenState extends State<SpeakingScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final AudioRecorder recorder = AudioRecorder();

  int? recordingIndex;
  String recordedFilePath = "";

  @override
  void initState() {
    super.initState();
    requestMicPerm();
    _initTTS();
  }

  Future<void> _initTTS() async {
    await flutterTts.setLanguage("zh-CN");
    await flutterTts.setSpeechRate(0.55);
    await flutterTts.setPitch(1.0);
  }

  Future<void> requestMicPerm() async {
    var status = await Permission.microphone.request();
    if (status.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng cấp quyền Micro!")),
      );
    }
  }

  Future<void> startRecording(int index) async {
    final hasPermission = await recorder.hasPermission();
    if (!hasPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Bạn chưa cấp quyền ghi âm!")),
      );
      return;
    }

    final dir = await getTemporaryDirectory();
    final filePath =
        '${dir.path}/speak_${DateTime.now().millisecondsSinceEpoch}.wav';

    await recorder.start(
      RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      ),
      path: filePath,
    );

    setState(() {
      recordingIndex = index;
      recordedFilePath = filePath;
    });
  }

  Future<void> stopRecording() async {
    await recorder.stop();

    setState(() {
      recordingIndex = null;
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    recorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFF5E57);
    final sentences = speakingTopics[widget.topic] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      body: Column(
        children: [
          // 🔴 HEADER ĐỎ
          Container(
            padding: const EdgeInsets.fromLTRB(8, 48, 16, 16),
            width: double.infinity,
            decoration: const BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(26),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Luyện nói – ${widget.topic}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${sentences.length} câu',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 📄 DANH SÁCH CÂU
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              itemCount: sentences.length,
              itemBuilder: (context, index) {
                final s = sentences[index];
                final isRecording = (recordingIndex == index);

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // CHỮ TRUNG + LOA
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              s["zh"]!,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.volume_up,
                                color: primaryColor, size: 26),
                            onPressed: () async {
                              await flutterTts.speak(s["zh"]!);
                            },
                          )
                        ],
                      ),

                      const SizedBox(height: 6),
                      Text(
                        s["pinyin"]!,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        s["vi"]!,
                        style:
                        const TextStyle(fontSize: 15, color: Colors.black87),
                      ),

                      const SizedBox(height: 14),

                      // 🔘 HÀNG NÚT: NGHE + GHI ÂM
                      Row(
                        children: [
                          // NÚT NGHE
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.volume_up_rounded,
                                  size: 18),
                              label: const Text("Nghe"),
                              style: OutlinedButton.styleFrom(
                                padding:
                                const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                              ),
                              onPressed: () {
                                flutterTts.speak(s["zh"]!);
                              },
                            ),
                          ),
                          const SizedBox(width: 10),

                          // NÚT GHI ÂM
                          Expanded(
                            child: ElevatedButton.icon(
                              icon: Icon(
                                isRecording ? Icons.stop : Icons.mic,
                                size: 18,
                                color: Colors.white,
                              ),
                              label: Text(
                                isRecording ? "Dừng" : "Ghi âm",
                                style: const TextStyle(color: Colors.white),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isRecording
                                    ? Colors.red
                                    : primaryColor,
                                padding:
                                const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                              ),
                              onPressed: () async {
                                // Nếu đang ghi → dừng + chấm điểm
                                if (isRecording) {
                                  await stopRecording();

                                  if (recordedFilePath.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "Không tìm thấy file ghi âm!")),
                                    );
                                    return;
                                  }

                                  final audio = File(recordedFilePath);

                                  final result =
                                  await ApiService.evaluateSpeaking(
                                    audioFile: audio,
                                    expectedText: s["zh"]!,
                                  );

                                  showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: const Text("Kết quả"),
                                      content: Text(
                                        "Bạn đọc: ${result["recognized"]}\n"
                                            "Điểm: ${result["score"]}\n"
                                            "Nhận xét: ${result["feedback"]}",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text("OK"),
                                        )
                                      ],
                                    ),
                                  );

                                  return;
                                }

                                // Nếu chưa ghi → bắt đầu
                                if (recordingIndex != null) {
                                  await stopRecording();
                                }

                                await startRecording(index);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
