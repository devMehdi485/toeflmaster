# V2 · Phase 1: backend, database, sync and notifications

| | |
|---|---|
| Branch | `V2/phase1` |
| Based on | `main` (`28a1143`, V1 1.0.0) |
| Next phase | `V2/phase2`, built on this branch |

V1 ran entirely on the phone: no server, no accounts, no sync, no push.
This phase adds the TOEFL MASTER API and connects the app to it. The app
stays offline first: the phone keeps its own database and syncs when it can.

## Decisions taken for this phase

- **Server**: our own API in FastAPI with the developer's local PostgreSQL,
  rather than a hosted service.
- **Sign-in**: Google only.
- **Push**: Firebase Cloud Messaging.
- **Content on the server**: only the hand-written bank. The 30 practice
  tests imported in V1 are kept out of the database until their licence is
  confirmed. They are still bundled in the app, as in V1.
- **AI names**: the analysis engine is never named in the interface.

## Backend (`backend/`)

### Database (one Alembic migration, `0001_initial_schema`)

15 tables, plus `alembic_version`:

| Area | Tables |
|---|---|
| Accounts | `users`, `refresh_tokens`, `devices` (FCM token and language of each phone) |
| Progress | `practice_sessions`, `diagnostics`, `skill_levels`, `plan_days` |
| Content | `content_releases` (the release id is the content version), `content_items` (payload in the app's JSON format), `courses` |
| Notifications | `notifications` (no user means a broadcast), `notification_reads` |
| Billing, ready for Phase 5 | `plans` (seeded, paid plans inactive), `subscriptions` |
| AI, ready for Phase 3 | `analysis_jobs` (status, stage, progress 0–100) |

Two PostgreSQL triggers: `content_release_stamp` and
`content_release_published` (functions `stamp_content_release` and
`publish_content_release`). The migration goes up and down cleanly.

### Sign-in and accounts

- The phone sends a Google ID token. The server checks its signature,
  audience and verified email, then issues its own tokens:
  - a 15-minute access JWT;
  - a 30-day refresh token, rotated at each use. Reusing an old one revokes
    the whole session family.
- `GET/PATCH/DELETE /me`. Deleting an account removes all its data.
- `GET /me/entitlements`: what the plan unlocks. Every account is on the
  free plan until Phase 5, unless a subscription row says otherwise.
- `POST /auth/dev`, hidden from the API docs and only when `DEV_LOGIN=true`:
  a developer sign-in for testing before Google is configured.

### Sync

- `POST /sync` sends the phone's pending work and returns what other phones
  sent. `POST /sync/reset` clears the progress.
- Sessions and diagnostics are append-only, with UUIDs made on the phone,
  so sending them twice is harmless.
- Levels and plan days are last-write-wins on `updated_at`.
- The pull cursor trails server time by 5 minutes, so writes made at the
  same moment are never skipped.

### Content releases and push

- Content goes out in **releases**: a JSON file with items in the app's
  format (`docs/CONTENT_FORMAT.md`) and optional lessons.
- Publishing a release (CLI, admin API, or plain SQL) fires a trigger. The
  trigger publishes the release's items and lessons, records a broadcast
  notification, and calls `pg_notify('content_published')`.
- The server listens on that channel (`app/listener.py`) and pushes through
  FCM to every registered phone, in that phone's language (French or
  English in this phase).
- Without Firebase credentials, pushes are written to the server log.
- `GET /content/version` and `GET /content/changes?since=N` give the phones
  what is new. Audio of remote items is served under `/media/`.

### Tools and configuration

- CLI (`python -m app.cli`):
  - `seed-content` loads the 47 hand-written items as release 1;
  - `release <file> [--publish]` creates a release;
  - `publish <id>` publishes a draft;
  - `releases` lists them.
- Admin API with the `X-Admin-Key` header:
  - `GET/POST /admin/releases`;
  - `POST /admin/releases/{id}/publish`.
- A demo release in `backend/samples/release_demo.json`: one original
  exercise and one lesson.
- Settings in `.env` (template: `backend/.env.example`):
  - `DATABASE_URL`, `JWT_SECRET`, `ACCESS_TOKEN_MINUTES`,
    `REFRESH_TOKEN_DAYS`;
  - `GOOGLE_CLIENT_IDS`, `DEV_LOGIN`, `ADMIN_API_KEY`;
  - `FCM_PROJECT_ID`, `FCM_CREDENTIALS_FILE`;
  - `CONTENT_LISTENER`, `MEDIA_DIR`.
- `.env`, the Firebase service account and `android/app/google-services.json`
  are git-ignored.

### Endpoints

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
| GET/POST | `/admin/releases`, POST `/admin/releases/{id}/publish` | admin key |
| GET | `/media/...` | – |

Setup, run and test instructions: [backend/README.md](../../backend/README.md).

## App

### Local database (Drift, schema v2)

- It migrates the V1 data in place: sessions, levels and plan.
- New sync columns on the V1 tables.
- New tables: `DiagnosticEntries` (diagnostic history),
  `RemoteContentItems`, `Courses`, `AppNotifications` and `SyncMeta`.

### Connection to the API

- `lib/data/remote/`:
  - an API client that refreshes the token by itself;
  - the API address (`--dart-define=API_BASE_URL`, default
    `http://10.0.2.2:8000` for the emulator);
  - Google sign-in;
  - tokens kept in the phone's secure storage.
- `lib/data/sync/sync_service.dart` syncs content, then progress, then
  notifications. It runs at start-up, when the app comes back to the
  foreground, when the network returns, after new work, and on a push. A
  failed sync is retried at the next of these.
- Signing out does one last sync, warns if some work could not be sent,
  then clears the account's data from the phone.

### Content, lessons and notifications

- Downloaded items replace or remove bundled ones and work offline.
- A lessons screen (`/courses`).
- A notifications inbox (`/notifications`), a bell with an unread count, and
  an in-app banner at the top of the app.
- Firebase push (`lib/services/push_service.dart`). It turns on by itself
  once `android/app/google-services.json` is added.

### Account

An "Account & sync" section in Settings. In this phase the account was
optional: without one, the app worked as in V1, and work done before
signing in was uploaded to the new account. Phase 2 makes sign-in
required.

### AI abstraction

- The engine names are gone from the interface. Settings and the coach show
  only "Offline analysis pack · Standard / Compact".
- The internal enum is now `CoachModel.standard` / `CoachModel.compact`.
- The server side of the analysis comes in Phase 3, on the `analysis_jobs`
  table.

### Other changes

- `app.dart` declares the material localization delegates itself, so the
  language switch works with older gen-l10n versions (Flutter < 3.50.3).
- The Dart SDK constraint is `^3.14.0`, matching Flutter 3.50.1.

## Tests

- **Backend**: 30 pytest tests covering auth, sync, content, notifications,
  plans and i18n. They run on a separate `toefl_master_test` database,
  recreated at each run.
- **App**:
  - `test/data/database_sync_test.dart`: V1 migration and sync merge;
  - `test/domain/content_overlay_test.dart`: downloaded content laid over
    the bundled bank;
  - `test/integration/api_sync_test.dart`: opt-in, against a running API.
    It simulates two phones on one account: progress, a published item and
    its notification all go through.
- At the end of the phase, all 64 Flutter tests passed and the analyzer
  was clean.

## Not verified in this phase

- **Android build**: Gradle could not reach Google's Maven server from the
  development machine.
- **Real Google sign-in and real Firebase push**: they need the project's
  Google Cloud and Firebase setup. The developer sign-in and a fake push
  sender were used instead.
