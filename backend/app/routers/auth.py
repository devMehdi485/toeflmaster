from fastapi import APIRouter, HTTPException, Request, Response, status

from ..deps import AppSettings, Db, Verifier, unauthorized
from ..schemas import DevLoginIn, GoogleLoginIn, RefreshIn, TokenPair
from ..security import InvalidToken
from ..services.auth import (
    RefreshRejected,
    issue_tokens,
    revoke_refresh_token,
    rotate_refresh_token,
    upsert_user,
    user_from_google,
)

router = APIRouter(prefix="/auth", tags=["auth"])


@router.post("/google", response_model=TokenPair)
async def google_login(
    body: GoogleLoginIn,
    request: Request,
    db: Db,
    settings: AppSettings,
    verify: Verifier,
) -> TokenPair:
    """Signs in with the ID token from Google Sign-In on the phone.
    Creates the account on first sign-in."""
    try:
        claims = await verify(body.id_token)
    except InvalidToken as e:
        raise unauthorized(f"Google sign-in refused: {e}")
    user = await user_from_google(db, claims, body.locale)
    pair = await issue_tokens(
        db, user, settings, user_agent=request.headers.get("user-agent")
    )
    await db.commit()
    return pair


@router.post("/dev", response_model=TokenPair, include_in_schema=False)
async def dev_login(
    body: DevLoginIn, request: Request, db: Db, settings: AppSettings
) -> TokenPair:
    """Development only (DEV_LOGIN=true): signs in without Google."""
    if not settings.dev_login or settings.env == "prod":
        raise HTTPException(status.HTTP_404_NOT_FOUND)
    user = await upsert_user(
        db,
        sub=f"dev:{body.email.lower()}",
        email=body.email,
        name=body.display_name or body.email.split("@")[0],
        picture=None,
        locale=None,
    )
    pair = await issue_tokens(
        db, user, settings, user_agent=request.headers.get("user-agent")
    )
    await db.commit()
    return pair


@router.post("/refresh", response_model=TokenPair)
async def refresh(
    body: RefreshIn, request: Request, db: Db, settings: AppSettings
) -> TokenPair:
    """Swaps a refresh token for a new pair. Each refresh token works once."""
    try:
        pair = await rotate_refresh_token(
            db, body.refresh_token, settings, request.headers.get("user-agent")
        )
    except RefreshRejected as e:
        raise unauthorized(f"Refresh refused: {e}")
    await db.commit()
    return pair


@router.post("/logout", status_code=status.HTTP_204_NO_CONTENT)
async def logout(body: RefreshIn, db: Db) -> Response:
    await revoke_refresh_token(db, body.refresh_token)
    await db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)
