"""Content commands.

    python -m app.cli seed-content            # hand-written bank of the app
    python -m app.cli release FILE.json       # a new release, as a draft
    python -m app.cli release FILE.json --publish
    python -m app.cli publish RELEASE_ID
    python -m app.cli releases

A release file has the body of POST /admin/releases (see
samples/release_demo.json). Publishing notifies every phone.
"""

import argparse
import asyncio
import json
import sys
from pathlib import Path

from sqlalchemy import select

from . import db
from .models import ContentItem, ContentRelease
from .schemas import ContentItemIn, ReleaseIn
from .services.content import (
    InvalidContent,
    classify,
    create_release,
    publish_release,
    release_counts,
)

# Only the original, hand-written items. The imported practice tests stay
# out of the server until their licence is confirmed.
DEFAULT_ASSETS = Path(__file__).resolve().parents[2] / "assets" / "content"

SECTIONS = [
    ("reading", "completeTheWords", "completeTheWords"),
    ("reading", "sets", "set"),
    ("listening", "sets", "set"),
    ("writing", "buildSentence", "buildSentence"),
    ("writing", "tasks", "writingTask"),
    ("speaking", "listenAndRepeat", "listenAndRepeat"),
    ("speaking", "interviews", "interview"),
]


def read_bank(folder: Path) -> list[ContentItemIn]:
    items = []
    for file, key, kind in SECTIONS:
        data = json.loads((folder / f"{file}.json").read_text(encoding="utf-8"))
        items += [ContentItemIn(kind=kind, payload=p) for p in data.get(key, [])]
    return items


async def seed_content(folder: Path) -> None:
    items = read_bank(folder)
    async with db.sessionmaker()() as s:
        existing = {
            i.id: (i.kind, i.payload)
            for i in (await s.scalars(select(ContentItem))).all()
        }
        changed = []
        for item in items:
            item_id = classify(item.kind, item.payload)[0]
            if existing.get(item_id) != (item.kind, item.payload):
                changed.append(item)
        if not changed:
            print(f"Up to date: {len(items)} items already on the server.")
            return
        release = await create_release(
            s,
            ReleaseIn(
                title="Banque d'exercices originale",
                notes=f"Seeded from {folder}",
                items=changed,
                publish=True,
            ),
        )
        await s.commit()
        print(f"Release {release.id} published with {len(changed)} items.")


async def release_from_file(path: Path, publish: bool) -> None:
    body = ReleaseIn.model_validate_json(path.read_text(encoding="utf-8"))
    if publish:
        body.publish = True
    async with db.sessionmaker()() as s:
        release = await create_release(s, body)
        await s.commit()
        items, courses = await release_counts(s, release.id)
        print(
            f"Release {release.id} ({release.status}): "
            f"{items} items, {courses} courses."
        )


async def publish(release_id: int) -> None:
    async with db.sessionmaker()() as s:
        release = await s.get(ContentRelease, release_id)
        if release is None:
            sys.exit(f"No release {release_id}.")
        await publish_release(s, release)
        await s.commit()
        print(f"Release {release_id} published.")


async def list_releases() -> None:
    async with db.sessionmaker()() as s:
        for r in (
            await s.scalars(select(ContentRelease).order_by(ContentRelease.id))
        ).all():
            items, courses = await release_counts(s, r.id)
            print(f"{r.id:>4}  {r.status:<9}  {items:>4} items  {courses:>3} courses  {r.title}")


def main() -> None:
    parser = argparse.ArgumentParser(prog="python -m app.cli")
    sub = parser.add_subparsers(dest="cmd", required=True)
    seed = sub.add_parser("seed-content", help="load the app's hand-written bank")
    seed.add_argument("--assets", type=Path, default=DEFAULT_ASSETS)
    rel = sub.add_parser("release", help="create a release from a JSON file")
    rel.add_argument("file", type=Path)
    rel.add_argument("--publish", action="store_true")
    pub = sub.add_parser("publish", help="publish a draft release")
    pub.add_argument("release_id", type=int)
    sub.add_parser("releases", help="list releases")
    args = parser.parse_args()

    async def run() -> None:
        try:
            match args.cmd:
                case "seed-content":
                    await seed_content(args.assets)
                case "release":
                    await release_from_file(args.file, args.publish)
                case "publish":
                    await publish(args.release_id)
                case "releases":
                    await list_releases()
        except InvalidContent as e:
            sys.exit(f"Invalid content: {e}")
        finally:
            await db.dispose()

    asyncio.run(run())


if __name__ == "__main__":
    main()
