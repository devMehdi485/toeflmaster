"""In-app notifications and their push fan-out."""

import asyncio
import logging
import uuid
from dataclasses import dataclass

from sqlalchemy import and_, delete, func, or_, select
from sqlalchemy.dialects.postgresql import insert
from sqlalchemy.ext.asyncio import AsyncSession

from ..i18n import render
from ..models import Device, Notification, NotificationRead, User
from ..push import PushMessage, PushSender, SendResult
from ..schemas import NotificationOut, NotificationsOut

log = logging.getLogger(__name__)


@dataclass
class FanOutReport:
    sent: int = 0
    failed: int = 0
    removed_tokens: int = 0


async def fan_out(
    db: AsyncSession, notification_id: int, sender: PushSender
) -> FanOutReport:
    """Pushes a notification to every device of its audience, in each
    device's language, and forgets the tokens FCM reports as dead."""
    report = FanOutReport()
    n = await db.get(Notification, notification_id)
    if n is None:
        return report
    query = select(Device)
    if n.user_id is not None:
        query = query.where(Device.user_id == n.user_id)
    devices = (await db.scalars(query)).all()
    data = {
        "kind": n.kind,
        "notificationId": str(n.id),
        **{k: str(v) for k, v in n.data.items() if k in ("version", "jobId")},
    }

    async def push(device: Device) -> tuple[Device, SendResult]:
        title, body = render(n.kind, n.data, device.locale)
        result = await sender.send(PushMessage(device.fcm_token, title, body, data))
        return device, result

    # A small pool keeps us well under FCM's rate limits.
    semaphore = asyncio.Semaphore(20)

    async def limited(device: Device) -> tuple[Device, SendResult]:
        async with semaphore:
            return await push(device)

    results = await asyncio.gather(*(limited(d) for d in devices))
    dead = [d.id for d, r in results if r is SendResult.invalid_token]
    report.sent = sum(r is SendResult.sent for _, r in results)
    report.failed = sum(r is SendResult.failed for _, r in results)
    if dead:
        await db.execute(delete(Device).where(Device.id.in_(dead)))
        report.removed_tokens = len(dead)
    await db.commit()
    log.info("notification %s: %s", notification_id, report)
    return report


def _visible_to(user: User):
    """The user's own notifications, and broadcasts sent since they joined."""
    return or_(
        Notification.user_id == user.id,
        and_(
            Notification.user_id.is_(None),
            Notification.created_at >= user.created_at,
        ),
    )


async def list_for(db: AsyncSession, user: User, limit: int = 50) -> NotificationsOut:
    read = select(NotificationRead.notification_id).where(
        NotificationRead.user_id == user.id
    )
    rows = (
        await db.execute(
            select(Notification, Notification.id.in_(read).label("read"))
            .where(_visible_to(user))
            .order_by(Notification.created_at.desc(), Notification.id.desc())
            .limit(limit)
        )
    ).all()
    unread = await db.scalar(
        select(func.count())
        .select_from(Notification)
        .where(_visible_to(user), Notification.id.not_in(read))
    )
    items = []
    for n, is_read in rows:
        title, body = render(n.kind, n.data, user.locale)
        items.append(
            NotificationOut(
                id=n.id,
                kind=n.kind,
                title=title,
                body=body,
                data=n.data,
                created_at=n.created_at,
                read=is_read,
            )
        )
    return NotificationsOut(unread=unread or 0, items=items)


async def mark_read(
    db: AsyncSession, user: User, ids: list[int], everything: bool
) -> None:
    query = select(Notification.id).where(_visible_to(user))
    if not everything:
        query = query.where(Notification.id.in_(ids))
    visible = (await db.scalars(query)).all()
    if visible:
        await db.execute(
            insert(NotificationRead)
            .values([{"user_id": user.id, "notification_id": i} for i in visible])
            .on_conflict_do_nothing()
        )


async def notify_user(
    db: AsyncSession, user_id: uuid.UUID, kind: str, data: dict
) -> Notification:
    """Records a notification for one user (used by Phase 3 analyses)."""
    n = Notification(user_id=user_id, kind=kind, data=data)
    db.add(n)
    await db.flush()
    return n
