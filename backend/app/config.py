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
