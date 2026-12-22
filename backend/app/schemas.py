"""Request and response bodies. Field names are camelCase on the wire, to
match the app's JSON."""

import uuid
from datetime import date, datetime
from typing import Any, Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator
from pydantic.alias_generators import to_camel

from .models import BLOCKERS, CONTENT_KINDS, SKILLS, TASK_TYPES

Skill = Literal["reading", "listening", "writing", "speaking"]
TaskType = Literal[TASK_TYPES]  # type: ignore[valid-type]
Blocker = Literal[BLOCKERS]  # type: ignore[valid-type]
ContentKind = Literal[CONTENT_KINDS]  # type: ignore[valid-type]

assert set(SKILLS) == {"reading", "listening", "writing", "speaking"}


class ApiModel(BaseModel):
    model_config = ConfigDict(
        alias_generator=to_camel, populate_by_name=True, from_attributes=True
    )


# ---- Auth -------------------------------------------------------------------


class GoogleLoginIn(ApiModel):
    id_token: str = Field(min_length=20)
    locale: str | None = Field(default=None, max_length=12)


class DevLoginIn(ApiModel):
    email: str = Field(min_length=3, max_length=200)
    display_name: str = Field(default="", max_length=100)


class RefreshIn(ApiModel):
    refresh_token: str = Field(min_length=20)


class UserOut(ApiModel):
    id: uuid.UUID
    email: str
    display_name: str
    avatar_url: str | None
    locale: str
    target_band: float | None
    exam_date: date | None
    created_at: datetime


class TokenPair(ApiModel):
    access_token: str
    refresh_token: str
    token_type: str = "bearer"
    expires_in: int
    user: UserOut


class ProfileUpdate(ApiModel):
    display_name: str | None = Field(default=None, max_length=100)
    locale: str | None = Field(default=None, max_length=12)
    target_band: float | None = Field(default=None, ge=1, le=6)
    exam_date: date | None = None


# ---- Devices ----------------------------------------------------------------


class DeviceIn(ApiModel):
    fcm_token: str = Field(min_length=10, max_length=4096)
    platform: Literal["android", "ios", "web"] = "android"
    locale: str = Field(default="en", max_length=12)
    app_version: str | None = Field(default=None, max_length=40)


class DeviceUnregisterIn(ApiModel):
    fcm_token: str = Field(min_length=10, max_length=4096)


# ---- Progress sync ----------------------------------------------------------


class SessionSync(ApiModel):
    id: uuid.UUID
    task_type: TaskType
    title: str = Field(max_length=300)
    content_ids: list[str] = Field(default_factory=list, max_length=200)
    level: int = Field(ge=1, le=5)
    band: float = Field(ge=0, le=6)
    points: float
    max_points: float
    blockers: list[Blocker] = Field(default_factory=list)
    feedback: dict[str, Any] | None = None
    is_diagnostic: bool = False
    created_at: datetime


class DiagnosticSync(ApiModel):
    id: uuid.UUID
    bands: dict[Skill, float]
    overall_band: float = Field(ge=1, le=6)
    score_120: int = Field(ge=0, le=120)
    blockers: list[Blocker] = Field(default_factory=list)
    created_at: datetime

    @field_validator("bands")
    @classmethod
    def _band_range(cls, v: dict[str, float]) -> dict[str, float]:
        if any(not 0 <= b <= 6 for b in v.values()):
            raise ValueError("bands are between 0 and 6")
        return v


class LevelSync(ApiModel):
    skill: Skill
    level: int = Field(ge=1, le=5)
    updated_at: datetime


class PlanDaySync(ApiModel):
    day: int = Field(ge=1, le=7)
    skill: Skill
    focus: str = Field(max_length=80)
    blocker: Blocker | None = None
    done: bool = False
    updated_at: datetime


class SyncIn(ApiModel):
    """What changed on the phone since the last sync, and the server cursor
    the phone got last time (null on the first sync)."""

    cursor: datetime | None = None
    sessions: list[SessionSync] = Field(default_factory=list, max_length=500)
    diagnostics: list[DiagnosticSync] = Field(default_factory=list, max_length=50)
    levels: list[LevelSync] = Field(default_factory=list, max_length=4)
    plan: list[PlanDaySync] = Field(default_factory=list, max_length=7)


class SyncOut(ApiModel):
    cursor: datetime
    sessions: list[SessionSync]
    diagnostics: list[DiagnosticSync]
    levels: list[LevelSync]
    plan: list[PlanDaySync]


# ---- Content ----------------------------------------------------------------


class ContentItemOut(ApiModel):
    id: str
    kind: ContentKind
    skill: Skill
    task_type: TaskType
    level: int
    is_premium: bool
    payload: dict[str, Any]


class CourseOut(ApiModel):
    id: str
    skill: Skill | None
    level: int | None
    locale: str
    title: str
    summary: str
    body: str
    position: int
    is_premium: bool


class ContentChangesOut(ApiModel):
    version: int
    items: list[ContentItemOut]
    courses: list[CourseOut]
    retired_items: list[str]
    retired_courses: list[str]


class ContentItemIn(ApiModel):
    kind: ContentKind
    payload: dict[str, Any]
    is_premium: bool = False


class CourseIn(ApiModel):
    id: str = Field(min_length=1, max_length=120, pattern=r"^[a-z0-9][a-z0-9-]*$")
    skill: Skill | None = None
    level: int | None = Field(default=None, ge=1, le=5)
    locale: str = "en"
    title: str = Field(min_length=1, max_length=200)
    summary: str = Field(default="", max_length=500)
    body: str = Field(min_length=1)
    position: int = 0
    is_premium: bool = False


class ReleaseIn(ApiModel):
    title: str = Field(min_length=1, max_length=200)
    notes: str = ""
    items: list[ContentItemIn] = Field(default_factory=list)
    courses: list[CourseIn] = Field(default_factory=list)
    retire_items: list[str] = Field(default_factory=list)
    retire_courses: list[str] = Field(default_factory=list)
    publish: bool = False


class ReleaseOut(ApiModel):
    id: int
    title: str
    notes: str
    status: str
    created_at: datetime
    published_at: datetime | None
    items: int = 0
    courses: int = 0


# ---- Notifications ----------------------------------------------------------


class NotificationOut(ApiModel):
    id: int
    kind: str
    title: str
    body: str
    data: dict[str, Any]
    created_at: datetime
    read: bool


class NotificationsOut(ApiModel):
    unread: int
    items: list[NotificationOut]


class MarkReadIn(ApiModel):
    ids: list[int] = Field(default_factory=list, max_length=500)
    all: bool = False


# ---- Plans and entitlements -------------------------------------------------


class PlanOut(ApiModel):
    code: str
    kind: str
    duration_days: int | None
    price_cents: int | None
    currency: str | None
    store_product_id: str | None
    features: dict[str, Any]


class EntitlementsOut(ApiModel):
    tier: Literal["free", "premium"]
    plan_code: str
    expires_at: datetime | None
    features: dict[str, Any]
