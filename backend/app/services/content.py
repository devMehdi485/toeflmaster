"""Content bank: releases, item classification and the sync delta."""

from typing import Any

from sqlalchemy import func, select, update
from sqlalchemy.dialects.postgresql import insert
from sqlalchemy.ext.asyncio import AsyncSession

from ..models import TASK_SKILL, ContentItem, ContentRelease, Course
from ..schemas import (
    ContentChangesOut,
    ContentItemIn,
    ContentItemOut,
    CourseOut,
    ReleaseIn,
)

# Kinds whose task type is fixed; `set` and `writingTask` carry theirs in
# payload["type"].
FIXED_TASK = {
    "completeTheWords": "completeTheWords",
    "buildSentence": "buildSentence",
    "listenAndRepeat": "listenAndRepeat",
    "interview": "takeInterview",
}
SET_TYPES = {
    "readDailyLife",
    "readAcademicPassage",
    "listenChooseResponse",
    "listenConversation",
    "listenAnnouncement",
    "listenAcademicTalk",
}
WRITING_TYPES = {"writeEmail", "academicDiscussion"}


class InvalidContent(ValueError):
    pass


def classify(kind: str, payload: dict[str, Any]) -> tuple[str, str, str, int]:
    """(id, skill, task type, level) of a bank item, after basic checks.

    The full format is checked by the app's content tests; this only makes
    sure the server can index and serve the item.
    """
    item_id = payload.get("id")
    if not isinstance(item_id, str) or not item_id.strip():
        raise InvalidContent("payload.id is required")
    level = payload.get("level")
    if not isinstance(level, int) or not 1 <= level <= 5:
        raise InvalidContent(f"{item_id}: level must be 1 to 5")
    if kind in FIXED_TASK:
        task = FIXED_TASK[kind]
    else:
        task = payload.get("type")
        allowed = SET_TYPES if kind == "set" else WRITING_TYPES
        if task not in allowed:
            raise InvalidContent(f"{item_id}: type {task!r} is not valid for {kind}")
    if kind == "set" and not payload.get("questions"):
        raise InvalidContent(f"{item_id}: a set needs questions")
    return item_id, TASK_SKILL[task], task, level


async def latest_version(db: AsyncSession) -> int:
    v = await db.scalar(
        select(func.max(ContentRelease.id)).where(
            ContentRelease.status == "published"
        )
    )
    return v or 0


async def changes_since(db: AsyncSession, since: int) -> ContentChangesOut:
    published = select(ContentRelease.id).where(ContentRelease.status == "published")
    items = (
        await db.scalars(
            select(ContentItem)
            .where(
                ContentItem.release_id > since,
                ContentItem.release_id.in_(published),
                ContentItem.status.in_(("published", "retired")),
            )
            .order_by(ContentItem.id)
        )
    ).all()
    courses = (
        await db.scalars(
            select(Course)
            .where(
                Course.release_id > since,
                Course.release_id.in_(published),
                Course.status.in_(("published", "retired")),
            )
            .order_by(Course.position, Course.id)
        )
    ).all()
    return ContentChangesOut(
        version=await latest_version(db),
        items=[
            ContentItemOut.model_validate(i) for i in items if i.status == "published"
        ],
        courses=[CourseOut.model_validate(c) for c in courses if c.status == "published"],
        retired_items=[i.id for i in items if i.status == "retired"],
        retired_courses=[c.id for c in courses if c.status == "retired"],
    )


async def create_release(db: AsyncSession, body: ReleaseIn) -> ContentRelease:
    """Stores a release as a draft with its items and courses. Publishing
    is a separate step (see publish_release)."""
    release = ContentRelease(title=body.title, notes=body.notes)
    db.add(release)
    await db.flush()
    for item in body.items:
        await _upsert_item(db, release.id, item)
    for course in body.courses:
        values = course.model_dump() | {"release_id": release.id, "status": "draft"}
        stmt = insert(Course).values(**values)
        await db.execute(
            stmt.on_conflict_do_update(
                index_elements=[Course.id],
                set_={k: stmt.excluded[k] for k in values if k != "id"}
                | {"updated_at": func.now()},
            )
        )
    if body.retire_items:
        await db.execute(
            update(ContentItem)
            .where(ContentItem.id.in_(body.retire_items))
            .values(status="retired", release_id=release.id, updated_at=func.now())
        )
    if body.retire_courses:
        await db.execute(
            update(Course)
            .where(Course.id.in_(body.retire_courses))
            .values(status="retired", release_id=release.id, updated_at=func.now())
        )
    if body.publish:
        await publish_release(db, release)
    return release


async def _upsert_item(db: AsyncSession, release_id: int, item: ContentItemIn) -> None:
    item_id, skill, task, level = classify(item.kind, item.payload)
    values = {
        "id": item_id,
        "kind": item.kind,
        "skill": skill,
        "task_type": task,
        "level": level,
        "payload": item.payload,
        "is_premium": item.is_premium,
        "status": "draft",
        "release_id": release_id,
    }
    stmt = insert(ContentItem).values(**values)
    await db.execute(
        stmt.on_conflict_do_update(
            index_elements=[ContentItem.id],
            set_={k: stmt.excluded[k] for k in values if k != "id"}
            | {"updated_at": func.now()},
        )
    )


async def publish_release(db: AsyncSession, release: ContentRelease) -> None:
    """Flips the release to published. The database trigger does the rest:
    publishes the drafts, records the notification and wakes the pusher."""
    await db.execute(
        update(ContentRelease)
        .where(ContentRelease.id == release.id)
        .values(status="published")
    )
    await db.refresh(release)


async def release_counts(db: AsyncSession, release_id: int) -> tuple[int, int]:
    items = await db.scalar(
        select(func.count()).where(ContentItem.release_id == release_id)
    )
    courses = await db.scalar(select(func.count()).where(Course.release_id == release_id))
    return items or 0, courses or 0
