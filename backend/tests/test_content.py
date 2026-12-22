import json
from pathlib import Path

import pytest

from app.cli import DEFAULT_ASSETS, read_bank
from app.services.content import InvalidContent, classify

from .conftest import ADMIN

SAMPLE = json.loads(
    (Path(__file__).parents[1] / "samples" / "release_demo.json").read_text()
)


async def test_drafts_stay_hidden_until_published(client):
    r = await client.post("/admin/releases", headers=ADMIN, json=SAMPLE)
    assert r.status_code == 201, r.text
    release = r.json()
    assert release["status"] == "draft"
    assert (release["items"], release["courses"]) == (1, 1)

    changes = (await client.get("/content/changes?since=0")).json()
    assert changes == {
        "version": 0,
        "items": [],
        "courses": [],
        "retiredItems": [],
        "retiredCourses": [],
    }

    r = await client.post(f"/admin/releases/{release['id']}/publish", headers=ADMIN)
    assert r.json()["status"] == "published"
    assert r.json()["publishedAt"]

    changes = (await client.get("/content/changes?since=0")).json()
    assert changes["version"] == release["id"]
    item = changes["items"][0]
    assert item["id"] == "rd-l2-cafeteria-survey"
    assert (item["skill"], item["taskType"], item["level"]) == ("reading", "readDailyLife", 2)
    assert item["payload"]["questions"][0]["answer"] == 0
    assert changes["courses"][0]["id"] == "reading-skim-then-scan"

    # Nothing new for a phone already at this version.
    v = changes["version"]
    later = (await client.get(f"/content/changes?since={v}")).json()
    assert later["items"] == [] and later["courses"] == []
    assert (await client.get("/content/version")).json() == {"version": v}


async def test_retiring_an_item_reaches_phones(client):
    first = (await client.post("/admin/releases", headers=ADMIN, json=SAMPLE | {"publish": True})).json()
    r = await client.post(
        "/admin/releases",
        headers=ADMIN,
        json={"title": "Cleanup", "retireItems": ["rd-l2-cafeteria-survey"], "publish": True},
    )
    assert r.status_code == 201
    changes = (await client.get(f"/content/changes?since={first['id']}")).json()
    assert changes["retiredItems"] == ["rd-l2-cafeteria-survey"]
    assert changes["items"] == []
    fresh = (await client.get("/content/changes?since=0")).json()
    assert fresh["items"] == [] and fresh["retiredItems"] == ["rd-l2-cafeteria-survey"]


async def test_admin_api_needs_the_key(client):
    assert (await client.get("/admin/releases")).status_code == 403
    r = await client.get("/admin/releases", headers={"X-Admin-Key": "wrong"})
    assert r.status_code == 403


async def test_invalid_items_are_refused(client):
    bad = {"title": "Bad", "items": [{"kind": "set", "payload": {"id": "x", "level": 9}}]}
    r = await client.post("/admin/releases", headers=ADMIN, json=bad)
    assert r.status_code == 422
    assert (await client.get("/admin/releases", headers=ADMIN)).json() == []


def test_classify_checks_the_task_type():
    with pytest.raises(InvalidContent):
        classify("writingTask", {"id": "w", "level": 2, "type": "readDailyLife"})
    assert classify("interview", {"id": "i", "level": 3})[1:] == ("speaking", "takeInterview", 3)


def test_the_apps_hand_written_bank_can_be_served():
    items = read_bank(DEFAULT_ASSETS)
    ids = [classify(i.kind, i.payload)[0] for i in items]
    assert len(ids) == len(set(ids)) > 40
    # The imported practice tests are not part of the seed.
    assert not any(i.startswith("pt") for i in ids)
