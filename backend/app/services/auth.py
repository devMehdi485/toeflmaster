"""Accounts and token issuing."""

import uuid
from datetime import UTC, datetime, timedelta
from typing import Any

from sqlalchemy import select, update
from sqlalchemy.ext.asyncio import AsyncSession

from ..config import Settings
from ..models import RefreshToken, User
from ..schemas import TokenPair, UserOut
from ..security import create_access_token, hash_token, new_refresh_token


async def upsert_user(
    db: AsyncSession,
    *,
    sub: str,
    email: str,
    name: str,
    picture: str | None,
    locale: str | None,
) -> User:
    user = await db.scalar(select(User).where(User.google_sub == sub))
    if user is None:
        user = User(
            google_sub=sub,
            email=email.lower(),
            display_name=name,
            avatar_url=picture,
            locale=locale or "en",
        )
        db.add(user)
    else:
        user.email = email.lower()
        user.avatar_url = picture or user.avatar_url
        if not user.display_name:
            user.display_name = name
    user.last_seen_at = datetime.now(UTC)
    await db.flush()
    await db.refresh(user)
    return user


async def user_from_google(
    db: AsyncSession, claims: dict[str, Any], locale: str | None
) -> User:
    return await upsert_user(
        db,
        sub=claims["sub"],
        email=claims["email"],
        name=claims.get("name") or claims["email"].split("@")[0],
        picture=claims.get("picture"),
        locale=locale or claims.get("locale"),
    )


async def issue_tokens(
    db: AsyncSession,
    user: User,
    settings: Settings,
    *,
    family_id: uuid.UUID | None = None,
    user_agent: str | None = None,
) -> TokenPair:
    raw, digest = new_refresh_token()
    db.add(
        RefreshToken(
            user_id=user.id,
            family_id=family_id or uuid.uuid4(),
            token_hash=digest,
            expires_at=datetime.now(UTC) + timedelta(days=settings.refresh_token_days),
            user_agent=(user_agent or "")[:300] or None,
        )
    )
    await db.flush()
    return TokenPair(
        access_token=create_access_token(user.id, settings),
        refresh_token=raw,
        expires_in=settings.access_token_minutes * 60,
        user=UserOut.model_validate(user),
    )


class RefreshRejected(Exception):
    pass


async def rotate_refresh_token(
    db: AsyncSession, raw: str, settings: Settings, user_agent: str | None
) -> TokenPair:
    now = datetime.now(UTC)
    row = await db.scalar(
        select(RefreshToken)
        .where(RefreshToken.token_hash == hash_token(raw))
        .with_for_update()
    )
    if row is None:
        raise RefreshRejected("unknown token")
    if row.revoked_at is not None:
        # Reuse of a rotated token: someone else may hold the family.
        await db.execute(
            update(RefreshToken)
            .where(
                RefreshToken.family_id == row.family_id,
                RefreshToken.revoked_at.is_(None),
            )
            .values(revoked_at=now)
        )
        await db.commit()
        raise RefreshRejected("token reused")
    if row.expires_at <= now:
        raise RefreshRejected("token expired")
    user = await db.get(User, row.user_id)
    if user is None:
        raise RefreshRejected("account deleted")
    row.revoked_at = now
    return await issue_tokens(
        db, user, settings, family_id=row.family_id, user_agent=user_agent
    )


async def revoke_refresh_token(db: AsyncSession, raw: str) -> None:
    await db.execute(
        update(RefreshToken)
        .where(
            RefreshToken.token_hash == hash_token(raw),
            RefreshToken.revoked_at.is_(None),
        )
        .values(revoked_at=datetime.now(UTC))
    )
