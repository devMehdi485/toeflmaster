import asyncio
import json

import psycopg
from sqlalchemy import select

from app import db
from app.config import get_settings
from app.models import Device
from app.push import PushMessage, SendResult
from app.services.notifications import fan_out

from .conftest import ADMIN, bearer, sign_in
from .test_content import SAMPLE


class RecordingSender:
    def __init__(self, dead: set[str] = frozenset()):
        self.dead = dead
        self.messages: list[PushMessage] = []

    async def send(self, message: PushMessage) -> SendResult:
        self.messages.append(message)
        return SendResult.invalid_token if message.token in self.dead else SendResult.sent


async def register(client, pair, token, locale):
    r = await client.post(
        "/devices", headers=bearer(pair), json={"fcmToken": token, "locale": locale}
    )
    assert r.status_code == 204


async def test_publishing_wakes_the_listener():
    """The trigger calls pg_notify, whoever publishes."""
    async with await psycopg.AsyncConnection.connect(
        get_settings().psycopg_dsn, autocommit=True
    ) as conn:
        await conn.execute("LISTEN content_published")
        async with db.sessionmaker()() as s:
            from app.schemas import ReleaseIn
            from app.services.content import create_release

            await create_release(s, ReleaseIn.model_validate(SAMPLE | {"publish": True}))
            await s.commit()
        notify = await asyncio.wait_for(anext(conn.notifies()), timeout=5)
    payload = json.loads(notify.payload)
    assert payload["version"] == 1
    assert payload["notification_id"] == 1


async def test_fan_out_speaks_each_phones_language_and_drops_dead_tokens(client):
    fr = await sign_in(client, "fr", "fr@example.com")
    en = await sign_in(client, "en", "en@example.com")
    await register(client, fr, "token-fr-000001", "fr")
    await register(client, en, "token-en-000001", "en-US")
    await register(client, en, "token-dead-0001", "en")

    await client.post("/admin/releases", headers=ADMIN, json=SAMPLE | {"publish": True})
    sender = RecordingSender(dead={"token-dead-0001"})
    async with db.sessionmaker()() as s:
        report = await fan_out(s, 1, sender)
    assert (report.sent, report.removed_tokens) == (2, 1)

    by_token = {m.token: m for m in sender.messages}
    assert by_token["token-fr-000001"].title == "Nouveau contenu disponible"
    assert by_token["token-fr-000001"].body == (
        "1 nouvel exercice et 1 nouveau cours vous attendent."
    )
    assert by_token["token-en-000001"].body == "1 new exercise and 1 new lesson are ready."
    assert by_token["token-en-000001"].title == "New content available"
    assert by_token["token-en-000001"].data == {
        "kind": "content_release",
        "notificationId": "1",
        "version": "1",
    }
    async with db.sessionmaker()() as s:
        tokens = set((await s.scalars(select(Device.fcm_token))).all())
    assert tokens == {"token-fr-000001", "token-en-000001"}


async def test_in_app_list_and_read_state(client):
    pair = await sign_in(client)
    h = bearer(pair)
    await client.patch("/me", headers=h, json={"locale": "fr"})
    await client.post("/admin/releases", headers=ADMIN, json=SAMPLE | {"publish": True})

    out = (await client.get("/notifications", headers=h)).json()
    assert out["unread"] == 1
    n = out["items"][0]
    assert n["kind"] == "content_release" and n["read"] is False
    assert n["title"] == "Nouveau contenu disponible"
    assert n["data"]["version"] == 1

    r = await client.post("/notifications/read", headers=h, json={"ids": [n["id"]]})
    assert r.status_code == 204
    out = (await client.get("/notifications", headers=h)).json()
    assert out["unread"] == 0 and out["items"][0]["read"] is True


async def test_new_accounts_do_not_inherit_old_broadcasts(client):
    await client.post("/admin/releases", headers=ADMIN, json=SAMPLE | {"publish": True})
    await asyncio.sleep(0.01)
    late = await sign_in(client, "late", "late@example.com")
    out = (await client.get("/notifications", headers=bearer(late))).json()
    assert out == {"unread": 0, "items": []}


async def test_a_token_follows_the_last_account_on_the_phone(client):
    a = await sign_in(client, "a", "a@example.com")
    b = await sign_in(client, "b", "b@example.com")
    await register(client, a, "shared-token-01", "en")
    await register(client, b, "shared-token-01", "en")
    async with db.sessionmaker()() as s:
        devices = (await s.scalars(select(Device))).all()
    assert [str(d.user_id) for d in devices] == [b["user"]["id"]]

    r = await client.post(
        "/devices/unregister", headers=bearer(b), json={"fcmToken": "shared-token-01"}
    )
    assert r.status_code == 204
