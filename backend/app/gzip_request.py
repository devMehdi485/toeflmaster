"""Accepts request bodies compressed with gzip (Content-Encoding: gzip).

The app compresses the answers it sends for analysis. Decompression stops
at MAX_BODY bytes, so a small compressed body cannot expand into a huge one.
"""

import zlib

from starlette.types import ASGIApp, Message, Receive, Scope, Send

MAX_BODY = 1_000_000


class GzipRequestMiddleware:
    def __init__(self, app: ASGIApp, max_body: int = MAX_BODY):
        self.app = app
        self.max_body = max_body

    async def __call__(self, scope: Scope, receive: Receive, send: Send) -> None:
        if scope["type"] != "http":
            return await self.app(scope, receive, send)
        headers = dict(scope.get("headers") or [])
        if headers.get(b"content-encoding", b"").lower() != b"gzip":
            return await self.app(scope, receive, send)

        compressed = bytearray()
        while True:
            message = await receive()
            if message["type"] == "http.disconnect":
                return
            compressed += message.get("body", b"")
            if len(compressed) > self.max_body:
                return await _reply(send, 413, b"Request body too large")
            if not message.get("more_body"):
                break
        try:
            inflater = zlib.decompressobj(wbits=16 + zlib.MAX_WBITS)
            body = inflater.decompress(bytes(compressed), self.max_body + 1)
            if len(body) > self.max_body or inflater.unconsumed_tail:
                return await _reply(send, 413, b"Request body too large")
        except zlib.error:
            return await _reply(send, 400, b"Bad gzip body")

        scope = dict(scope)
        scope["headers"] = [
            (k, v)
            for k, v in scope["headers"]
            if k not in (b"content-encoding", b"content-length")
        ] + [(b"content-length", str(len(body)).encode())]
        sent = False

        async def inflated() -> Message:
            nonlocal sent
            if sent:
                return await receive()
            sent = True
            return {"type": "http.request", "body": body, "more_body": False}

        await self.app(scope, inflated, send)


async def _reply(send: Send, code: int, text: bytes) -> None:
    await send(
        {
            "type": "http.response.start",
            "status": code,
            "headers": [(b"content-type", b"text/plain"), (b"content-length", str(len(text)).encode())],
        }
    )
    await send({"type": "http.response.body", "body": text})
