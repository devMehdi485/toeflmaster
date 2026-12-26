# TOEFL MASTER API

The REST API behind the app: accounts, sync of progress, published content,
notifications and background analysis of Writing and Speaking answers.

- Production: `https://toeflmaster-api.onrender.com` (Render, free plan: the
  first request after 15 minutes of inactivity can take about a minute).
- Local: `http://127.0.0.1:8000` (see [backend/README.md](../backend/README.md)).
- Interactive documentation (Swagger UI) at `/docs` when `ENV` is not `prod`.
- Full machine-readable description: [api/openapi.json](api/openapi.json)
  (OpenAPI 3.1, importable in Postman or Insomnia).

All bodies are JSON, with camelCase field names. Dates are ISO 8601 in UTC.

## Authentication

1. The app signs in with Google on the phone and gets a Google **ID token**.
2. It sends it to `POST /auth/google`. The server checks the token's
   signature, issuer, audience (`GOOGLE_CLIENT_IDS`) and verified e-mail,
   creates the account on first sign-in, and returns a token pair.
3. Every other call sends `Authorization: Bearer <accessToken>`.
4. The access token lasts 15 minutes. On a `401`, the app calls
   `POST /auth/refresh` once with its refresh token (30 days), stores the new
   pair and replays the request. Each refresh token works once: reusing an
   old one revokes the whole session.

Admin routes take the `X-Admin-Key` header instead (`ADMIN_API_KEY`).

```json
// POST /auth/google
{ "idToken": "eyJhbGciOi…", "locale": "fr" }

// 200 OK
{
  "accessToken": "eyJ…",
  "refreshToken": "q3Jt…",
  "tokenType": "bearer",
  "expiresIn": 900,
  "user": {
    "id": "8f0c…", "email": "lina@example.com", "displayName": "Lina",
    "avatarUrl": null, "locale": "fr", "targetBand": 4.5,
    "examDate": null, "createdAt": "2026-12-20T09:12:00Z"
  }
}
```

## Endpoints

| Method | Path | Auth | Body → response | Purpose |
|---|---|---|---|---|
| GET | `/health` | – | → `{"status":"ok"}` | Liveness check (Render health check) |
| POST | `/auth/google` | – | `GoogleLoginIn` → `TokenPair` | Sign in with a Google ID token |
| POST | `/auth/refresh` | – | `RefreshIn` → `TokenPair` | Swap a refresh token for a new pair |
| POST | `/auth/logout` | – | `RefreshIn` → 204 | Revoke the session |
| GET | `/me` | Bearer | → `UserOut` | The signed-in account |
| PATCH | `/me` | Bearer | `ProfileUpdate` → `UserOut` | Name, language, target band, exam date |
| DELETE | `/me` | Bearer | → 204 | Delete the account and all its data |
| GET | `/me/entitlements` | Bearer | → `EntitlementsOut` | Current plan and its features |
| GET | `/plans` | – | → `PlanOut[]` | Plans shown on the pricing screen |
| POST | `/sync` | Bearer | `SyncIn` → `SyncOut` | Two-way sync of progress (see below) |
| POST | `/sync/reset` | Bearer | → 204 | Erase the progress, keep the account |
| GET | `/content/version` | – | → `VersionOut` | Latest published content version |
| GET | `/content/changes?since=N` | – | → `ContentChangesOut` | Items and lessons published after version N |
| POST | `/devices` | Bearer | `DeviceIn` → 204 | Register the phone's push token (FCM) |
| POST | `/devices/unregister` | Bearer | `DeviceUnregisterIn` → 204 | Forget a push token (sign-out) |
| GET | `/notifications` | Bearer | → `NotificationsOut` | In-app inbox, with the unread count |
| POST | `/notifications/read` | Bearer | `MarkReadIn` → 204 | Mark some or all as read |
| POST | `/analyses` | Bearer | `AnalysisIn` → 202 `AnalysisOut` | Queue a Writing or Speaking analysis |
| GET | `/analyses` | Bearer | → `AnalysesOut` | Recent analyses and analyses left today |
| GET | `/analyses/{id}` | Bearer | → `AnalysisOut` | Progress (0–100) and, when done, the feedback |
| POST | `/analyses/{id}/cancel` | Bearer | → 204 | Cancel a queued or running analysis |
| GET | `/admin/releases` | Admin key | → `ReleaseOut[]` | Content releases |
| POST | `/admin/releases` | Admin key | `ReleaseIn` → 201 `ReleaseOut` | Create a release (draft or published) |
| POST | `/admin/releases/{id}/publish` | Admin key | → `ReleaseOut` | Publish a draft: phones get it at next sync, with a push |

