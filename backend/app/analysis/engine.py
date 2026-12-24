"""The analysis engine: an open-source model served over the
OpenAI-compatible chat API.

Ollama, llama.cpp's server, vLLM and most hosts of open models speak this
API, so moving the model (this laptop, a GPU server, a hosted service)
only changes ANALYSIS_ENGINE_URL and ANALYSIS_ENGINE_MODEL.
"""

import json
import logging
from collections.abc import AsyncIterator
from functools import lru_cache
from typing import Any, Protocol

import httpx

from ..config import get_settings

log = logging.getLogger(__name__)


class EngineUnavailable(Exception):
    """The engine could not be reached or refused the request; worth a
    retry later."""


class Engine(Protocol):
    #: Recorded on each job, never sent to the app.
    name: str

    def stream(
        self, messages: list[dict[str, str]], schema: dict[str, Any] | None
    ) -> AsyncIterator[str]:
        """Yields the reply text as it is generated."""
        ...


class OpenAICompatibleEngine:
    def __init__(
        self,
        base_url: str,
        model: str,
        api_key: str | None = None,
        use_schema: bool = True,
        max_tokens: int = 1600,
        transport: httpx.AsyncBaseTransport | None = None,
    ):
        self.name = model
        self._url = base_url.rstrip("/") + "/chat/completions"
        self._model = model
        self._use_schema = use_schema
        self._max_tokens = max_tokens
        headers = {"Authorization": f"Bearer {api_key}"} if api_key else {}
        # No read timeout: a CPU-only model can think for a while before the
        # first token. The worker bounds the whole job instead.
        self._client = httpx.AsyncClient(
            headers=headers,
            timeout=httpx.Timeout(10, read=None),
            transport=transport,
        )

    async def stream(
        self, messages: list[dict[str, str]], schema: dict[str, Any] | None
    ) -> AsyncIterator[str]:
        body: dict[str, Any] = {
            "model": self._model,
            "messages": messages,
            "stream": True,
            "temperature": 0.2,
            "max_tokens": self._max_tokens,
        }
        if schema is not None and self._use_schema:
            body["response_format"] = {
                "type": "json_schema",
                "json_schema": {"name": "feedback", "schema": schema, "strict": True},
            }
        try:
            async with self._client.stream("POST", self._url, json=body) as r:
                if r.status_code >= 400:
                    detail = (await r.aread())[:300]
                    raise EngineUnavailable(f"HTTP {r.status_code}: {detail!r}")
                async for line in r.aiter_lines():
                    if not line.startswith("data:"):
                        continue
                    data = line[5:].strip()
                    if data == "[DONE]":
                        break
                    try:
                        chunk = json.loads(data)
                    except json.JSONDecodeError:
                        continue
                    for choice in chunk.get("choices") or ():
                        # Reasoning text, when a model sends some, is not
                        # part of the reply.
                        text = (choice.get("delta") or {}).get("content")
                        if text:
                            yield text
        except httpx.HTTPError as e:
            raise EngineUnavailable(str(e) or type(e).__name__) from e


@lru_cache
def get_engine() -> Engine:
    s = get_settings()
    return OpenAICompatibleEngine(
        s.analysis_engine_url,
        s.analysis_engine_model,
        api_key=s.analysis_engine_key,
        use_schema=s.analysis_json_schema,
    )
