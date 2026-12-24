from fastapi import APIRouter, Response, status

from ..deps import CurrentUser, Db
from ..schemas import EntitlementsOut, ProfileUpdate, UserOut
from ..services.entitlements import entitlements_for

router = APIRouter(prefix="/me", tags=["account"])


@router.get("", response_model=UserOut)
async def get_me(user: CurrentUser, db: Db) -> UserOut:
    await db.commit()  # saves last_seen_at
    return UserOut.model_validate(user)


@router.patch("", response_model=UserOut)
async def update_me(body: ProfileUpdate, user: CurrentUser, db: Db) -> UserOut:
    for field, value in body.model_dump(exclude_unset=True).items():
        setattr(user, field, value)
    await db.commit()
    await db.refresh(user)
    return UserOut.model_validate(user)


@router.delete("", status_code=status.HTTP_204_NO_CONTENT)
async def delete_me(user: CurrentUser, db: Db) -> Response:
    """Deletes the account and, by cascade, all its data (Play Store
    requirement for apps with accounts)."""
    await db.delete(user)
    await db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.get("/entitlements", response_model=EntitlementsOut)
async def my_entitlements(user: CurrentUser, db: Db) -> EntitlementsOut:
    return await entitlements_for(db, user)
