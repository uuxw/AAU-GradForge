from fastapi import APIRouter, Depends

from ..dependencies import require_role
from ..models import User

router = APIRouter(
    prefix="/rbac-test",
    tags=["RBAC Test"]
)


@router.get("/student")
def student_test(
    current_user: User = Depends(require_role("student"))
):
    return {"message": "Student access granted"}


@router.get("/professor")
def professor_test(
    current_user: User = Depends(require_role("professor"))
):
    return {"message": "Professor access granted"}