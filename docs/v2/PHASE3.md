# V2 · Phase 3: real 0–100 % progress and background analysis

| | |
|---|---|
| Branch | `V2/phase3` |
| Based on | `V2/phase2` ([PHASE2.md](PHASE2.md)) |
| Next phase | Phase 4: adaptive time, gamification and sound |

Writing and Speaking answers are now analysed on the server, by an
open-source model, in the background. The learner never waits on a
spinner:

- a bar goes from 0 to 100 % through the real steps (preparing, sending,
  checking grammar and structure, updating the 7-day plan);
- they can leave the screen at any time and keep using the app, with a
  small strip above the tabs;
- at 100 % the feedback opens by itself, or a banner offers it if they are
  elsewhere.

No spinner is left anywhere in the app.

## Decisions taken for this phase

- **Engine**: an open-source model only, no closed API.
  - It is Gemma, the family the V1 offline pack already uses, served
    through any OpenAI-compatible server (Ollama, llama.cpp, vLLM).
  - Default: `gemma4:e4b`, which runs on a laptop CPU.
  - On a server with a GPU: a larger open model (for example
    `gemma4:26b`).
  - The model is a setting (`ANALYSIS_ENGINE_MODEL`). The app never shows
    its name: learners see "Pedagogical analysis engine".
- **Offline pack**: kept as the backup when there is no connection.
- **Speaking**: only the transcript is sent. Recording the voice and
  sending it for pronunciation feedback is kept for an eventual V3.
- **Daily limit**: 3 server analyses a day on the free plan, set by
  `ANALYSIS_DAILY_LIMIT` (0 = no limit). Plans with unlimited analyses
  (Phase 5) skip it.
  - Failed analyses don't count toward it.
  - Past the limit, the answer is scored on the phone, and the waiting
    screen says so.
- **Banner rule**: the "feedback ready" banner never interrupts a task,
  the diagnostic or a timed section. It waits until the learner leaves
  them.

## Backend

### Queue and worker

- The queue is PostgreSQL itself. There is no Redis and no other service.
  - `app/analysis/worker.py` takes jobs with `FOR UPDATE SKIP LOCKED`.
  - It runs inside the API process (`ANALYSIS_WORKER=true`), with
    `ANALYSIS_CONCURRENCY` jobs at a time (1 for a single local model).
  - A new job wakes the worker at once. Retries wait 15 s × the attempt
    number, up to `ANALYSIS_MAX_ATTEMPTS`.
- Progress is measured, not guessed:
  - 5 % when the job is taken;
  - up to 95 % as the reply streams in, counting the characters received
    against the expected length of the feedback (about 1100 characters plus
    the length of the model answer);
  - 98 % while saving, 100 % when done.
  - It is written at most twice a second.
- Robust to crashes and cancellations:
  - `updated_at` doubles as a heartbeat. A job running with no heartbeat for
    2 minutes goes back to the queue (after a restart, for example).
  - Each attempt has a timeout (`ANALYSIS_TIMEOUT_SECONDS`, 900 s by
    default, for a CPU-only model).
  - A job cancelled while running stops within one heartbeat, and its result
    is dropped.
- When a job is done, the worker:
  - writes a notification of kind `analysis_ready`, with `{"jobId": …}`,
    to the inbox;
  - sends a push in the learner's language (`push_texts.json`: "Your
    analysis is ready", in the 22 languages).
- Migration `0002_analysis_queue`:
  - adds `attempts` and `run_after`;
  - adds a check constraint on `stage`;
  - adds a partial index on the jobs still waiting or running.

### Engine

- `app/analysis/engine.py` talks to any OpenAI-compatible
  `/chat/completions` endpoint and streams the reply.
- It asks for JSON that follows the feedback schema (`response_format`,
  turned off with `ANALYSIS_JSON_SCHEMA=false` for servers that refuse it).
- `app/analysis/prompts.py` is the server copy of the app's prompts:
  - the same criteria for each task;
  - the same list of blockers;
  - the same three-part feedback.
  - The learner's text is quoted and marked as data, never as instructions.
