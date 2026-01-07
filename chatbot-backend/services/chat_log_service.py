# services/chat_log_service.py
from typing import Optional
from utils.db import get_connection

def save_chat_history(
    user_id: int,
    user_message: str,
    ai_reply: str,
) -> None:
    """
    Lưu 1 dòng lịch sử chat vào bảng ChatHistory.
    Giả sử bảng có cấu trúc:
        ChatHistory(chatID, userID, userMessage, aiReply, createdAt)
    """
    conn = get_connection()
    try:
        with conn.cursor() as cur:
            sql = """
                INSERT INTO ChatHistory (userID, userMessage, aiReply)
                VALUES (%s, %s, %s)
            """
            cur.execute(sql, (user_id, user_message, ai_reply))
        conn.commit()
    finally:
        conn.close()
