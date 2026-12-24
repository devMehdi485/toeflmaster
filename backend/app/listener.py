"""Waits for PostgreSQL to announce published content, then pushes it.

The trigger on content_releases calls pg_notify('content_published', …).
Because the signal comes from the database, content published from the API,
the CLI or a plain SQL UPDATE all reach the phones the same way.
"""

import asyncio
import json
import logging

import psycopg

from .config import get_settings
from .db import sessionmaker
from .push import get_push_sender
from .services.notifications import fan_out

log = logging.getLogger(__name__)

CHANNEL = "content_published"


async def handle(payload: str) -> None:
    try:
        notification_id = int(json.loads(payload)["notification_id"])
    except (ValueError, KeyError, TypeError):
        log.warning("bad %s payload: %r", CHANNEL, payload)
        return
    async with sessionmaker()() as db:
        await fan_out(db, notification_id, get_push_sender())


async def listen_forever() -> None:
    dsn = get_settings().psycopg_dsn
    tasks: set[asyncio.Task] = set()
    while True:
        try:
            async with await psycopg.AsyncConnection.connect(
                dsn, autocommit=True
            ) as conn:
                await conn.execute(f"LISTEN {CHANNEL}")
                log.info("listening on %s", CHANNEL)
                async for notify in conn.notifies():
                    task = asyncio.create_task(handle(notify.payload))
                    tasks.add(task)
                    task.add_done_callback(tasks.discard)
        except asyncio.CancelledError:
            raise
        except Exception as e:  # reconnect after a lost connection
            log.warning("listener stopped (%s), retrying in 5 s", e)
            await asyncio.sleep(5)