- `parse()` checks the reply before anything is stored:
  - scores clamped to 0–5;
  - at least one strength and two improvements;
  - unknown blockers dropped;
  - the model answer used when no reformulation comes back.
  - A reply that fails these checks counts as a failed attempt.

### API

| Method | Path | What it does |
|---|---|---|
| POST | `/analyses` | Queues an answer. The id is made on the phone, so sending again is harmless (`200` instead of `202`). `429 {"code": "daily_limit"}` past the limit. |
| GET | `/analyses?ids=…` | Several jobs at once: status, stage, progress, place in the queue, result. Also returns `remainingToday`. |
| GET | `/analyses/{id}` | One job. |
| POST | `/analyses/{id}/cancel` | Cancels a queued or running job. |

- Answers arrive gzip-compressed (`Content-Encoding: gzip`). The server
  inflates them (`app/gzip_request.py`):
  - bodies over 1 MB once inflated get `413`, which stops gzip bombs;
  - broken gzip gets `400`.
- A job belongs to its account. Another account's id gets `409`, and
  deleting the account deletes its jobs.

## App

### The pipeline

`lib/services/analysis/analysis_service.dart` takes each answer from
submission to stored feedback.

- Each answer is first saved in the phone's database (new tables
  `analysis_entries` and `analysis_groups`, schema version 3). It survives
  closing the app, and `resume()` carries it on at the next start.
- Engines, in order:
  1. the server's analysis engine;
  2. the offline pack, when there is no connection or the server can't take
     the answer;
  3. the rule-based rubric, if the learner allows it in Settings.
- Without a connection and without the pack, the answer waits, saved
  ("Waiting for a connection"). It is sent when the network comes back, or
  at the latest within 30 s of it. "Use the instant estimate" scores it at
  once with the rubric.
- The app asks the server every second, and only while it is open. In the
  background it stops asking: the push says when the result is ready.
- What the bar shows, from 0 to 100 %:

  | Step | Range | Measured by |
  |---|---|---|
  | Preparing (save and gzip) | 0–20 % | the steps done |
  | Sending | 20–40 % | the bytes sent |
  | Checking grammar and structure | 40–85 % | the server's progress, or the characters the offline pack has written |
  | Updating the 7-day plan, or saving the result | 85–100 % | the steps done |

  The bar never moves back.
- At 100 %, the 7-day plan is rebuilt from the new score for practice
  tasks.

### Diagnostic and sections

- The diagnostic and timed sections no longer wait for Writing and Speaking
  answers to be scored. Their answers join a **group**.
  - When the flow ends and the last analysis of the group finishes:
    - the diagnostic sets the starting levels and records the diagnostic;
    - a section moves the skill level.
  - A guard makes sure a group is scored only once.
- The diagnostic results show each skill as soon as it is scored. While
  Writing or Speaking is still being analysed, they show:
  - "Analysing…" next to that skill;
  - the combined progress;
  - a note that the learner may leave.
- The section summary lists each analysed task with its own progress. A tap
  opens it.

### Screens

- **Waiting screen** `/analysis/:id` (`lib/features/analysis/`):
  - the task, the percentage and the bar, and what is happening now;
  - the four steps, checked off as they are done;
  - the place in the queue;
  - buttons: "Continue in the background" and "Cancel analysis". When
    waiting for a connection, also "Use the instant estimate". When it
    failed, "Try again" and the estimate.
  - At 100 % it opens the feedback by itself.
  - Opened from a notification before the app has reloaded its work, it
    reads the job from the phone's database.
- **Strip above the tabs**, on every tab: "Analysing your answer • 62%". A
  tap opens the waiting screen. It is hidden during tasks, which have no
  tabs.
- **Coach tab**: answers still being analysed come first in "Recent
  feedback", with their progress.
- **Banner** (`lib/ui/analysis_banner.dart`): "Your feedback is ready" with
  "Open".
  - It is shown only if the learner is not already looking at that
    analysis.
  - It waits while a task, the diagnostic or a section is under way.
