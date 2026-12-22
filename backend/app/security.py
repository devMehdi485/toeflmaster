"""Tokens: Google ID token check, our access JWTs and refresh tokens."""

import asyncio
import hashlib
import secrets
import uuid
from datetime import UTC, datetime, timedelta
from typing import Any, Protocol

import jwt
from google.auth.transport import requests as google_requests
from google.oauth2 import id_token as google_id_token

from .config import Settings

GOOGLE_ISSUERS = {"accounts.google.com", "https://accounts.google.com"}


class InvalidToken(Exception):
    pass


# ---- Access tokens ----------------------------------------------------------


def create_access_token(user_id: uuid.UUID, settings: Settings) -> str:
    now = datetime.now(UTC)
    claims = {
        "sub": str(user_id),
        "typ": "access",
        "iat": now,
        "exp": now + timedelta(minutes=settings.access_token_minutes),
    }
    return jwt.encode(claims, settings.jwt_secret, algorithm="HS256")


def decode_access_token(token: str, settings: Settings) -> uuid.UUID:
    try:
        claims = jwt.decode(
            token,
            settings.jwt_secret,
            algorithms=["HS256"],
            options={"require": ["sub", "exp", "typ"]},
        )
    except jwt.PyJWTError as e:
        raise InvalidToken(str(e)) from e
    if claims["typ"] != "access":
        raise InvalidToken("not an access token")
    try:
        return uuid.UUID(claims["sub"])
    except ValueError as e:
        raise InvalidToken("bad subject") from e


# ---- Refresh tokens ---------------------------------------------------------


def new_refresh_token() -> tuple[str, str]:
    """A random token and the hash to store."""
    raw = secrets.token_urlsafe(48)
    return raw, hash_token(raw)


def hash_token(raw: str) -> str:
    return hashlib.sha256(raw.encode()).hexdigest()


# ---- Google -----------------------------------------------------------------


class GoogleVerifier(Protocol):
    async def __call__(self, token: str) -> dict[str, Any]: ...


class GoogleIdTokenVerifier:
    """Checks a Google ID token's signature, issuer, audience and email."""

    def __init__(self, client_ids: list[str]):
        self._client_ids = client_ids
        self._request = google_requests.Request()

    async def __call__(self, token: str) -> dict[str, Any]:
        if not self._client_ids:
            raise InvalidToken("GOOGLE_CLIENT_IDS is not configured")
        try:
            claims = await asyncio.to_thread(
                google_id_token.verify_oauth2_token,
                token,
                self._request,
                self._client_ids,
            )
        except ValueError as e:
            raise InvalidToken(str(e)) from e
        if claims.get("iss") not in GOOGLE_ISSUERS:
            raise InvalidToken("wrong issuer")
        if not claims.get("email") or not claims.get("email_verified"):
            raise InvalidToken("email not verified")
        return claims
