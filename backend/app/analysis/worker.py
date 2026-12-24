"""Runs queued analyses in the background, inside the API process.

The queue is the analysis_jobs table itself: a job is claimed with
FOR UPDATE SKIP LOCKED, so several workers (or API processes) never run
the same job, and nothing else (Redis, Celery) needs to be installed.

Progress: the server's share of the work goes from 5 (claimed) to 95 as
the engine writes its reply, measured on the text received against the
expected length; 98 while the reply is checked and saved; 100 when done.
"""

import asyncio
import contextlib
import logging
import time
import uuid
from collections.abc import Callable
from datetime import timedelta
from typing import Any

from sqlalchemy import func, select, update
from sqlalchemy.ext.asyncio import AsyncSession, async_sessionmaker

from .. import db as database
from ..config import Settings, get_settings
from ..models import AnalysisJob, Notification
from ..push import PushSender, get_push_sender
from ..schemas import AnalysisIn
from ..services.notifications import fan_out
from . import prompts
from .engine import Engine, EngineUnavailable, get_engine

log = logging.getLogger(__name__)

CLAIMED = 5
WRITING_DONE = 95
SAVING = 98
# A running job whose worker stopped touching it this long ago is retried.
STALE_AFTER = timedelta(minutes=2)
HEARTBEAT_SECONDS = 20
PROGRESS_EVERY_SECONDS = 0.5

_wake = asyncio.Event()


def wake() -> None:
    """Tells an idle worker that a job was just queued."""
    _wake.set()