- **Notifications**: a tap on the push or on the inbox entry opens the
  analysis. The sync no longer shows a second banner for it.
- **Feedback**: a "Pedagogical Analysis Engine" badge for server results.
- **Settings**: a "Pedagogical Analysis Engine" card says what leaves the
  phone:
  - Writing answers and Speaking transcripts are sent;
  - the voice is never sent;
  - what happens with no connection.

### No more spinners

- Short loads (reading the phone's database) show nothing, or a sentence,
  for the moment they take (`WaitingNote`). The old spinner widget is gone.
- Starting speech recognition: "Starting the microphone…".
- The Google button: "Signing in…".
- The splash no longer has an endless bar.

### Translations

- 33 new interface strings, in all 22 languages, with the glossary's terms.
  The new term is in `docs/i18n/glossary.csv`:
  - "Pedagogical analysis engine": "Moteur d'analyse pédagogique",
    "Pädagogische Analyse-Engine", "محرك التحليل التعليمي", …
- Percentages follow each language: "63 %" (French, German, Spanish, with a
  narrow no-break space), "%63" (Turkish), "63%" elsewhere.
- Removed: the strings of the old blocking analysis screen.
- Fixed: `python3 tool/l10n/review_sheet.py glossary` crashed, because its
  list of terms was never defined.

### Other fixes

- The in-app banner's close button had a tooltip with no overlay above it,
  which crashed the banner as soon as it showed. This also affected the
  Phase 1 "new content" banner.

## Tests

- `backend/tests/test_analyses.py` (25 tests) covers:
  - submitting, sending again, another account's id, invalid bodies;
  - gzip bodies and gzip bombs;
  - the daily limit (3 by default; failed jobs don't count; unlimited
    plans skip it);
  - the worker:
    - progress rising;
    - saving the result, the notification and the push;
    - retry, then failure;
    - a bad reply;
    - the timeout;
    - cancelling while queued and while running;
    - recovering stuck jobs;
  - account deletion;
  - prompt quoting, parsing, and the engine's streaming and errors.
- `test/services/analysis_service_test.dart` (10 tests, with a scripted
  server and a fake offline pack) covers:
  - the bar through every step, never moving back;
  - only the text being sent, compressed;
  - waiting for the network;
  - the offline pack;
  - the daily limit;
  - failure, retry and the instant estimate;
  - cancelling;
  - a blank answer;
  - the diagnostic group;
  - carrying on after a restart;
  - opening from a notification.
- `test/widget/analysis_flow_test.dart` covers:
  - the waiting screen, the strip, the banner and the feedback;
  - the automatic redirect at 100 %;
  - the banner waiting until a section is over.
- `test/data/database_migration_test.dart`: a version 2 database gains the
  new tables.
- `test/widget/tap_targets_test.dart` also covers, in English and French,
  at 48 dp:
  - the waiting screen, waiting for a connection and failed;
  - the strip.
- `test/screenshots` adds the waiting screen and the strip. They were
  checked in French, German, Arabic, Russian, Japanese, Nepali and Turkish.
- Results at the end of the phase:
  - `flutter analyze`: no issues;
  - `flutter test`: 260 passed, 23 skipped (the opt-in screenshot tests);
  - backend `pytest`: 103 passed.

## Still open

- **No real model run yet**:
  - The tests use a scripted engine.
  - Try it with `ollama pull gemma4:e4b`, then a few Writing answers, and
    compare the feedback with the offline pack's.
  - On this laptop (4 cores, no GPU) expect minutes per analysis. The
    progress stays honest, but production needs a GPU server.
- **Model choice**: Gemma 4 E4B is the default.
  - For a GPU server, `gemma4:26b` (a mixture of experts) is the candidate.
  - A newer open model (a Qwen release) may be better, but I could not
    verify it. Compare on the same answers before switching; it is one
    `.env` line.
- **Not verified on a device**: as in Phase 2, no emulator or phone run.
  Real pushes (Firebase) and the background behaviour on Android still need
  a test on a phone.
- **Voice for pronunciation feedback**: kept for V3.
