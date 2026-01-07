# utils/security.py
from passlib.context import CryptContext

# Dùng bcrypt để hash mật khẩu
pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

def hash_password(password: str) -> str:
    """
    Nhận mật khẩu plain text, trả về chuỗi đã hash
    """
    return pwd_context.hash(password)

def verify_password(plain_password: str, hashed_password: str) -> bool:
    """
    Kiểm tra mật khẩu người dùng nhập có khớp với hash trong DB không
    """
    return pwd_context.verify(plain_password, hashed_password)
