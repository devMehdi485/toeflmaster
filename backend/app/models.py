"""PostgreSQL schema.

Enumerations are TEXT columns with CHECK constraints rather than native enum
types, so adding a value only takes a new migration with one ALTER.
Ids of synced records (practice sessions, diagnostics) are UUIDs generated
on the phone, which makes every upload idempotent.
"""

import uuid
from datetime import date, datetime
from typing import Any

from sqlalchemy import (
    BigInteger,
    CheckConstraint,
    Date,
    DateTime,
    Float,
    ForeignKey,
    Identity,
    Index,
    Integer,
    MetaData,
    SmallInteger,
    Text,
    UniqueConstraint,
    func,
    text,
)
from sqlalchemy.dialects.postgresql import ARRAY, JSONB, UUID
from sqlalchemy.orm import DeclarativeBase, Mapped, mapped_column

SKILLS = ("reading", "listening", "writing", "speaking")

TASK_SKILL = {
    "completeTheWords": "reading",
    "readDailyLife": "reading",
    "readAcademicPassage": "reading",
    "listenChooseResponse": "listening",
    "listenConversation": "listening",
    "listenAnnouncement": "listening",
    "listenAcademicTalk": "listening",
    "buildSentence": "writing",
    "writeEmail": "writing",
    "academicDiscussion": "writing",
    "listenAndRepeat": "speaking",
    "takeInterview": "speaking",
}
TASK_TYPES = tuple(TASK_SKILL)

BLOCKERS = (
    "timeManagement",
    "fluency",
    "argumentation",
    "organization",
    "vocabulary",
    "grammar",
    "detailComprehension",
    "inference",
    "socialConventions",
    "intelligibility",
)

# Sections of the content bank, as in docs/CONTENT_FORMAT.md.
CONTENT_KINDS = (
    "completeTheWords",
    "set",
    "buildSentence",
    "writingTask",
    "listenAndRepeat",
    "interview",
)
PUBLICATION_STATUSES = ("draft", "published", "retired")
NOTIFICATION_KINDS = ("content_release", "system", "analysis_ready")
PLAN_KINDS = ("free", "subscription", "pass")
SUBSCRIPTION_STATUSES = ("active", "expired", "cancelled", "refunded")
PAYMENT_PROVIDERS = ("google_play", "stripe", "revenuecat", "manual")
JOB_STATUSES = ("queued", "running", "succeeded", "failed", "cancelled")
JOB_STAGES = ("queued", "analysing", "saving", "done", "failed", "cancelled")
# The tasks the analysis engine scores; the others are scored on the phone.
ANALYSED_TASKS = ("writeEmail", "academicDiscussion", "takeInterview")


def _in(column: str, values: tuple[str, ...]) -> str:
    quoted = ", ".join(f"'{v}'" for v in values)
    return f"{column} IN ({quoted})"


class Base(DeclarativeBase):
    metadata = MetaData(
        naming_convention={
            "ix": "ix_%(table_name)s_%(column_0_N_name)s",
            "uq": "uq_%(table_name)s_%(column_0_N_name)s",
            "ck": "ck_%(table_name)s_%(constraint_name)s",
            "fk": "fk_%(table_name)s_%(column_0_name)s_%(referred_table_name)s",
            "pk": "pk_%(table_name)s",
        }
    )
    type_annotation_map = {
        uuid.UUID: UUID(as_uuid=True),
        datetime: DateTime(timezone=True),
        dict[str, Any]: JSONB,
        list[str]: ARRAY(Text),
        str: Text,
    }


def _uuid_pk() -> Mapped[uuid.UUID]:
    return mapped_column(primary_key=True, server_default=func.gen_random_uuid())


def _created() -> Mapped[datetime]:
    return mapped_column(server_default=func.now())


def _user_fk(
    *, primary_key: bool = False, nullable: bool = False, index: bool = True
) -> Mapped[Any]:
    """FK to users. Pass index=False when a composite index starts with it."""
    return mapped_column(
        ForeignKey("users.id", ondelete="CASCADE"),
        primary_key=primary_key,
        nullable=nullable,
        index=index and not primary_key,
    )


# ---- Accounts -------------------------------------------------------------


