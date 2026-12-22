"""Content management. Protected by the X-Admin-Key header."""

from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy import select

from ..deps import Db, require_admin
from ..models import ContentRelease
from ..schemas import ReleaseIn, ReleaseOut
from ..services.content import (
    InvalidContent,
    create_release,
    publish_release,
    release_counts,
)

router = APIRouter(
    prefix="/admin", tags=["admin"], dependencies=[Depends(require_admin)]
)


async def _out(db: Db, release: ContentRelease) -> ReleaseOut:
    items, courses = await release_counts(db, release.id)
    return ReleaseOut.model_validate(release).model_copy(
        update={"items": items, "courses": courses}
    )


@router.get("/releases", response_model=list[ReleaseOut])
async def list_releases(db: Db) -> list[ReleaseOut]:
    releases = (
        await db.scalars(select(ContentRelease).order_by(ContentRelease.id.desc()))
    ).all()
    return [await _out(db, r) for r in releases]


@router.post("/releases", response_model=ReleaseOut, status_code=201)
async def new_release(body: ReleaseIn, db: Db) -> ReleaseOut:
    """Adds or changes items and courses as one release. With
    `publish: true` it goes live at once and phones are notified."""
    try:
        release = await create_release(db, body)
    except InvalidContent as e:
        await db.rollback()
        raise HTTPException(status.HTTP_422_UNPROCESSABLE_CONTENT, str(e))
    await db.commit()
    return await _out(db, release)


@router.post("/releases/{release_id}/publish", response_model=ReleaseOut)
async def publish(release_id: int, db: Db) -> ReleaseOut:
    release = await db.get(ContentRelease, release_id)
    if release is None:
        raise HTTPException(status.HTTP_404_NOT_FOUND)
    if release.status != "published":
        await publish_release(db, release)
        await db.commit()
    return await _out(db, release)
