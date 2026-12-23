"""Test setup: a fresh database migrated to head, and an HTTP client.

TEST_DATABASE_URL picks the server (default: the local `toefl` role); the
`*_test` database is dropped and recreated at the start of the run.
"""

import os
from collections.abc import AsyncIterator
from typing import Any

import psycopg
import pytest
from sqlalchemy.engine import make_url

TEST_URL = os.environ.get(
    "TEST_DATABASE_URL",
    "postgresql+psycopg://toefl:toefl@127.0.0.1:5432/toefl_master_test",
)
os.environ.update(
    DATABASE_URL=TEST_URL,
    ENV="test",
    JWT_SECRET="test-secret-test-secret-test-secret-123",
    DEV_LOGIN="true",
    ADMIN_API_KEY="admin-test-key",
    CONTENT_LISTENER="false",
    ANALYSIS_WORKER="false",
    ANALYSIS_DAILY_LIMIT="20",
    GOOGLE_CLIENT_IDS="test-client.apps.googleusercontent.com",
    FCM_PROJECT_ID="",
    FCM_CREDENTIALS_FILE="",
)

import httpx  # noqa: E402
from alembic import command  # noqa: E402
from alembic.config import Config  # noqa: E402
from sqlalchemy import text  # noqa: E402

from app import db  # noqa: E402
from app.deps import get_google_verifier  # noqa: E402
from app.main import app  # noqa: E402
from app.security import InvalidToken  # noqa: E402

ADMIN = {"X-Admin-Key": "admin-test-key"}
BACKEND = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def _recreate_database() -> None:
    url = make_url(TEST_URL)
    admin_dsn = url.set(drivername="postgresql", database="postgres").render_as_string(
        hide_password=False
    )
    with psycopg.connect(admin_dsn, autocommit=True) as conn:
        conn.execute(f'DROP DATABASE IF EXISTS "{url.database}" WITH (FORCE)')
        conn.execute(f'CREATE DATABASE "{url.database}"')


@pytest.fixture(scope="session", autouse=True)
def database() -> None:
    _recreate_database()
    cfg = Config(os.path.join(BACKEND, "alembic.ini"))
    cfg.set_main_option("script_location", os.path.join(BACKEND, "alembic"))
    cfg.attributes["url"] = TEST_URL
    command.upgrade(cfg, "head")


KEEP = {"plans", "alembic_version"}


@pytest.fixture(autouse=True)
async def clean_tables() -> AsyncIterator[None]:
    yield
    async with db.engine().begin() as conn:
        tables = (
            await conn.execute(
                text("SELECT tablename FROM pg_tables WHERE schemaname = 'public'")
            )
        ).scalars()
        names = ", ".join(f'"{t}"' for t in tables if t not in KEEP)
        await conn.execute(text(f"TRUNCATE {names} RESTART IDENTITY CASCADE"))
        await conn.execute(text("DELETE FROM subscriptions"))


class FakeGoogle:
    """Accepts tokens shaped like 'google-ok:<sub>:<email>'."""

    async def __call__(self, token: str) -> dict[str, Any]:
        parts = token.split(":")
        if len(parts) != 3 or parts[0] != "google-ok":
            raise InvalidToken("bad test token")
        return {
            "sub": parts[1],
            "email": parts[2],
            "email_verified": True,
            "name": parts[2].split("@")[0].title(),
            "iss": "https://accounts.google.com",
        }


@pytest.fixture
async def client() -> AsyncIterator[httpx.AsyncClient]:
    app.dependency_overrides[get_google_verifier] = lambda: FakeGoogle()
    transport = httpx.ASGITransport(app=app)
    async with httpx.AsyncClient(transport=transport, base_url="http://test") as c:
        yield c
    app.dependency_overrides.clear()


def google_token(sub: str = "sub-1", email: str = "amina@example.com") -> str:
    return f"google-ok:{sub}:{email}"


async def sign_in(
    client: httpx.AsyncClient, sub: str = "sub-1", email: str = "amina@example.com"
) -> dict[str, Any]:
    r = await client.post("/auth/google", json={"idToken": google_token(sub, email)})
    assert r.status_code == 200, r.text
    return r.json()


def bearer(pair: dict[str, Any]) -> dict[str, str]:
    return {"Authorization": f"Bearer {pair['accessToken']}"}
