import uuid

from .conftest import bearer, sign_in


def session(**over):
    return {
        "id": str(uuid.uuid4()),
        "taskType": "readDailyLife",
        "title": "Library Notice",
        "contentIds": ["rd-l1-library-notice"],
        "level": 2,
        "band": 4.5,
        "points": 3,
        "maxPoints": 4,
        "blockers": ["inference"],
        "createdAt": "2026-12-20T10:00:00Z",
    } | over


async def test_first_sync_uploads_and_returns_everything(client):
    h = bearer(await sign_in(client))
    s1 = session()
    s2 = session(
        taskType="writeEmail",
        band=4.0,
        points=3.5,
        maxPoints=5,
        feedback={"taskScore": 3.5, "strengths": [], "improvements": []},
    )
    body = {
        "sessions": [s1, s2],
        "diagnostics": [
            {
                "id": str(uuid.uuid4()),
                "bands": {"reading": 4.5, "listening": 4, "writing": 3.5, "speaking": 4},
                "overallBand": 4.0,
                "score120": 72,
                "blockers": ["grammar"],
                "createdAt": "2026-12-19T09:00:00Z",
            }
        ],
        "levels": [{"skill": "reading", "level": 3, "updatedAt": "2026-12-20T10:00:00Z"}],
        "plan": [
            {
                "day": d,
                "skill": "writing",
                "focus": "structure",
                "blocker": "organization",
                "updatedAt": "2026-12-20T10:00:00Z",
            }
            for d in range(1, 8)
        ],
    }
    r = await client.post("/sync", headers=h, json=body)
    assert r.status_code == 200, r.text
    out = r.json()
    assert {s["id"] for s in out["sessions"]} == {s1["id"], s2["id"]}
    assert out["diagnostics"][0]["score120"] == 72
    assert [(lv["skill"], lv["level"]) for lv in out["levels"]] == [("reading", 3)]
    assert len(out["plan"]) == 7
    assert out["cursor"]


async def test_resending_is_harmless_and_other_devices_get_the_data(client):
    pair = await sign_in(client)
    h = bearer(pair)
    s1 = session()
    await client.post("/sync", headers=h, json={"sessions": [s1]})
    r = await client.post("/sync", headers=h, json={"sessions": [s1]})
    assert [s["id"] for s in r.json()["sessions"]] == [s1["id"]]

    # A second phone signing in to the same account restores the history.
    other = bearer(await sign_in(client))
    r = await client.post("/sync", headers=other, json={})
    assert [s["id"] for s in r.json()["sessions"]] == [s1["id"]]


async def test_users_never_see_each_others_progress(client):
    a = bearer(await sign_in(client, "a", "a@example.com"))
    b = bearer(await sign_in(client, "b", "b@example.com"))
    await client.post("/sync", headers=a, json={"sessions": [session()]})
    r = await client.post("/sync", headers=b, json={})
    assert r.json()["sessions"] == []


async def test_levels_and_plan_keep_the_latest_write(client):
    h = bearer(await sign_in(client))
    newer = {"skill": "speaking", "level": 4, "updatedAt": "2026-12-21T10:00:00Z"}
    older = {"skill": "speaking", "level": 2, "updatedAt": "2026-12-20T10:00:00Z"}
    await client.post("/sync", headers=h, json={"levels": [newer]})
    r = await client.post("/sync", headers=h, json={"levels": [older]})
    assert r.json()["levels"][0]["level"] == 4

    day = {"day": 1, "skill": "reading", "focus": "skim", "done": False,
           "updatedAt": "2026-12-21T10:00:00Z"}
    await client.post("/sync", headers=h, json={"plan": [day]})
    done = day | {"done": True, "updatedAt": "2026-12-21T11:00:00Z"}
    r = await client.post("/sync", headers=h, json={"plan": [done]})
    assert r.json()["plan"][0]["done"] is True


async def test_cursor_limits_what_comes_back(client):
    h = bearer(await sign_in(client))
    r = await client.post("/sync", headers=h, json={"sessions": [session()]})
    # The cursor trails server time by a safety margin, so a session synced
    # a moment ago can come back once more; the phone ignores duplicates.
    cursor = r.json()["cursor"]
    r = await client.post("/sync", headers=h, json={"cursor": cursor})
    assert len(r.json()["sessions"]) <= 1
    r = await client.post("/sync", headers=h, json={"cursor": "2999-01-01T00:00:00Z"})
    assert r.json()["sessions"] == []


async def test_invalid_records_are_rejected(client):
    h = bearer(await sign_in(client))
    bad = session(taskType="karaoke")
    assert (await client.post("/sync", headers=h, json={"sessions": [bad]})).status_code == 422
    bad = session(band=7)
    assert (await client.post("/sync", headers=h, json={"sessions": [bad]})).status_code == 422


async def test_reset_deletes_the_progress_but_keeps_the_account(client):
    h = bearer(await sign_in(client))
    await client.post(
        "/sync",
        headers=h,
        json={
            "sessions": [session()],
            "levels": [{"skill": "reading", "level": 3, "updatedAt": "2026-12-20T10:00:00Z"}],
        },
    )
    assert (await client.post("/sync/reset", headers=h)).status_code == 204
    out = (await client.post("/sync", headers=h, json={})).json()
    assert out["sessions"] == [] and out["levels"] == []
    assert (await client.get("/me", headers=h)).status_code == 200
