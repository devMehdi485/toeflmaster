"""Push notifications through Firebase Cloud Messaging (HTTP v1 API).

Without FCM settings the server logs each push instead of sending it, so
everything else works before the Firebase project exists.
"""

import asyncio
import enum
import logging
from dataclasses import dataclass, field
from functools import lru_cache
from typing import Protocol

import httpx
from google.auth.transport.requests import Request as GoogleRequest
from google.oauth2 import service_account

from .config import get_settings

log = logging.getLogger(__name__)

FCM_SCOPE = "https://www.googleapis.com/auth/firebase.messaging"


class SendResult(enum.Enum):
    sent = "sent"
    invalid_token = "invalid_token"
    failed = "failed"


@dataclass
class PushMessage:
    token: str
    title: str
    body: str
    data: dict[str, str] = field(default_factory=dict)


class PushSender(Protocol):
    async def send(self, message: PushMessage) -> SendResult: ...


class LogSender:
    """Used when FCM is not configured."""

    def __init__(self) -> None:
        self.sent: list[PushMessage] = []

    async def send(self, message: PushMessage) -> SendResult:
        log.info("push (FCM off) to %s…: %s", message.token[:12], message.title)
        self.sent.append(message)
        return SendResult.sent


class FcmSender:
    def __init__(self, project_id: str, credentials_file: str):
        self._url = (
            f"https://fcm.googleapis.com/v1/projects/{project_id}/messages:send"
        )
        self._credentials = service_account.Credentials.from_service_account_file(
            credentials_file, scopes=[FCM_SCOPE]
        )
        self._lock = asyncio.Lock()
        self._client = httpx.AsyncClient(timeout=10)

    async def _token(self) -> str:
        async with self._lock:
            if not self._credentials.valid:
                await asyncio.to_thread(self._credentials.refresh, GoogleRequest())
            return self._credentials.token

    async def send(self, message: PushMessage) -> SendResult:
        body = {
            "message": {
                "token": message.token,
                "notification": {"title": message.title, "body": message.body},
                "data": message.data,
                "android": {"priority": "high"},
            }
        }
        try:
            r = await self._client.post(
                self._url,
                json=body,
                headers={"Authorization": f"Bearer {await self._token()}"},
            )
        except httpx.HTTPError as e:
            log.warning("FCM request failed: %s", e)
            return SendResult.failed
        if r.status_code == 200:
            return SendResult.sent
        # 404 UNREGISTERED and 400 INVALID_ARGUMENT on the token mean the
        # app was uninstalled or the token is stale.
        if r.status_code == 404 or (
            r.status_code == 400 and "registration token" in r.text.lower()
        ):
            return SendResult.invalid_token
        log.warning("FCM error %s: %s", r.status_code, r.text[:300])
        return SendResult.failed


@lru_cache
def get_push_sender() -> PushSender:
    s = get_settings()
    if s.push_configured:
        return FcmSender(s.fcm_project_id, s.fcm_credentials_file)  # type: ignore[arg-type]
    return LogSender()
