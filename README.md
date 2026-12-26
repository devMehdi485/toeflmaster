# TOEFL MASTER

[![CI](https://github.com/devMehdi485/toeflmaster/actions/workflows/ci.yml/badge.svg)](https://github.com/devMehdi485/toeflmaster/actions/workflows/ci.yml)

An Android app to prepare for the TOEFL iBT in its 2026 format. It trains
Reading, Listening, Writing and Speaking, adapts the difficulty to each
learner, estimates a score on the 1–6 band scale with its 0–120 equivalent,
and corrects Writing and Speaking with an AI coach that runs on the phone.

> TOEFL and TOEFL iBT are registered trademarks of ETS. TOEFL MASTER is an
> independent educational app, not endorsed or approved by ETS. Scores in the
> app are pedagogical estimates, not official scores.

## Screenshots

| Sign-in | Dashboard | Practice | Exercise |
|---|---|---|---|
| ![Sign-in](docs/screenshots/01_login.png) | ![Dashboard](docs/screenshots/03_home.png) | ![Practice](docs/screenshots/04_practice.png) | ![Complete the Words](docs/screenshots/08_complete_words.png) |
| **Analysis** | **AI Coach** | **Session summary** | **Stats** |
| ![Analysis](docs/screenshots/09_analysis.png) | ![AI Coach](docs/screenshots/05_coach.png) | ![Session summary](docs/screenshots/14_session_summary.png) | ![Stats](docs/screenshots/06_stats.png) |

The screens are rendered by `test/screenshots` with a demo account:
`SCREENSHOTS=1 SCREENSHOT_LANGS=en flutter test test/screenshots`.

## Features

- **Condensed diagnostic** (about 30 min): one or two tasks per skill, then a
  baseline band per skill, the CEFR level, the main blocker and a 7-day plan.
- **The 2026 task types**: Complete the Words, Read in Daily Life, Read an
  Academic Passage, Listen and Choose a Response, conversations,
  announcements, academic talks, Build a Sentence, Write an Email, Write for
  an Academic Discussion, Listen and Repeat, Take an Interview.
- **Two modes**: guided practice (hints, transcripts, an explanation and the
  blocker after each answer) and timed sections with official timings.
  Reading and Listening sections run Module 1, then an easier or harder
  Module 2.
- **Adaptive levels** 1–5 per skill: +1 at 80 % or more, −1 under 50 %.
- **AI coach on the device**: Gemma 4 E4B (about 3.7 GB, best feedback) or
  E2B (about 2.6 GB) through LiteRT-LM. Downloaded once, on Wi-Fi by default,
  then everything works offline. Feedback comes in three parts: what went
  well, two or three priority improvements, and a model reformulation. When
  the model is not installed, a rule-based rubric gives the same three parts.
  The interface never names the engine: users see an "Offline analysis pack",
  "Coach Mehdi" (E4B) or "Coach Aaron" (E2B).
- **Account and sync (V2)**: Google sign-in, required once on first launch.
  Progress, diagnostics, levels and the 7-day plan are backed up to the
  TOEFL MASTER API and synced across phones; after sign-in the app also works
  offline.
- **Background analysis (V2)**: Writing answers and Speaking transcripts are
  analysed on the server by the "Pedagogical Analysis Engine", an
  open-source model. A bar shows the real progress from 0 to 100 %; the
  learner can leave and keep practising, and the feedback opens (or a banner
  offers it) as soon as it is ready. With no connection, the offline pack
  takes over. The voice is never sent.
- **Live content (V2)**: new exercises and lessons published on the server
  reach the phones at their next sync, with a push notification (Firebase)
  and an in-app banner and inbox.
- **Today's Session (V2)**: the learner says how much time they have
  (10 min, 30 min or 1 h) and gets a session built from their weak points
  and their 7-day plan: short exercises for 10 minutes, a full module for
  30, timed modules with a Writing or Speaking task for an hour. With an
  exam date less than two weeks away, every session is timed.
- **Progress that motivates (V2)**: XP, an overall level, a mastery tier
  per skill (Foundations to Mastery), a daily goal, a streak that forgives
  one rest day a week, and 15 badges. Rewards are celebrated once, never
  during a task. A daily reminder (a local notification) can be set or
  turned off.
- **Sound (V2)**: subtle sounds for right answers, finished modules and new
  levels, generated for the app (`tool/audio/generate_sfx.py`); optional
  focus music that pauses for Listening audio and the microphone; an
  animated logo at launch.
- **Score estimate** on the official 1–6 scale, mapped to 0–120 with the
  published concordance, and the CEFR level.
- **Content**: a bank built from 30 full practice tests in the 2026 format
  (about 1,600 multiple-choice questions, 300 Build a Sentence items, 60
  writing prompts and 60 speaking sets), with the recorded audio of every
  listening and speaking prompt, plus a set of hand-written items. Each
  question carries a hint, an explanation and the blocker it reveals.
- **Progress**: 30-day band curve, mastery per skill, badges, session
  history.
- **Interface in 22 languages** (V2): English, French, Spanish, Brazilian
  Portuguese, Simplified and Traditional Chinese, Hindi, Bengali, Urdu,
  Nepali, Arabic, Persian, Turkish, Japanese, Korean, Vietnamese, Indonesian,
  Thai, Russian, Ukrainian, German and Italian. Arabic, Persian and Urdu
  are laid out right to left. Hints, explanations, coach feedback and push
  notifications follow the interface language, with a setting to keep them
  in English. The tests themselves stay in English. A language is offered
  only after a native speaker has reviewed it (see
  [docs/i18n/REVIEW.md](docs/i18n/REVIEW.md)); today English and French.
- Light and dark themes.

## Requirements

- Flutter 3.50 or later (Dart 3.14). The delivered version is built with
  Flutter 3.50.3 (stable) and Dart 3.14.3.
- To build for Android: JDK 21 and the Android SDK with platforms 36 and 37
  (Android Studio installs both). The app compiles against API 37, targets
  API 36 and needs API 30 at least; Gradle 9.5 and the Android Gradle plugin
  9.3 come with the project's wrapper.
- For the API: Python 3.13 and PostgreSQL 16 (see
  [backend/README.md](backend/README.md)).
- Android 11 (API 30) or later on an arm64 phone, which the on-device model
  runtime requires. 8 GB of RAM is recommended for Gemma 4 E4B.
- For Speaking, the phone's speech recognition with the English offline pack.
- The recordings add about 34 MB to the app.

## Run

```sh
flutter pub get
dart run build_runner build   # Drift database code
flutter gen-l10n               # interface strings (lib/l10n/*.arb)
flutter run
```

The app runs on its own. For accounts, sync and notifications, start the API
first (see [backend/README.md](backend/README.md)), then pass its address and
the Google web client id:

```sh
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000 \
            --dart-define=GOOGLE_SERVER_CLIENT_ID=xxx.apps.googleusercontent.com
```

Push notifications turn on when `android/app/google-services.json` is added.

### Configuration

| Setting | Where | Default | Purpose |
|---|---|---|---|
| `API_BASE_URL` | `--dart-define` | none: the app runs alone, without account or sync | Address of the TOEFL MASTER API |
| `GOOGLE_SERVER_CLIENT_ID` | `--dart-define` | none | Google OAuth **Web** client id, the audience the API checks |
| `SHOW_UNREVIEWED_LANGUAGES` | `--dart-define` | `false` | Offer the 20 languages not reviewed yet |
| `android/app/google-services.json` | file, not in Git | absent: no push | Firebase project for push notifications |
| `android/key.properties` + keystore | files, not in Git | absent: debug signing | Release signing key (see [docs/DEPLOY.md](docs/DEPLOY.md)) |

The app holds no secret: the API address and the Google client id are public.
The API's own settings (database, JWT secret, Google client ids) are listed in
[backend/README.md](backend/README.md).

### Release build and install

```sh
flutter build apk --release --target-platform android-arm64 \
  --dart-define=API_BASE_URL=https://toeflmaster-api.onrender.com \
  --dart-define=GOOGLE_SERVER_CLIENT_ID=<web client id>
adb install build/app/outputs/flutter-apk/app-release.apk
```

`flutter build appbundle` (same options) gives the `.aab` for the Play Store.
Signing, the Android OAuth client and the server are covered step by step in
[docs/DEPLOY.md](docs/DEPLOY.md).

### API

The endpoints, payloads and errors are documented in [docs/API.md](docs/API.md),
with the OpenAPI description in [docs/api/openapi.json](docs/api/openapi.json).

To put the API online (Render for the server, Supabase for the database),
follow [docs/DEPLOY.md](docs/DEPLOY.md) (in French).

To offer every language, including those not reviewed yet (for reviewers),
add `--dart-define=SHOW_UNREVIEWED_LANGUAGES=true`.

### Tests

```sh
flutter analyze
flutter test                                    # unit and widget tests
flutter test integration_test/app_test.dart -d flutter-tester   # full journey
cd backend && .venv/bin/pytest                  # API, on PostgreSQL
```

The integration test also runs on a phone or an emulator:
`flutter test integration_test/app_test.dart -d <device id>`. GitHub Actions
runs all of the above on each push and pull request
([.github/workflows/ci.yml](.github/workflows/ci.yml)).

## Contributing

Branches, commit messages (Conventional Commits) and the checks to run before
a pull request are described in [CONTRIBUTING.md](CONTRIBUTING.md).

## Project layout

```
backend/      FastAPI + PostgreSQL API (accounts, sync, content, push)
integration_test/  the full learner journey (integration_test package)
test/         unit and widget tests, screen formats, screenshots
lib/
  domain/     models, score mapping, adaptive engine, scoring, revision plan,
              daily session, gamification (XP, tiers, streak, badges)
  data/       Drift database, content bank, settings
    remote/   API client, Google sign-in, secure token storage
    sync/     two-way sync of progress, content and notifications
  services/   background analysis (server, offline pack, rubric), AI coach,
              push notifications, daily reminder, audio (recordings, TTS,
              speech recognition, interface sounds and music)
  state/      Riverpod providers
  features/   screens: home, session, practice, tasks, section, diagnostic,
              coach, stats, rewards, settings, notifications, courses
  ui/         theme from the design system, shared widgets, labels
  l10n/       interface strings (app_<code>.arb) and the language list
assets/content/  question banks (JSON); practice_tests/ holds the imported tests;
                 i18n/ the translated hints and explanations
assets/audio/    recordings of the practice tests (Opus)
assets/sounds/   interface sounds, generated by tool/audio/generate_sfx.py
docs/            API.md and api/openapi.json: the API;
                 DEPLOY.md: putting the API online and signing the app;
                 CONTENT_FORMAT.md: how to add your own questions;
                 screenshots/: the images above;
                 i18n/: translation rules, glossary and review workflow
                 v2/: what each V2 phase adds (PHASE1.md to PHASE4.md, …)
tool/            importers for practice tests and Complete the Words text;
                 l10n/: translators' review sheets; audio/: the sound
                 generator
```

## Adding questions

All questions are original. To add a bank, follow
[docs/CONTENT_FORMAT.md](docs/CONTENT_FORMAT.md) and run the content tests.

Practice tests in the booklet format (PDF with answer key and model answers,
plus one folder of MP3 clips per test) are imported with:

```sh
python3 tool/import_practice_tests.py path/to/pdf path/to/audio
flutter test test/domain/content_bank_test.dart
```

It needs `pdftotext` (poppler-utils) and `ffmpeg` with Opus.

## Not in this version

- Payments: the plan comparison is shown, the paid plan is marked "coming soon".
- Full-length mock tests.
