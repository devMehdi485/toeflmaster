from fastapi import APIRouter, Query, Response, status

from ..deps import CurrentUser, Db
from ..schemas import MarkReadIn, NotificationsOut
from ..services.notifications import list_for, mark_read

router = APIRouter(prefix="/notifications", tags=["notifications"])


@router.get("", response_model=NotificationsOut)
async def my_notifications(
    user: CurrentUser, db: Db, limit: int = Query(50, ge=1, le=200)
) -> NotificationsOut:
    return await list_for(db, user, limit)


@router.post("/read", status_code=status.HTTP_204_NO_CONTENT)
async def read_notifications(body: MarkReadIn, user: CurrentUser, db: Db) -> Response:
    await mark_read(db, user, body.ids, body.all)
    await db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)
