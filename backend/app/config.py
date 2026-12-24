"""Server settings, read from the environment and from `.env`."""

from functools import lru_cache
from typing import Annotated

from pydantic import field_validator, model_validator
from pydantic_settings import BaseSettings, NoDecode, SettingsConfigDict

DEFAULT_SECRET = "change-me"


class Settings(BaseSettings):
    model_config = SettingsConfigDict(
        env_file=".env", env_file_encoding="utf-8", extra="ignore"
    )

    env: str = "dev"
    database_url: str = "postgresql+psycopg://toefl:toefl@127.0.0.1:5432/toefl_master"

    jwt_secret: str = DEFAULT_SECRET
    access_token_minutes: int = 15
    refresh_token_days: int = 30

    google_client_ids: Annotated[list[str], NoDecode] = []
    dev_login: bool = False
    admin_api_key: str | None = None

    fcm_project_id: str | None = None
    fcm_credentials_file: str | None = None

    content_listener: bool = True
    media_dir: str = "media"

    # The analysis engine: an open-source model behind an OpenAI-compatible
    # server (Ollama, llama.cpp, vLLM, or a host that serves open models).
    # Its name stays on the server; the app never shows it.
    analysis_engine_url: str = "http://127.0.0.1:11434/v1"
    analysis_engine_model: str = "gemma4:e4b"
    analysis_engine_key: str | None = None
    # Constrain the reply to the feedback JSON schema. Turn off for a
    # server that rejects response_format.
    analysis_json_schema: bool = True
    # Runs the queue inside this API process.
    analysis_worker: bool = True
    # Analyses run at the same time (one per model instance is usual).
    analysis_concurrency: int = 1
    # A slow CPU-only model can take minutes per answer.
    analysis_timeout_seconds: int = 900
    analysis_max_attempts: int = 3
    # Server analyses per learner per day (UTC) on the free plan; 0 = no
    # limit. Plans with unlimitedAnalyses are never limited.
    analysis_daily_limit: int = 3

    @field_validator("database_url")
    @classmethod
    def _psycopg_driver(cls, v: str) -> str:
        # Hosts such as Supabase and Render give a plain postgresql:// (or
        # postgres://) URL. SQLAlchemy needs the psycopg driver in it.
        for prefix in ("postgresql://", "postgres://"):
            if v.startswith(prefix):
                return "postgresql+psycopg://" + v.removeprefix(prefix)
        return v

    @field_validator("google_client_ids", mode="before")
    @classmethod
    def _split(cls, v: object) -> object:
        if isinstance(v, str):
            return [p.strip() for p in v.split(",") if p.strip()]
        return v

    @model_validator(mode="after")
    def _safe_in_prod(self) -> "Settings":
        if self.env == "prod":
            if self.jwt_secret == DEFAULT_SECRET or len(self.jwt_secret) < 32:
                raise ValueError("Set a long random JWT_SECRET in production.")
            if self.dev_login:
                raise ValueError("DEV_LOGIN must be off in production.")
        return self

    @property
    def psycopg_dsn(self) -> str:
        """The URL without SQLAlchemy's driver suffix, for raw psycopg."""
        return self.database_url.replace("postgresql+psycopg://", "postgresql://")

    @property
    def push_configured(self) -> bool:
        return bool(self.fcm_project_id and self.fcm_credentials_file)


@lru_cache
def get_settings() -> Settings:
    return Settings()
