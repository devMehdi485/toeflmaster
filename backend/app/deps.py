"""Shared FastAPI dependencies."""

import secrets
from datetime import UTC, datetime
from typing import Annotated

from fastapi import Depends, Header, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy.ext.asyncio import AsyncSession

from .config import Settings, get_settings
from .db import get_db
from .models import User
from .push import PushSender, get_push_sender
from .security import (
    GoogleIdTokenVerifier,
    GoogleVerifier,
    InvalidToken,
    decode_access_token,
)

Db = Annotated[AsyncSession, Depends(get_db)]
AppSettings = Annotated[Settings, Depends(get_settings)]

_bearer = HTTPBearer(auto_error=False)


def unauthorized(detail: str = "Not authenticated") -> HTTPException:
    return HTTPException(
        status.HTTP_401_UNAUTHORIZED,
        detail=detail,
        headers={"WWW-Authenticate": "Bearer"},
    )


async def current_user(
    db: Db,
    settings: AppSettings,
    creds: Annotated[HTTPAuthorizationCredentials | None, Depends(_bearer)],
) -> User:
    if creds is None:
        raise unauthorized()
    try:
        user_id = decode_access_token(creds.credentials, settings)
    except InvalidToken:
        raise unauthorized("Invalid or expired token")
    user = await db.get(User, user_id)
    if user is None:
        raise unauthorized("Account not found")
    user.last_seen_at = datetime.now(UTC)
    return user


CurrentUser = Annotated[User, Depends(current_user)]


def get_google_verifier(settings: AppSettings) -> GoogleVerifier:
    return GoogleIdTokenVerifier(settings.google_client_ids)


Verifier = Annotated[GoogleVerifier, Depends(get_google_verifier)]
Push = Annotated[PushSender, Depends(get_push_sender)]


def require_admin(
    settings: AppSettings,
    x_admin_key: Annotated[str | None, Header()] = None,
) -> None:
    expected = settings.admin_api_key
    if not expected:
        raise HTTPException(status.HTTP_403_FORBIDDEN, "Admin API disabled")
    if not x_admin_key or not secrets.compare_digest(x_admin_key, expected):
        raise HTTPException(status.HTTP_403_FORBIDDEN, "Bad admin key")
