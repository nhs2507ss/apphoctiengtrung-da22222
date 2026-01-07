# routers/chat_router.py

from fastapi import APIRouter
from pydantic import BaseModel
from services.chat_service import chat_reply

router = APIRouter()

# Request body gửi từ frontend
class ChatRequest(BaseModel):
    user_message: str         # câu user nhập
    user_id: int | None = None  # có thể để None, sau này có login thì truyền vào

# (tuỳ chọn) response model cho đẹp
class ChatResponse(BaseModel):
    reply: str

@router.post("/chat", response_model=ChatResponse)
async def chat_api(req: ChatRequest):
    # truyền cả message + user_id xuống service để nó tự lưu DB
    reply = chat_reply(req.user_message, req.user_id)
    return {"reply": reply}