class User(Base):
    __tablename__ = "users"
    __table_args__ = (
        CheckConstraint(
            "target_band IS NULL OR target_band BETWEEN 1 AND 6", name="target_band"
        ),
    )

    id: Mapped[uuid.UUID] = _uuid_pk()
    google_sub: Mapped[str] = mapped_column(unique=True)
    email: Mapped[str] = mapped_column(index=True)
    display_name: Mapped[str] = mapped_column(server_default="")
    avatar_url: Mapped[str | None]
    locale: Mapped[str] = mapped_column(server_default="en")
    target_band: Mapped[float | None] = mapped_column(Float)
    exam_date: Mapped[date | None] = mapped_column(Date)
    created_at: Mapped[datetime] = _created()
    updated_at: Mapped[datetime] = mapped_column(
        server_default=func.now(), onupdate=func.now()
    )
    last_seen_at: Mapped[datetime | None]


class RefreshToken(Base):
    """Opaque refresh tokens, stored as SHA-256 hashes.

    Every refresh revokes the token and issues a new one in the same family.
    Presenting a revoked token again means it leaked: the whole family is
    revoked.
    """

    __tablename__ = "refresh_tokens"

    id: Mapped[uuid.UUID] = _uuid_pk()
    user_id: Mapped[uuid.UUID] = _user_fk()
    family_id: Mapped[uuid.UUID] = mapped_column(index=True)
    token_hash: Mapped[str] = mapped_column(unique=True)
    expires_at: Mapped[datetime]
    revoked_at: Mapped[datetime | None]
    user_agent: Mapped[str | None]
    created_at: Mapped[datetime] = _created()


class Device(Base):
    """A phone that receives push notifications."""

    __tablename__ = "devices"
    __table_args__ = (
        CheckConstraint(_in("platform", ("android", "ios", "web")), name="platform"),
    )

    id: Mapped[uuid.UUID] = _uuid_pk()
    user_id: Mapped[uuid.UUID] = _user_fk()
    fcm_token: Mapped[str] = mapped_column(unique=True)
    platform: Mapped[str] = mapped_column(server_default="android")
    locale: Mapped[str] = mapped_column(server_default="en")
    app_version: Mapped[str | None]
    created_at: Mapped[datetime] = _created()
    last_seen_at: Mapped[datetime] = mapped_column(server_default=func.now())


# ---- Progress (synced from the phone) ---------------------------------------


class SkillLevel(Base):
    """Adaptive level 1–5 per skill. Last write wins on updated_at."""

    __tablename__ = "skill_levels"
    __table_args__ = (
        CheckConstraint(_in("skill", SKILLS), name="skill"),
        CheckConstraint("level BETWEEN 1 AND 5", name="level"),
    )

    user_id: Mapped[uuid.UUID] = _user_fk(primary_key=True)
    skill: Mapped[str] = mapped_column(primary_key=True)
    level: Mapped[int] = mapped_column(SmallInteger)
    updated_at: Mapped[datetime]


class PracticeSession(Base):
    """One finished task or series. Append-only."""

    __tablename__ = "practice_sessions"
    __table_args__ = (
        CheckConstraint(_in("skill", SKILLS), name="skill"),
        CheckConstraint(_in("task_type", TASK_TYPES), name="task_type"),
        CheckConstraint("band BETWEEN 0 AND 6", name="band"),
        Index("ix_practice_sessions_user_received", "user_id", "received_at"),
    )

    id: Mapped[uuid.UUID] = mapped_column(primary_key=True)
    user_id: Mapped[uuid.UUID] = _user_fk(index=False)
    skill: Mapped[str]
    task_type: Mapped[str]
    title: Mapped[str]
    content_ids: Mapped[list[str]] = mapped_column(server_default="{}")
    level: Mapped[int] = mapped_column(SmallInteger)
    band: Mapped[float] = mapped_column(Float)
    points: Mapped[float] = mapped_column(Float)
    max_points: Mapped[float] = mapped_column(Float)
    blockers: Mapped[list[str]] = mapped_column(server_default="{}")
    feedback: Mapped[dict[str, Any] | None]
    is_diagnostic: Mapped[bool] = mapped_column(server_default=text("false"))
    created_at: Mapped[datetime]
    received_at: Mapped[datetime] = mapped_column(server_default=func.now())


class Diagnostic(Base):
    """Result of a placement test: band per skill and the overall estimate."""

    __tablename__ = "diagnostics"
    __table_args__ = (
        CheckConstraint("overall_band BETWEEN 1 AND 6", name="overall_band"),
        CheckConstraint("score_120 BETWEEN 0 AND 120", name="score_120"),
        Index("ix_diagnostics_user_received", "user_id", "received_at"),
    )

    id: Mapped[uuid.UUID] = mapped_column(primary_key=True)
    user_id: Mapped[uuid.UUID] = _user_fk(index=False)
    bands: Mapped[dict[str, Any]]
    overall_band: Mapped[float] = mapped_column(Float)
    score_120: Mapped[int] = mapped_column(SmallInteger)
    blockers: Mapped[list[str]] = mapped_column(server_default="{}")
    created_at: Mapped[datetime]
    received_at: Mapped[datetime] = mapped_column(server_default=func.now())


