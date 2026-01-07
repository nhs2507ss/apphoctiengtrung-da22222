# services/chat_service.py
from services.local_ai_service import chat_local_ai
from services.chat_log_service import save_chat_history

def chat_reply(message: str, user_id: int | None = None) -> str:
    # 1. Gọi LLaMA / Ollama
    reply = chat_local_ai(message)

    # 2. Lưu lịch sử chat vào DB
    save_chat_history(
        user_message=message,
        ai_reply=reply,
        source="chat",
        user_id=user_id
    )

    # 3. Trả kết quả cho API
    return reply
