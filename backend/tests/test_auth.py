from app.config import Settings, get_settings
from app.main import app

from .conftest import bearer, google_token, sign_in


async def test_google_sign_in_creates_the_account_once(client):
    first = await sign_in(client)
    again = await sign_in(client)
    assert first["user"]["id"] == again["user"]["id"]
    assert first["user"]["email"] == "amina@example.com"
    assert first["tokenType"] == "bearer"

    me = await client.get("/me", headers=bearer(first))
    assert me.status_code == 200
    assert me.json()["displayName"] == "Amina"


async def test_a_bad_google_token_is_refused(client):
    r = await client.post("/auth/google", json={"idToken": "x" * 40})
    assert r.status_code == 401


async def test_protected_routes_need_a_valid_token(client):
    assert (await client.get("/me")).status_code == 401
    r = await client.get("/me", headers={"Authorization": "Bearer nope"})
    assert r.status_code == 401


async def test_refresh_rotates_and_detects_reuse(client):
    pair = await sign_in(client)
    r = await client.post("/auth/refresh", json={"refreshToken": pair["refreshToken"]})
    assert r.status_code == 200
    new = r.json()
    assert new["refreshToken"] != pair["refreshToken"]

    # Replaying the old token revokes the whole family, the new one included.
    replay = await client.post(
        "/auth/refresh", json={"refreshToken": pair["refreshToken"]}
    )
    assert replay.status_code == 401
    after = await client.post("/auth/refresh", json={"refreshToken": new["refreshToken"]})
    assert after.status_code == 401


async def test_logout_revokes_the_refresh_token(client):
    pair = await sign_in(client)
    r = await client.post("/auth/logout", json={"refreshToken": pair["refreshToken"]})
    assert r.status_code == 204
    r = await client.post("/auth/refresh", json={"refreshToken": pair["refreshToken"]})
    assert r.status_code == 401


async def test_profile_update_and_account_deletion(client):
    pair = await sign_in(client)
    h = bearer(pair)
    r = await client.patch(
        "/me", headers=h, json={"targetBand": 5.5, "locale": "fr", "examDate": "2027-03-01"}
    )
    assert r.status_code == 200
    assert r.json()["targetBand"] == 5.5
    assert r.json()["examDate"] == "2027-03-01"

    assert (await client.patch("/me", headers=h, json={"targetBand": 9})).status_code == 422

    assert (await client.delete("/me", headers=h)).status_code == 204
    assert (await client.get("/me", headers=h)).status_code == 401
    # Signing in again starts a new, empty account.
    fresh = await sign_in(client)
    assert fresh["user"]["id"] != pair["user"]["id"]


async def test_dev_login_only_when_enabled(client):
    r = await client.post("/auth/dev", json={"email": "dev@example.com"})
    assert r.status_code == 200

    app.dependency_overrides[get_settings] = lambda: Settings(
        **(get_settings().model_dump() | {"dev_login": False})
    )
    try:
        r = await client.post("/auth/dev", json={"email": "dev@example.com"})
        assert r.status_code == 404
    finally:
        app.dependency_overrides.pop(get_settings)


async def test_google_tokens_for_another_audience_are_not_trusted():
    """The real verifier refuses everything when no client id is set."""
    import pytest

    from app.security import GoogleIdTokenVerifier, InvalidToken

    with pytest.raises(InvalidToken):
        await GoogleIdTokenVerifier([])(google_token())
