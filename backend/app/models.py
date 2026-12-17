from datetime import datetime

from sqlalchemy import Integer, Text, DateTime, CheckConstraint, text
from sqlalchemy.orm import Mapped, mapped_column

from .database import Base


class User(Base):
    __tablename__ = "users"

    __table_args__ = (
        CheckConstraint("role IN ('student', 'professor')"),
        {"schema": "public"}
    )

    id: Mapped[int] = mapped_column(
        Integer, primary_key=True, autoincrement=True
    )

    full_name: Mapped[str | None] = mapped_column(
        Text, nullable=True
    )

    email: Mapped[str] = mapped_column(
        Text, nullable=False, unique=True
    )

    password_hash: Mapped[str] = mapped_column(
        Text, nullable=False
    )

    role: Mapped[str] = mapped_column(
        Text, nullable=False
    )

    specialization: Mapped[str | None] = mapped_column(
        Text, nullable=True
    )

    interests: Mapped[str | None] = mapped_column(
        Text, nullable=True
    )

    created_at: Mapped[datetime | None] = mapped_column(
        DateTime(timezone=False),
        nullable=True,
        server_default=text("NOW()")
    )