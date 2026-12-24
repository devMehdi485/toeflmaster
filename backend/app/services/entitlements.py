"""What the user's plan unlocks. Payments arrive in Phase 5; until then
every account is on the free plan unless a subscription row says otherwise
(for example one added by hand with provider 'manual')."""

from datetime import UTC, datetime

from sqlalchemy import or_, select
from sqlalchemy.ext.asyncio import AsyncSession

from ..models import Plan, Subscription, User
from ..schemas import EntitlementsOut


async def entitlements_for(db: AsyncSession, user: User) -> EntitlementsOut:
    now = datetime.now(UTC)
    row = (
        await db.execute(
            select(Subscription, Plan)
            .join(Plan, Plan.code == Subscription.plan_code)
            .where(
                Subscription.user_id == user.id,
                Subscription.status == "active",
                or_(Subscription.expires_at.is_(None), Subscription.expires_at > now),
            )
            .order_by(Subscription.expires_at.desc().nulls_first())
            .limit(1)
        )
    ).first()
    if row is not None:
        sub, plan = row
        return EntitlementsOut(
            tier="premium" if plan.kind != "free" else "free",
            plan_code=plan.code,
            expires_at=sub.expires_at,
            features=plan.features,
        )
    free = await db.get(Plan, "free")
    return EntitlementsOut(
        tier="free",
        plan_code="free",
        expires_at=None,
        features=free.features if free else {},
    )
