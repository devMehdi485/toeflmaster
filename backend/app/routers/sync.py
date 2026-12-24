"""Two-way sync of the learner's progress.

The phone stays the place where work happens, offline included. It sends
what changed since its last sync and receives what other devices sent:

- sessions and diagnostics are append-only, keyed by UUIDs made on the
  phone, so resending them is harmless;
- levels and plan days are small and use last-write-wins on updated_at;
- the cursor is server time minus a margin, so rows committed by a
  concurrent request are never skipped. The phone ignores the few rows it
  receives twice.
"""

from datetime import timedelta

from fastapi import APIRouter, Response, status
from sqlalchemy import delete, func, select
from sqlalchemy.dialects.postgresql import insert

from ..deps import CurrentUser, Db
from ..models import TASK_SKILL, Diagnostic, PlanDay, PracticeSession, SkillLevel
from ..schemas import (
    DiagnosticSync,
    LevelSync,
    PlanDaySync,
    SessionSync,
    SyncIn,
    SyncOut,
)

router = APIRouter(prefix="/sync", tags=["sync"])

CURSOR_MARGIN = timedelta(minutes=5)


@router.post("", response_model=SyncOut)
async def sync(body: SyncIn, user: CurrentUser, db: Db) -> SyncOut:
    if body.sessions:
        await db.execute(
            insert(PracticeSession)
            .values(
                [
                    s.model_dump() | {"user_id": user.id, "skill": TASK_SKILL[s.task_type]}
                    for s in body.sessions
                ]
            )
            .on_conflict_do_nothing(index_elements=[PracticeSession.id])
        )
    if body.diagnostics:
        await db.execute(
            insert(Diagnostic)
            .values([d.model_dump() | {"user_id": user.id} for d in body.diagnostics])
            .on_conflict_do_nothing(index_elements=[Diagnostic.id])
        )
    if body.levels:
        stmt = insert(SkillLevel).values(
            [lv.model_dump() | {"user_id": user.id} for lv in body.levels]
        )
        await db.execute(
            stmt.on_conflict_do_update(
                index_elements=[SkillLevel.user_id, SkillLevel.skill],
                set_={
                    "level": stmt.excluded.level,
                    "updated_at": stmt.excluded.updated_at,
                },
                where=SkillLevel.updated_at < stmt.excluded.updated_at,
            )
        )
    if body.plan:
        stmt = insert(PlanDay).values(
            [d.model_dump() | {"user_id": user.id} for d in body.plan]
        )
        await db.execute(
            stmt.on_conflict_do_update(
                index_elements=[PlanDay.user_id, PlanDay.day],
                set_={
                    c: stmt.excluded[c]
                    for c in ("skill", "focus", "blocker", "done", "updated_at")
                },
                where=PlanDay.updated_at < stmt.excluded.updated_at,
            )
        )
    await db.flush()

    now = await db.scalar(select(func.now()))
    since = body.cursor

    sessions_q = select(PracticeSession).where(PracticeSession.user_id == user.id)
    diagnostics_q = select(Diagnostic).where(Diagnostic.user_id == user.id)
    if since is not None:
        sessions_q = sessions_q.where(PracticeSession.received_at > since)
        diagnostics_q = diagnostics_q.where(Diagnostic.received_at > since)

    sessions = (await db.scalars(sessions_q.order_by(PracticeSession.created_at))).all()
    diagnostics = (
        await db.scalars(diagnostics_q.order_by(Diagnostic.created_at))
    ).all()
    levels = (
        await db.scalars(select(SkillLevel).where(SkillLevel.user_id == user.id))
    ).all()
    plan = (
        await db.scalars(
            select(PlanDay).where(PlanDay.user_id == user.id).order_by(PlanDay.day)
        )
    ).all()
    await db.commit()

    return SyncOut(
        cursor=now - CURSOR_MARGIN,
        sessions=[SessionSync.model_validate(s) for s in sessions],
        diagnostics=[DiagnosticSync.model_validate(d) for d in diagnostics],
        levels=[LevelSync.model_validate(lv) for lv in levels],
        plan=[PlanDaySync.model_validate(d) for d in plan],
    )


@router.post("/reset", status_code=status.HTTP_204_NO_CONTENT)
async def reset_progress(user: CurrentUser, db: Db) -> Response:
    """Deletes the account's progress (sessions, diagnostics, levels, plan).
    The account itself, its notifications and subscriptions stay."""
    for model in (PracticeSession, Diagnostic, SkillLevel, PlanDay):
        await db.execute(delete(model).where(model.user_id == user.id))
    await db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)
