"""Settings read from the environment."""

from app.config import Settings


def test_a_hosted_database_url_gets_the_psycopg_driver() -> None:
    # The forms Supabase and Render give, and the one this server writes.
    for url in (
        "postgresql://user:pw@host:5432/postgres",
        "postgres://user:pw@host:5432/postgres",
        "postgresql+psycopg://user:pw@host:5432/postgres",
    ):
        s = Settings(_env_file=None, database_url=url)
        assert s.database_url == "postgresql+psycopg://user:pw@host:5432/postgres"
        assert s.psycopg_dsn == "postgresql://user:pw@host:5432/postgres"
