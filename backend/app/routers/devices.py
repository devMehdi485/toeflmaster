from datetime import UTC, datetime

from fastapi import APIRouter, Response, status
from sqlalchemy import delete
from sqlalchemy.dialects.postgresql import insert

from ..deps import CurrentUser, Db
from ..models import Device
from ..schemas import DeviceIn, DeviceUnregisterIn

router = APIRouter(prefix="/devices", tags=["notifications"])


@router.post("", status_code=status.HTTP_204_NO_CONTENT)
async def register_device(body: DeviceIn, user: CurrentUser, db: Db) -> Response:
    """Registers the phone's FCM token. A token moves to the account that
    registered it last (another user signed in on the same phone)."""
    values = {
        "user_id": user.id,
        "fcm_token": body.fcm_token,
        "platform": body.platform,
        "locale": body.locale,
        "app_version": body.app_version,
        "last_seen_at": datetime.now(UTC),
    }
    stmt = insert(Device).values(**values)
    await db.execute(
        stmt.on_conflict_do_update(
            index_elements=[Device.fcm_token],
            set_={k: stmt.excluded[k] for k in values if k != "fcm_token"},
        )
    )
    await db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.post("/unregister", status_code=status.HTTP_204_NO_CONTENT)
async def unregister_device(
    body: DeviceUnregisterIn, user: CurrentUser, db: Db
) -> Response:
    await db.execute(
        delete(Device).where(
            Device.fcm_token == body.fcm_token, Device.user_id == user.id
        )
    )
    await db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)
