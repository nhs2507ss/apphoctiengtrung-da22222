from fastapi import APIRouter, UploadFile, File, Form
import tempfile
import os
from services.stt_service import speech_to_text
from services.scoring_service import score_text

router = APIRouter()

@router.post("/evaluate")
async def evaluate_pronunciation(
    audio: UploadFile = File(...),
    expected_text: str = Form(...)
):
    tmp = tempfile.NamedTemporaryFile(delete=False, suffix=".wav")
    tmp.write(await audio.read())
    tmp.close()

    try:
        recognized = speech_to_text(tmp.name)
        score, feedback = score_text(recognized, expected_text)
        return {
            "recognized": recognized,
            "score": score,
            "feedback": feedback
        }
    finally:
        os.remove(tmp.name)
