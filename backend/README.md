# TOEFL MASTER API

FastAPI + PostgreSQL. Stores accounts, synced progress (sessions, diagnostics,
levels, 7-day plan), the dynamic content bank, notifications, plans and
subscriptions. Sends push notifications through Firebase Cloud Messaging as
soon as new content is published. Analyses Writing and Speaking answers in
the background with an open-source model (see section 7).

The app works offline first: the phone keeps its own database and syncs when
it can. A Google account is required once, on first launch; after that the
app also works offline.

Online hosting with Render and Supabase: [docs/DEPLOY.md](../docs/DEPLOY.md)
(in French) and [render.yaml](../render.yaml).

## 1. Set up (once)

Python 3.12+ and your local PostgreSQL (tested with 18).

```sh
# Role and database. CREATEDB lets the tests create toefl_master_test.
sudo -u postgres psql -c "CREATE ROLE toefl LOGIN PASSWORD 'toefl' CREATEDB;"
sudo -u postgres createdb -O toefl toefl_master

cd backend
python3 -m venv .venv
.venv/bin/pip install -r requirements-dev.txt
cp .env.example .env          # then edit: JWT_SECRET at least
.venv/bin/alembic upgrade head
.venv/bin/python -m app.cli seed-content   # the app's hand-written bank
```

## 2. Run

```sh
.venv/bin/uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Interactive docs: <http://127.0.0.1:8000/docs>.

The app reaches it at `http://10.0.2.2:8000` from the Android emulator
(default). For a real phone on the same Wi-Fi, pass your computer's address:

```sh
flutter run --dart-define=API_BASE_URL=http://192.168.1.20:8000 \
            --dart-define=GOOGLE_SERVER_CLIENT_ID=xxx.apps.googleusercontent.com
```

While Google is not configured yet, `DEV_LOGIN=true` in `.env` plus
`--dart-define=DEV_LOGIN=true` shows a "Developer sign-in" button on the
sign-in screen (debug builds only).

## 3. Tests

```sh
.venv/bin/pytest                      # uses toefl_master_test, recreated each run
TEST_DATABASE_URL=postgresql+psycopg://user:pw@host:5432/other_test .venv/bin/pytest
```

## 4. Publish new content

Content goes out in **releases**. A release is a JSON file with items in the
app's format (see `docs/CONTENT_FORMAT.md`) and optional lessons:

```sh
.venv/bin/python -m app.cli release samples/release_demo.json --publish
.venv/bin/python -m app.cli releases
```

or `POST /admin/releases` with the header `X-Admin-Key: <ADMIN_API_KEY>`.

Publishing flips `content_releases.status` to `published`. A PostgreSQL
trigger then publishes the release's items and lessons, records a broadcast
notification and calls `pg_notify('content_published')`. The server listens
on that channel and pushes to every registered phone, in its language. Phones
also pick up new content at each sync (start, resume, network back), so the
in-app banner works even before Firebase is set up.

Only original content goes on the server. The practice tests imported in V1
(`assets/content/practice_tests/`) are **not** seeded until their licence is
confirmed.

## 5. Google Sign-In

1. In Google Cloud Console (same project as Firebase if you use it), create
   two OAuth client IDs:
   - **Android**: package `com.toeflmaster.app` and the SHA-1 of your signing
     key (`cd android && ./gradlew signingReport`);
   - **Web application**: its ID is the one the app and server use.
2. `.env`: `GOOGLE_CLIENT_IDS=<web client id>`.
3. App: `--dart-define=GOOGLE_SERVER_CLIENT_ID=<web client id>`.

The phone gets a Google ID token for the web client, the server checks its
signature, audience and verified email, then issues its own tokens: a 15-minute
access JWT and a 30-day refresh token (rotated at each use; reusing an old one
revokes the whole session family).

## 6. Firebase (push)

1. Create a Firebase project, add an Android app `com.toeflmaster.app`.
2. Download `google-services.json` into `android/app/` (git-ignored). The
   Gradle plugin turns on by itself when the file is there.
3. Project settings → Service accounts → generate a private key, save it as
   `backend/secrets/firebase-service-account.json` (git-ignored), and set
   `FCM_PROJECT_ID` in `.env`.

Without these, pushes are written to the server log instead of being sent.

## 7. Analysis engine (Writing and Speaking feedback)

Answers are analysed in the background by an open-source model behind any
OpenAI-compatible server. With [Ollama](https://ollama.com) on this machine:

```sh
ollama pull gemma4:e4b        # runs on a laptop CPU, slowly
```

The `ANALYSIS_*` lines of `.env.example` already point at it. On a server
with a GPU, a larger open model gives better feedback: set
`ANALYSIS_ENGINE_MODEL=gemma4:26b` (or another model your server serves).
The app never shows the model's name.

- The queue is the `analysis_jobs` table; the worker runs inside the API
  process (`ANALYSIS_WORKER=true`) and takes `ANALYSIS_CONCURRENCY` jobs at
  a time.
- Free plan: `ANALYSIS_DAILY_LIMIT` analyses a day (3 by default, 0 = no
  limit). Past it, the phone scores the answer itself.
- Without a running engine, jobs fail after `ANALYSIS_MAX_ATTEMPTS` and the
  phone falls back to its offline pack or the rubric.

How it works, and how progress is measured: `docs/v2/PHASE3.md`.

## Schema

| Area | Tables |
|---|---|
| Accounts | `users`, `refresh_tokens`, `devices` (FCM tokens + language) |
| Progress | `practice_sessions`, `diagnostics`, `skill_levels`, `plan_days` |
| Content | `content_releases` (id = content version), `content_items` (payload = app JSON), `courses` |
| Notifications | `notifications` (null user = broadcast), `notification_reads` |
| Billing (Phase 5) | `plans` (seeded; paid plans inactive), `subscriptions` |
| AI (Phase 3) | `analysis_jobs` (the queue: status, stage, progress 0–100, attempts, result) |

Sync rules: sessions and diagnostics are append-only with UUIDs made on the
phone (re-sending is harmless); levels and plan days are last-write-wins on
`updated_at`; the pull cursor trails server time by 5 minutes so concurrent
writes are never skipped.

## Endpoints

| Method | Path | Auth |
|---|---|---|
| POST | `/auth/google`, `/auth/refresh`, `/auth/logout` | – |
| GET/PATCH/DELETE | `/me` | user |
| GET | `/me/entitlements` | user |
| POST | `/devices`, `/devices/unregister` | user |
| POST | `/sync`, `/sync/reset` | user |
| GET | `/content/version`, `/content/changes?since=N` | – |
| GET | `/notifications` · POST `/notifications/read` | user |
| GET | `/plans` | – |
| POST/GET | `/analyses` (gzip body accepted), GET `/analyses/{id}`, POST `/analyses/{id}/cancel` | user |
| GET/POST | `/admin/releases`, POST `/admin/releases/{id}/publish` | admin key |
| GET | `/media/...` (audio of remote items) | – |
