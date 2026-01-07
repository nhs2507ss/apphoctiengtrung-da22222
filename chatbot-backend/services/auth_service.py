# services/auth_service.py
from typing import Optional
from utils.db import get_connection
from utils.security import hash_password, verify_password


def create_user(
    email: str,
    password: str,
    ho_ten: Optional[str] = None,
    vai_tro: str = "user",
) -> int:
    """
    Tạo user mới trong bảng nguoidung và trả về nguoiDungID
    """
    conn = get_connection()
    try:
        with conn.cursor() as cur:
            sql = """
                INSERT INTO nguoidung (hoTen, email, matKhau, vaiTro)
                VALUES (%s, %s, %s, %s)
            """
            cur.execute(sql, (ho_ten, email, hash_password(password), vai_tro))
            user_id = cur.lastrowid
        conn.commit()
        return user_id
    finally:
        conn.close()


def get_user_by_email(email: str) -> Optional[dict]:
    """
    Lấy thông tin user theo email
    """
    conn = get_connection()
    try:
        with conn.cursor() as cur:
            sql = "SELECT * FROM nguoidung WHERE email = %s"
            cur.execute(sql, (email,))
            row = cur.fetchone()
            return row
    finally:
        conn.close()


def check_user_credentials(email: str, password: str) -> Optional[dict]:
    """
    Kiểm tra email + password, đúng thì trả về row user, sai trả về None
    """
    user = get_user_by_email(email)
    if not user:
        return None

    hashed = user["matKhau"]
    if not verify_password(password, hashed):
        return None

    return user
