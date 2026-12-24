from datetime import UTC, datetime, timedelta

from app import db
from app.models import Subscription

from .conftest import bearer, sign_in


async def add_subscription(user_id: str, plan: str, expires_in_days: int) -> None:
    now = datetime.now(UTC)
    async with db.sessionmaker()() as s:
        s.add(
            Subscription(
                user_id=user_id,
                plan_code=plan,
                status="active",
                provider="manual",
                provider_ref=f"test-{plan}-{expires_in_days}",
                started_at=now - timedelta(days=1),
                expires_at=now + timedelta(days=expires_in_days),
            )
        )
        await s.commit()


async def test_only_the_free_plan_is_on_sale_before_billing(client):
    plans = (await client.get("/plans")).json()
    assert [p["code"] for p in plans] == ["free"]


async def test_entitlements_follow_active_subscriptions(client):
    pair = await sign_in(client)
    h = bearer(pair)
    free = (await client.get("/me/entitlements", headers=h)).json()
    assert free["tier"] == "free"
    assert free["features"]["fullSimulations"] is False

    await add_subscription(pair["user"]["id"], "exam_pass_1m", expires_in_days=-1)
    assert (await client.get("/me/entitlements", headers=h)).json()["tier"] == "free"

    await add_subscription(pair["user"]["id"], "exam_pass_3m", expires_in_days=80)
    ent = (await client.get("/me/entitlements", headers=h)).json()
    assert ent["tier"] == "premium"
    assert ent["planCode"] == "exam_pass_3m"
    assert ent["features"]["unlimitedAnalyses"] is True
