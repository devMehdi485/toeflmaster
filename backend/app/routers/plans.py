from fastapi import APIRouter
from sqlalchemy import select

from ..deps import Db
from ..models import Plan
from ..schemas import PlanOut

router = APIRouter(prefix="/plans", tags=["plans"])


@router.get("", response_model=list[PlanOut])
async def list_plans(db: Db) -> list[PlanOut]:
    """Plans on sale. Paid plans become active with billing (Phase 5)."""
    plans = (
        await db.scalars(select(Plan).where(Plan.active).order_by(Plan.duration_days))
    ).all()
    return [PlanOut.model_validate(p) for p in plans]
