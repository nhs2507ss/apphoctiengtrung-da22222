# server_app.py
import os
import sys

# 🔧 Đảm bảo thư mục project (chatbot-backend) nằm trong sys.path
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
if BASE_DIR not in sys.path:
    sys.path.insert(0, BASE_DIR)

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from routers.chat_router import router as chat_router
from routers.speak_router import router as speak_router
from routers.auth_router import router as auth_router  # 🔥 router auth (login/signup)

app = FastAPI()

# Cho phép Flutter kết nối
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Kết nối các router
app.include_router(chat_router)                     # /chat
app.include_router(speak_router, prefix="/speaking")  # /speaking/...
app.include_router(auth_router, prefix="/auth")       # /auth/signup, /auth/login, ...

@app.get("/")
def root():
    return {"message": "Backend is running!"}
#uvicorn server_app:app --reload --host 0.0.0.0 --port 8000