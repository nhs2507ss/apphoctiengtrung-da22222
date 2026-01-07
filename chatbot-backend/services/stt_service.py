import whisper
import os
import subprocess
import tempfile

model = whisper.load_model("base")

def speech_to_text(audio_path: str) -> str:
    print("\n===== WHISPER DEBUG =====")
    print(">> File nhận được:", audio_path)
    print(">> Kích thước file:", os.path.getsize(audio_path), "bytes")

    # Tạo file WAV chuẩn cho Whisper
    tmp_wav = tempfile.NamedTemporaryFile(delete=False, suffix=".wav").name

    # Convert với ffmpeg (bắt buộc)
    cmd = [
        "ffmpeg", "-y",
        "-i", audio_path,
        "-ar", "16000",
        "-ac", "1",
        "-c:a", "pcm_s16le",
        tmp_wav
    ]
    subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)

    print(">> File sau convert:", tmp_wav)
    print(">> Size new file:", os.path.getsize(tmp_wav), "bytes")

    result = model.transcribe(tmp_wav, language="zh", fp16=False)

    print(">> RAW RESULT:", result)

    text = result.get("text", "").strip()

    os.remove(tmp_wav)
    return text
