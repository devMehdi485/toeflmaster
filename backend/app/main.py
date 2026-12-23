"""TOEFL MASTER API.

Run: uvicorn app.main:app --reload   (docs at http://127.0.0.1:8000/docs)
"""

import asyncio
import contextlib
import logging
from collections.abc import AsyncIterator
from pathlib import Path

from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles

from . import db
from .analysis.worker import Worker
from .config import get_settings
from .gzip_request import GzipRequestMiddleware
from .listener import listen_forever
from .routers import (
    admin,
    analyses,
    auth,
    content,
    devices,
    me,
    notifications,
    plans,
    sync,
)

logging.basicConfig(level=logging.INFO, format="%(levelname)s %(name)s: %(message)s")


@contextlib.asynccontextmanager
async def lifespan(_: FastAPI) -> AsyncIterator[None]:
    settings = get_settings()
    tasks = []
    if settings.content_listener:
        tasks.append(asyncio.create_task(listen_forever()))
    if settings.analysis_worker:
        tasks.append(asyncio.create_task(Worker().run_forever()))
    yield
    for task in tasks:
        task.cancel()
        with contextlib.suppress(asyncio.CancelledError):
            await task
    await db.dispose()


def create_app() -> FastAPI:
    settings = get_settings()
    app = FastAPI(
        title="TOEFL MASTER API",
        version="2.0.0",
        lifespan=lifespan,
        docs_url=None if settings.env == "prod" else "/docs",
        redoc_url=None,
    )
    app.add_middleware(GzipRequestMiddleware)
    for r in (auth, me, devices, sync, content, notifications, plans, analyses, admin):
        app.include_router(r.router)

    @app.get("/health", tags=["meta"])
    async def health() -> dict[str, str]:
        return {"status": "ok"}

    media = Path(settings.media_dir)
    media.mkdir(parents=True, exist_ok=True)
    app.mount("/media", StaticFiles(directory=media), name="media")
    return app


app = create_app()