class PlanDay(Base):
    """The current 7-day revision plan. Last write wins on updated_at."""

    __tablename__ = "plan_days"
    __table_args__ = (
        CheckConstraint("day BETWEEN 1 AND 7", name="day"),
        CheckConstraint(_in("skill", SKILLS), name="skill"),
    )

    user_id: Mapped[uuid.UUID] = _user_fk(primary_key=True)
    day: Mapped[int] = mapped_column(SmallInteger, primary_key=True)
    skill: Mapped[str]
    focus: Mapped[str]
    blocker: Mapped[str | None]
    done: Mapped[bool] = mapped_column(server_default=text("false"))
    updated_at: Mapped[datetime]


# ---- Content bank -----------------------------------------------------------


class ContentRelease(Base):
    """A batch of new or changed content. Its id is the content version.

    Publishing a release (status draft -> published) fires the trigger
    `content_release_published`, which publishes its items and courses,
    records a broadcast notification and calls pg_notify so the server sends
    the pushes.
    """

    __tablename__ = "content_releases"
    __table_args__ = (
        CheckConstraint(_in("status", ("draft", "published")), name="status"),
    )

    id: Mapped[int] = mapped_column(Integer, Identity(), primary_key=True)
    title: Mapped[str]
    notes: Mapped[str] = mapped_column(server_default="")
    status: Mapped[str] = mapped_column(server_default="draft")
    created_at: Mapped[datetime] = _created()
    published_at: Mapped[datetime | None]


class ContentItem(Base):
    """One bank item. `payload` is the item's JSON in the app's format."""

    __tablename__ = "content_items"
    __table_args__ = (
        CheckConstraint(_in("kind", CONTENT_KINDS), name="kind"),
        CheckConstraint(_in("skill", SKILLS), name="skill"),
        CheckConstraint(_in("task_type", TASK_TYPES), name="task_type"),
        CheckConstraint("level BETWEEN 1 AND 5", name="level"),
        CheckConstraint(_in("status", PUBLICATION_STATUSES), name="status"),
    )

    id: Mapped[str] = mapped_column(primary_key=True)
    kind: Mapped[str]
    skill: Mapped[str]
    task_type: Mapped[str]
    level: Mapped[int] = mapped_column(SmallInteger)
    payload: Mapped[dict[str, Any]]
    is_premium: Mapped[bool] = mapped_column(server_default=text("false"))
    status: Mapped[str] = mapped_column(server_default="draft")
    release_id: Mapped[int] = mapped_column(
        ForeignKey("content_releases.id"), index=True
    )
    created_at: Mapped[datetime] = _created()
    updated_at: Mapped[datetime] = mapped_column(
        server_default=func.now(), onupdate=func.now()
    )


class Course(Base):
    """A short lesson (method, strategy, grammar point)."""

    __tablename__ = "courses"
    __table_args__ = (
        CheckConstraint(f"skill IS NULL OR {_in('skill', SKILLS)}", name="skill"),
        CheckConstraint("level IS NULL OR level BETWEEN 1 AND 5", name="level"),
        CheckConstraint(_in("status", PUBLICATION_STATUSES), name="status"),
    )

    id: Mapped[str] = mapped_column(primary_key=True)
    skill: Mapped[str | None]
    level: Mapped[int | None] = mapped_column(SmallInteger)
    locale: Mapped[str] = mapped_column(server_default="en")
    title: Mapped[str]
    summary: Mapped[str] = mapped_column(server_default="")
    body: Mapped[str]
    position: Mapped[int] = mapped_column(Integer, server_default="0")
    is_premium: Mapped[bool] = mapped_column(server_default=text("false"))
    status: Mapped[str] = mapped_column(server_default="draft")
    release_id: Mapped[int] = mapped_column(
        ForeignKey("content_releases.id"), index=True
    )
    created_at: Mapped[datetime] = _created()
    updated_at: Mapped[datetime] = mapped_column(
        server_default=func.now(), onupdate=func.now()
    )


# ---- Notifications ----------------------------------------------------------


