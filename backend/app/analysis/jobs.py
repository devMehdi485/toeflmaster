"""Creating, reading and cancelling analysis jobs."""

import uuid
from datetime import UTC, datetime, time

from sqlalchemy import func, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from ..config import Settings
from ..models import AnalysisJob, User
from ..schemas import AnalysisIn, AnalysisOut
from ..services.entitlements import entitlements_for

ACTIVE = ("queued", "running")


class DailyLimitReached(Exception):
    def __init__(self, limit: int):
        self.limit = limit


async def remaining_today(
    db: AsyncSession, user: User, settings: Settings
) -> int | None:
    """Server analyses the learner can still start today (UTC), or None when
    their plan or the server sets no limit. Failed jobs do not count: the
    learner is not charged for the server's trouble."""
    limit = settings.analysis_daily_limit
    if limit <= 0:
        return None
    features = (await entitlements_for(db, user)).features
    if features.get("unlimitedAnalyses"):
        return None
    midnight = datetime.combine(datetime.now(UTC).date(), time(), tzinfo=UTC)
    used = await db.scalar(
        select(func.count())
        .select_from(AnalysisJob)
        .where(
            AnalysisJob.user_id == user.id,
            AnalysisJob.created_at >= midnight,
            AnalysisJob.status != "failed",
        )
    )
    return max(0, limit - (used or 0))


async def create(
    db: AsyncSession, user: User, body: AnalysisIn, settings: Settings
) -> tuple[AnalysisJob, bool]:
    """Queues [body]. Returns the job and whether it is new: sending the same
    id again returns the existing job, so a retry never analyses twice."""
    existing = await db.get(AnalysisJob, body.id)
    if existing is not None and existing.user_id == user.id:
        return existing, False
    if existing is not None:
        # Someone else's id: refuse without saying whose.
        raise ValueError("id already used")
    left = await remaining_today(db, user, settings)
    if left is not None and left <= 0:
        raise DailyLimitReached(settings.analysis_daily_limit)
    job = AnalysisJob(
        id=body.id,
        user_id=user.id,
        session_id=body.session_id,
        task_type=body.task_type,
        input=body.model_dump(mode="json"),
    )
    db.add(job)
    await db.flush()
    await db.refresh(job)
    return job, True


async def queue_position(db: AsyncSession, job: AnalysisJob) -> int | None:
    """How many jobs will run before this one, counting those running now."""
    if job.status != "queued":
        return None
    ahead = await db.scalar(
        select(func.count())
        .select_from(AnalysisJob)
        .where(
            AnalysisJob.status.in_(ACTIVE),
            AnalysisJob.id != job.id,
            (AnalysisJob.status == "running") | (AnalysisJob.created_at < job.created_at),
        )
    )
    return ahead or 0


async def to_out(db: AsyncSession, job: AnalysisJob) -> AnalysisOut:
    return AnalysisOut(
        id=job.id,
        task_type=job.task_type,
        status=job.status,
        stage=job.stage,
        progress=job.progress,
        queue_position=await queue_position(db, job),
        result=job.result if job.status == "succeeded" else None,
        error=job.error,
        created_at=job.created_at,
        finished_at=job.finished_at,
    )


async def get_for(db: AsyncSession, user: User, job_id: uuid.UUID) -> AnalysisJob | None:
    job = await db.get(AnalysisJob, job_id, populate_existing=True)
    return job if job is not None and job.user_id == user.id else None


async def list_for(
    db: AsyncSession, user: User, ids: list[uuid.UUID] | None, limit: int
) -> list[AnalysisJob]:
    query = select(AnalysisJob).where(AnalysisJob.user_id == user.id)
    if ids:
        query = query.where(AnalysisJob.id.in_(ids))
    query = query.order_by(AnalysisJob.created_at.desc()).limit(limit)
    return list((await db.scalars(query)).all())


async def cancel(db: AsyncSession, job: AnalysisJob) -> None:
    """Stops a waiting or running job. The worker notices at its next
    progress update and drops the reply."""
    await db.execute(
        update(AnalysisJob)
        .where(AnalysisJob.id == job.id, AnalysisJob.status.in_(ACTIVE))
        .values(
            status="cancelled",
            stage="cancelled",
            error="cancelled",
            finished_at=func.now(),
        )
    )
