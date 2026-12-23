import uuid

from fastapi import APIRouter, HTTPException, Query, Response, status
from fastapi.responses import JSONResponse

from ..analysis import jobs
from ..analysis.worker import wake
from ..deps import AppSettings, CurrentUser, Db
from ..schemas import AnalysesOut, AnalysisIn, AnalysisOut

router = APIRouter(prefix="/analyses", tags=["analyses"])


@router.post(
    "",
    response_model=AnalysisOut,
    status_code=status.HTTP_202_ACCEPTED,
    responses={
        200: {"description": "This id was already sent: the existing job."},
        429: {"description": "Daily limit reached (code daily_limit)."},
    },
)
async def submit(
    body: AnalysisIn, user: CurrentUser, db: Db, settings: AppSettings
) -> AnalysisOut | JSONResponse:
    """Queues an answer for analysis and returns at once; the phone then
    follows the job's progress."""
    try:
        job, new = await jobs.create(db, user, body, settings)
    except jobs.DailyLimitReached as e:
        await db.commit()  # keeps last_seen_at
        raise HTTPException(
            status.HTTP_429_TOO_MANY_REQUESTS,
            detail={"code": "daily_limit", "limit": e.limit},
        )
    except ValueError:
        raise HTTPException(status.HTTP_409_CONFLICT, detail={"code": "id_taken"})
    await db.commit()
    out = await jobs.to_out(db, job)
    if not new:
        return JSONResponse(out.model_dump(mode="json", by_alias=True))
    wake()
    return out


@router.get("", response_model=AnalysesOut)
async def my_analyses(
    user: CurrentUser,
    db: Db,
    settings: AppSettings,
    ids: list[uuid.UUID] | None = Query(None, max_length=50),
    limit: int = Query(20, ge=1, le=50),
) -> AnalysesOut:
    """The learner's latest analyses, or the ones listed in ids."""
    found = await jobs.list_for(db, user, ids, limit)
    items = [await jobs.to_out(db, j) for j in found]
    left = await jobs.remaining_today(db, user, settings)
    await db.commit()
    return AnalysesOut(items=items, remaining_today=left)


@router.get("/{job_id}", response_model=AnalysisOut)
async def one_analysis(job_id: uuid.UUID, user: CurrentUser, db: Db) -> AnalysisOut:
    job = await jobs.get_for(db, user, job_id)
    if job is None:
        raise HTTPException(status.HTTP_404_NOT_FOUND, "No such analysis")
    out = await jobs.to_out(db, job)
    await db.commit()
    return out


@router.post("/{job_id}/cancel", status_code=status.HTTP_204_NO_CONTENT)
async def cancel_analysis(job_id: uuid.UUID, user: CurrentUser, db: Db) -> Response:
    job = await jobs.get_for(db, user, job_id)
    if job is None:
        raise HTTPException(status.HTTP_404_NOT_FOUND, "No such analysis")
    await jobs.cancel(db, job)
    await db.commit()
    return Response(status_code=status.HTTP_204_NO_CONTENT)