## Main payloads

| Schema | Fields (`?` = optional) |
|---|---|
| `TokenPair` | `accessToken`, `refreshToken`, `tokenType?`, `expiresIn` (seconds), `user: UserOut` |
| `UserOut` | `id`, `email`, `displayName`, `avatarUrl`, `locale`, `targetBand`, `examDate`, `createdAt` |
| `SyncIn` | `cursor?`, `sessions?`, `diagnostics?`, `levels?`, `plan?` |
| `SessionSync` | `id`, `taskType`, `title`, `contentIds?`, `level`, `band`, `points`, `maxPoints`, `blockers?`, `feedback?`, `isDiagnostic?`, `createdAt` |
| `LevelSync` | `skill`, `level`, `updatedAt` |
| `DiagnosticSync` | `id`, `bands`, `overallBand`, `score120`, `blockers?`, `createdAt` |
| `PlanDaySync` | `day`, `skill`, `focus`, `blocker?`, `done?`, `updatedAt` |
| `SyncOut` | `cursor`, `sessions`, `diagnostics`, `levels`, `plan` |
| `ContentChangesOut` | `version`, `items`, `courses`, `retiredItems`, `retiredCourses` |
| `AnalysisIn` | `id` (chosen by the phone), `taskType`, `language?`, `sessionId?`, `prompt?`, `text?` (Writing), `questions?`, `answers?`, `seconds?` (Speaking transcripts), `modelAnswer?` |
| `AnalysisOut` | `id`, `taskType`, `status` (`queued`, `running`, `succeeded`, `failed`, `cancelled`), `stage` (`queued`, `analysing`, `saving`, `done`, …), `progress` (0–100), `queuePosition?`, `result?`, `error?`, `createdAt`, `finishedAt?` |
| `NotificationsOut` | `unread`, `items` |

### Sync

The phone keeps its own database and works offline. `POST /sync` sends what
changed since the last `cursor` and receives what other phones sent:

- sessions and diagnostics are append-only and keyed by UUIDs made on the
  phone, so sending one twice is harmless;
- levels and plan days use last-write-wins on `updatedAt`;
- the returned `cursor` is the server time minus a margin, so rows written
  by a concurrent request are never skipped.

```json
// POST /sync
{
  "cursor": "2026-12-24T18:03:11.402Z",
  "sessions": [
    { "id": "5d1e…", "taskType": "readDailyLife", "title": "Read in Daily Life",
      "level": 2, "band": 4.5, "points": 4, "maxPoints": 5,
      "blockers": ["detailComprehension"], "createdAt": "2026-12-25T10:00:00Z" }
  ],
  "levels": [ { "skill": "reading", "level": 2, "updatedAt": "2026-12-25T10:00:01Z" } ]
}
```

### Analysis

`POST /analyses` answers `202 Accepted` at once; a worker analyses the answer
in the background. The app polls `GET /analyses/{id}` and shows `progress`
and `stage` as they move. Only the transcript of a spoken answer is sent,
never the recording.

## Errors

Errors use FastAPI's format: `{"detail": "…"}` or `{"detail": {"code": "…"}}`.

| Status | When | What the app does |
|---|---|---|
| 400 / 422 | Invalid body or parameters | Shows a generic error; the record stays on the phone |
| 401 | Missing, expired or revoked token; Google token refused | Refreshes once; if that fails, back to the sign-in screen, with the reason |
| 403 | Wrong or missing admin key | – (admin routes only) |
| 404 | Unknown analysis or release | – |
| 409 | An analysis id already used (`id_taken`) | – |
| 429 | Daily analysis limit reached (3 a day on the free plan) | Corrects on the phone instead and says the limit was reached |
| 5xx, timeout, no network | Server down, asleep or unreachable | Keeps working offline: progress is synced later, the answer is corrected on the phone |

The app's client (`lib/data/remote/api_client.dart`, Dio) waits 8 s to
connect and 30 s for a response.
