from fastapi import APIRouter, Query
from pydantic import BaseModel

from ..deps import Db
from ..schemas import ContentChangesOut
from ..services.content import changes_since, latest_version

router = APIRouter(prefix="/content", tags=["content"])


class VersionOut(BaseModel):
    version: int


@router.get("/version", response_model=VersionOut)
async def content_version(db: Db) -> VersionOut:
    """The latest published content version. Cheap: phones call it on every
    start to know whether to fetch changes."""
    return VersionOut(version=await latest_version(db))


@router.get("/changes", response_model=ContentChangesOut)
async def content_changes(db: Db, since: int = Query(0, ge=0)) -> ContentChangesOut:
    """Items and courses published after version `since`, and the ids
    retired since then. Public, so the bank also updates for guests."""
    return await changes_since(db, since)
