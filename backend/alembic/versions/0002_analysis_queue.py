"""analysis queue: attempts, retry time, worker heartbeat

Revision ID: 0002
Revises: 0001
Create Date: 2026-12-23 12:00:00
"""

from collections.abc import Sequence

import sqlalchemy as sa
from alembic import op

revision: str = "0002"
down_revision: str | None = "0001"
branch_labels: str | Sequence[str] | None = None
depends_on: str | Sequence[str] | None = None

STAGES = ("queued", "analysing", "saving", "done", "failed", "cancelled")


def upgrade() -> None:
    op.add_column(
        "analysis_jobs",
        sa.Column("attempts", sa.SmallInteger(), server_default="0", nullable=False),
    )
    # A failed attempt waits before the next one; a new job runs at once.
    op.add_column(
        "analysis_jobs",
        sa.Column(
            "run_after",
            sa.DateTime(timezone=True),
            server_default=sa.text("now()"),
            nullable=False,
        ),
    )
    quoted = ", ".join(f"'{s}'" for s in STAGES)
    op.create_check_constraint(
        op.f("ck_analysis_jobs_stage"), "analysis_jobs", f"stage IN ({quoted})"
    )
    # The worker only ever looks at waiting and running jobs.
    op.create_index(
        "ix_analysis_jobs_queue",
        "analysis_jobs",
        ["status", "run_after", "created_at"],
        postgresql_where=sa.text("status IN ('queued', 'running')"),
    )


def downgrade() -> None:
    op.drop_index("ix_analysis_jobs_queue", table_name="analysis_jobs")
    op.drop_constraint(op.f("ck_analysis_jobs_stage"), "analysis_jobs", type_="check")
    op.drop_column("analysis_jobs", "run_after")
    op.drop_column("analysis_jobs", "attempts")
