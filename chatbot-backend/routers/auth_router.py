# routers/auth_router.py
from fastapi import APIRouter, HTTPException, status
from models.user_model import UserCreate, UserLogin, Token
from services.auth_service import create_user, get_user_by_email, check_user_credentials
from utils.jwt_utils import create_access_token


router = APIRouter(prefix="/auth", tags=["auth"])

@router.post("/signup", response_model=Token)
def signup(user: UserCreate):
    # check trùng email
    if get_user_by_email(user.email):
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Email đã tồn tại"
        )

    user_id = create_user(
        email=user.email,
        password=user.password,
        ho_ten=user.ho_ten,
        vai_tro="user"
    )

    token = create_access_token({"sub": str(user_id)})
    return {"access_token": token, "token_type": "bearer", "user_id": user_id}


@router.post("/login", response_model=Token)
def login(data: UserLogin):
    user = check_user_credentials(data.email, data.password)
    if not user:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Sai email hoặc mật khẩu"
        )

    user_id = user["nguoiDungID"]
    token = create_access_token({"sub": str(user_id)})
    return {"access_token": token, "token_type": "bearer", "user_id": user_id}
