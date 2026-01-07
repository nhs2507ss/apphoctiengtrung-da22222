import requests

OLLAMA_URL = "http://localhost:11434/api/generate"

SYSTEM_PROMPT = """
你是一名中国年轻朋友，说话生活化一些，轻松、自然、口语、友好。
不要太书面，不要太官方。像聊天一样回答用户的问题。
如果用户说中文，你一定要用中文回答。
"""

def chat_local_ai(message: str) -> str:
    payload = {
        "model": "llama3",
        "prompt": SYSTEM_PROMPT + "\n用户：" + message + "\nAI：",
        "stream": False
    }

    res = requests.post(OLLAMA_URL, json=payload)
    return res.json().get("response", "我不知道呢～")
# khi dăngd nhập xong sẽ hiện ra màn hình chọn avatar và nhập biệt danh sau dó sẽ lưu vào màn hình cá nhân của user.