class Worker:
    def __init__(
        self,
        engine: Callable[[], Engine] = get_engine,
        sender: Callable[[], PushSender] = get_push_sender,
        settings: Settings | None = None,
        sessions: Callable[[], async_sessionmaker[AsyncSession]] = database.sessionmaker,
    ):
        self._engine = engine
        self._sender = sender
        self._settings = settings or get_settings()
        self._sessions = sessions

    # ---- Loop -----------------------------------------------------------

    async def run_forever(self) -> None:
        await self.recover_stale()
        loops = [
            asyncio.create_task(self._loop())
            for _ in range(max(1, self._settings.analysis_concurrency))
        ]
        try:
            await asyncio.gather(*loops)
        finally:
            for t in loops:
                t.cancel()

    async def _loop(self) -> None:
        while True:
            try:
                ran = await self.run_next()
            except asyncio.CancelledError:
                raise
            except Exception:
                log.exception("analysis worker error")
                ran = False
            if ran:
                continue
            # Idle: wait for a new job, or look again in a few seconds for
            # jobs whose retry time came or that another process queued.
            with contextlib.suppress(TimeoutError):
                await asyncio.wait_for(_wake.wait(), timeout=5)
            _wake.clear()

    async def recover_stale(self) -> int:
        """Puts back in the queue the jobs a stopped server left running."""
        async with self._sessions()() as db:
            result = await db.execute(
                update(AnalysisJob)
                .where(
                    AnalysisJob.status == "running",
                    AnalysisJob.updated_at < func.now() - STALE_AFTER,
                )
                .values(status="queued", stage="queued", run_after=func.now())
            )
            await db.commit()
            return result.rowcount or 0

    async def claim(self) -> uuid.UUID | None:
        async with self._sessions()() as db:
            next_job = (
                select(AnalysisJob.id)
                .where(AnalysisJob.status == "queued", AnalysisJob.run_after <= func.now())
                .order_by(AnalysisJob.created_at)
                .limit(1)
                .with_for_update(skip_locked=True)
                .scalar_subquery()
            )
            job_id = await db.scalar(
                update(AnalysisJob)
                .where(AnalysisJob.id == next_job)
                .values(
                    status="running",
                    stage="analysing",
                    progress=CLAIMED,
                    attempts=AnalysisJob.attempts + 1,
                    updated_at=func.now(),
                )
                .returning(AnalysisJob.id)
            )
            await db.commit()
            return job_id

    async def run_next(self) -> bool:
        """Runs the oldest waiting job. Returns False when there is none."""
        job_id = await self.claim()
        if job_id is None:
            return False
        await self.run(job_id)
        return True

    # ---- One job --------------------------------------------------------

    async def run(self, job_id: uuid.UUID) -> None:
        async with self._sessions()() as db:
            job = await db.get(AnalysisJob, job_id)
            assert job is not None
            request = AnalysisIn.model_validate(job.input)
        engine = self._engine()
        work = asyncio.create_task(self._analyse(job_id, request, engine))
        heartbeat = asyncio.create_task(self._heartbeat(job_id, work))
        try:
            result = await work
        except asyncio.CancelledError:
            if heartbeat.done() and heartbeat.result() == "cancelled":
                log.info("analysis %s cancelled", job_id)
                return
            raise
        except EngineUnavailable as e:
            log.warning("analysis %s: engine unavailable: %s", job_id, e)
            await self._retry_or_fail(job_id, "engine_unavailable")
            return
        except TimeoutError:
            log.warning("analysis %s: timed out", job_id)
            await self._retry_or_fail(job_id, "timeout")
            return
        except prompts.BadOutput as e:
            log.warning("analysis %s: unusable reply: %s", job_id, e)
            await self._retry_or_fail(job_id, "bad_output")
            return
        finally:
            heartbeat.cancel()
            with contextlib.suppress(asyncio.CancelledError):
                await heartbeat
        if result is not None:
            await self._succeed(job_id, result, engine.name)

    async def _analyse(
        self, job_id: uuid.UUID, request: AnalysisIn, engine: Engine
    ) -> dict[str, Any] | None:
        expected = prompts.expected_length(request)
        parts: list[str] = []
        received = 0
        last = time.monotonic()
        async with asyncio.timeout(self._settings.analysis_timeout_seconds):
            async for piece in engine.stream(prompts.messages(request), prompts.SCHEMA):
                parts.append(piece)
                received += len(piece)
                now = time.monotonic()
                if now - last >= PROGRESS_EVERY_SECONDS:
                    last = now
                    share = min(1.0, received / expected)
                    progress = CLAIMED + int((WRITING_DONE - CLAIMED) * share)
                    if not await self._set(job_id, progress=progress):
                        return None  # cancelled meanwhile
        if not await self._set(job_id, progress=SAVING, stage="saving"):
            return None
        return prompts.parse("".join(parts), request)

    async def _heartbeat(self, job_id: uuid.UUID, work: asyncio.Task[Any]) -> str:
        """Keeps the job marked alive while the engine is silent (a slow model
        reads the prompt before writing), and stops the work when the
        learner cancels."""
        while True:
            await asyncio.sleep(HEARTBEAT_SECONDS)
            if not await self._set(job_id):
                work.cancel()
                return "cancelled"

    async def _set(
        self, job_id: uuid.UUID, progress: int | None = None, stage: str | None = None
    ) -> bool:
        """Updates a running job; False if it is no longer running."""
        values: dict[str, Any] = {"updated_at": func.now()}
        if progress is not None:
            values["progress"] = progress
        if stage is not None:
            values["stage"] = stage
        async with self._sessions()() as db:
            found = await db.scalar(
                update(AnalysisJob)
                .where(AnalysisJob.id == job_id, AnalysisJob.status == "running")
                .values(**values)
                .returning(AnalysisJob.id)
            )
            await db.commit()
            return found is not None

    async def _retry_or_fail(self, job_id: uuid.UUID, code: str) -> None:
        async with self._sessions()() as db:
            job = await db.get(AnalysisJob, job_id)
            if job is None or job.status != "running":
                return
            if job.attempts < self._settings.analysis_max_attempts:
                # 15 s, then 30 s, ...: the engine may be restarting.
                delay = timedelta(seconds=15 * job.attempts)
                job.status, job.stage, job.progress = "queued", "queued", 0
                job.run_after = func.now() + delay
                job.error = code
            else:
                job.status, job.stage = "failed", "failed"
                job.error = code
                job.finished_at = func.now()
            await db.commit()

    async def _succeed(self, job_id: uuid.UUID, result: dict[str, Any], engine: str) -> None:
        async with self._sessions()() as db:
            done = await db.scalar(
                update(AnalysisJob)
                .where(AnalysisJob.id == job_id, AnalysisJob.status == "running")
                .values(
                    status="succeeded",
                    stage="done",
                    progress=100,
                    result=result,
                    engine=engine,
                    error=None,
                    finished_at=func.now(),
                )
                .returning(AnalysisJob.user_id)
            )
            if done is None:
                await db.commit()
                return
            note = Notification(
                user_id=done, kind="analysis_ready", data={"jobId": str(job_id)}
            )
            db.add(note)
            await db.commit()
            # The phone may be closed: a push tells the learner. Failing to
            # push never undoes the analysis.
            try:
                await fan_out(db, note.id, self._sender())
            except Exception:
                log.exception("push for analysis %s failed", job_id)
