# models/user_model.py
from typing import Optional
from pydantic import BaseModel, EmailStr


class UserBase(BaseModel):
    email: EmailStr


class UserCreate(UserBase):
    """
    Dùng khi đăng ký tài khoản mới
    """
    password: str
    full_name: Optional[str] = None  # nếu bạn có cột hoTen thì map từ đây


class UserLogin(UserBase):
    """
    Dùng khi đăng nhập
    """
    password: str


class Token(BaseModel):
    """
    Payload trả về sau khi login/signup thành công
    """
    access_token: str
    token_type: str = "bearer"
    user_id: int
