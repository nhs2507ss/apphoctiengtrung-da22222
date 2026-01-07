# utils/db.py
import pymysql
from pymysql.cursors import DictCursor

# ⚠️ Sửa lại thông tin kết nối cho đúng với MySQL của bạn
DB_CONFIG = {
    "host": "127.0.0.1",           # hoặc "localhost"
    "port": 3306,                  # nếu bạn đổi port thì sửa lại
    "user": "root",                # tài khoản MySQL
    "password": "25072004",  # 🔥 sửa thành mật khẩu thật
    "database": "hethonghocngonngu",
    "charset": "utf8mb4",
    "cursorclass": DictCursor,     # trả về dict thay vì tuple
}


def get_connection():
    """
    Mỗi lần cần truy vấn DB, gọi hàm này để lấy connection mới.
    Ví dụ:
        conn = get_connection()
        with conn.cursor() as cur:
            cur.execute("SELECT 1")
    """
    return pymysql.connect(**DB_CONFIG)
