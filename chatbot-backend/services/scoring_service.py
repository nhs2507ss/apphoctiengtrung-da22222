# services/scoring_service.py

from difflib import SequenceMatcher

def score_text(recognized: str, expected: str):
    """
    Chấm điểm dựa trên độ tương đồng giữa câu mẫu và câu người học đọc
    """
    ratio = SequenceMatcher(None, recognized, expected).ratio()
    score = round(ratio * 100, 2)

    if score > 90:
        fb = "Phát âm rất tốt!"
    elif score > 75:
        fb = "Phát âm khá ổn, cần luyện thêm chút."
    else:
        fb = "Cần luyện tập thêm để cải thiện phát âm."

    return score, fb
