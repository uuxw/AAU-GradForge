from getpass import getpass

from pydantic import ValidationError
from sqlalchemy import select
from sqlalchemy.exc import IntegrityError

from app.database import SessionLocal
from app.models import User
from app.schemas import UserCreate
from app.security import hash_password


def main() -> int:
    print("Create Professor Account")

    full_name = input("Full name: ").strip()
    email = input("Email: ").strip()
    password = getpass("Password: ")

    if not full_name:
        print("Full name is required.")
        return 1

    try:
        data = UserCreate(
            full_name=full_name,
            email=email,
            password=password
        )

    except ValidationError:
        print(
            "Invalid input. Enter a valid email and a password "
            "of at least 8 characters and at most 72 bytes."
        )
        return 1

    email = str(data.email).lower()

    with SessionLocal() as db:
        existing_user = db.scalar(
            select(User).where(User.email == email)
        )

        if existing_user:
            print("Email already registered.")
            return 1

        professor = User(
            full_name=data.full_name,
            email=email,
            password_hash=hash_password(data.password),
            role="professor"
        )

        try:
            db.add(professor)
            db.commit()

        except IntegrityError:
            db.rollback()
            print("Email already registered.")
            return 1

    print("Professor account created successfully.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())