class Notification(Base):
    """In-app notification. A null user_id is a broadcast to everyone."""

    __tablename__ = "notifications"
    __table_args__ = (CheckConstraint(_in("kind", NOTIFICATION_KINDS), name="kind"),)

    id: Mapped[int] = mapped_column(BigInteger, Identity(), primary_key=True)
    user_id: Mapped[uuid.UUID | None] = _user_fk(nullable=True)
    kind: Mapped[str]
    data: Mapped[dict[str, Any]] = mapped_column(server_default="{}")
    created_at: Mapped[datetime] = mapped_column(server_default=func.now(), index=True)


class NotificationRead(Base):
    __tablename__ = "notification_reads"

    user_id: Mapped[uuid.UUID] = _user_fk(primary_key=True)
    notification_id: Mapped[int] = mapped_column(
        BigInteger,
        ForeignKey("notifications.id", ondelete="CASCADE"),
        primary_key=True,
    )
    read_at: Mapped[datetime] = mapped_column(server_default=func.now())


# ---- Plans and subscriptions (billing comes in Phase 5) ----------------------


class Plan(Base):
    __tablename__ = "plans"
    __table_args__ = (CheckConstraint(_in("kind", PLAN_KINDS), name="kind"),)

    code: Mapped[str] = mapped_column(primary_key=True)
    kind: Mapped[str]
    duration_days: Mapped[int | None] = mapped_column(Integer)
    price_cents: Mapped[int | None] = mapped_column(Integer)
    currency: Mapped[str | None]
    store_product_id: Mapped[str | None]
    features: Mapped[dict[str, Any]] = mapped_column(server_default="{}")
    active: Mapped[bool] = mapped_column(server_default=text("true"))


class Subscription(Base):
    __tablename__ = "subscriptions"
    __table_args__ = (
        CheckConstraint(_in("status", SUBSCRIPTION_STATUSES), name="status"),
        CheckConstraint(_in("provider", PAYMENT_PROVIDERS), name="provider"),
        UniqueConstraint("provider", "provider_ref"),
    )

    id: Mapped[uuid.UUID] = _uuid_pk()
    user_id: Mapped[uuid.UUID] = _user_fk()
    plan_code: Mapped[str] = mapped_column(ForeignKey("plans.code"))
    status: Mapped[str]
    provider: Mapped[str]
    provider_ref: Mapped[str | None]
    started_at: Mapped[datetime]
    expires_at: Mapped[datetime | None]
    auto_renew: Mapped[bool] = mapped_column(server_default=text("false"))
    created_at: Mapped[datetime] = _created()
    updated_at: Mapped[datetime] = mapped_column(
        server_default=func.now(), onupdate=func.now()
    )


# ---- AI analyses ------------------------------------------------------------


class AnalysisJob(Base):
    """A Writing or Speaking analysis run in the background.

    The id is generated on the phone, so sending the same answer twice
    (lost reply, retry) creates one job. `engine` records which analysis
    engine ran it, for internal use only: the API never returns it.
    """

    __tablename__ = "analysis_jobs"
    __table_args__ = (
        CheckConstraint(_in("status", JOB_STATUSES), name="status"),
        CheckConstraint(_in("stage", JOB_STAGES), name="stage"),
        CheckConstraint(_in("task_type", TASK_TYPES), name="task_type"),
        CheckConstraint("progress BETWEEN 0 AND 100", name="progress"),
        Index("ix_analysis_jobs_user_created", "user_id", "created_at"),
        Index(
            "ix_analysis_jobs_queue",
            "status",
            "run_after",
            "created_at",
            postgresql_where=text("status IN ('queued', 'running')"),
        ),
    )

    id: Mapped[uuid.UUID] = _uuid_pk()
    user_id: Mapped[uuid.UUID] = _user_fk(index=False)
    session_id: Mapped[uuid.UUID | None]
    task_type: Mapped[str]
    status: Mapped[str] = mapped_column(server_default="queued")
    stage: Mapped[str] = mapped_column(server_default="queued")
    progress: Mapped[int] = mapped_column(SmallInteger, server_default="0")
    input: Mapped[dict[str, Any]]
    result: Mapped[dict[str, Any] | None]
    error: Mapped[str | None]
    engine: Mapped[str | None]
    attempts: Mapped[int] = mapped_column(SmallInteger, server_default="0")
    run_after: Mapped[datetime] = mapped_column(server_default=func.now())
    created_at: Mapped[datetime] = _created()
    # Also the worker's heartbeat while it runs the job.
    updated_at: Mapped[datetime] = mapped_column(
        server_default=func.now(), onupdate=func.now()
    )
    finished_at: Mapped[datetime | None]
