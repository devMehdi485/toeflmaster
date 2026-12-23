# V2 · Phase 2: identity, sign-in, navigation and 22 languages

| | |
|---|---|
| Branch | `V2/phase2` |
| Based on | `V2/phase1` ([PHASE1.md](PHASE1.md)) |
| Next phase | Phase 3: real 0–100 % progress and asynchronous AI processing |

This phase gives the app its identity (logo, icon, animated splash), makes
Google sign-in required, brings every touch target to 48 dp, animates the
timers and gauges, and translates the interface into 22 languages. The
tests themselves stay in English.

## Decisions taken for this phase

- **Logo**: the "01 · Ascending Path M" concept picked in Stitch, redrawn
  as vectors.
- **Design**: the V1 design is kept (colours, type, components).
- **Sign-in**: required. There is no way into the app without a Google
  account. Since Google is the only method, there is one screen, with no
  separate Login and Sign up tabs.
- **Languages**: every large English-test market. The interface is
  translated; the tests stay in English.
- **Explanations**: hints, explanations, coach feedback and push
  notifications follow the interface language. A setting keeps them in
  English instead.
- **Review**: a language is offered only after a native speaker has
  reviewed it. Today that means English and French.

## Identity

### Logo

- The logo is a white M drawn as one rounded stroke. Its right peak climbs
  higher than the left one, and a gold dot sits on that peak: progress
  toward the target score.
- It sits on an indigo (`#4338CA`) rounded square.
- `lib/ui/brand.dart`:
  - `LogoMarkPainter` paints the mark;
  - `AppIcon` is the icon, also available inverted for indigo backgrounds;
  - `BrandLockup` is the icon with the "TOEFL MASTER" wordmark, always in
    Jost;
  - `AnimatedLogo` is the splash animation.
- `tool/brand/generate.py` writes every other copy from the same geometry:
  - the Android adaptive icon (`ic_launcher_foreground.xml`, its
    background colour, and the monochrome layer for Android 13 themed
    icons);
  - the status-bar notification icon;
  - `docs/brand/*.svg` and the 512 px Play Store icon.
- The old PNG launcher icons (`mipmap-*/ic_launcher.png`) are removed.
- Firebase uses the new notification icon and the indigo accent by default
  (`AndroidManifest.xml`).

### Splash

- The Android system splash is plain indigo:
  - Android 12 and later: no icon (`values-v31` and `values-night-v31`);
  - Android 11 and earlier: `launch_background.xml`.
- The Flutter splash (`lib/features/auth/splash_screen.dart`) then plays on
  the same colour, so there is no jump:
  1. the M is traced;
  2. the gold dot lands on the peak;
  3. "TOEFL MASTER" fades in.
- It stays up while the saved session is read. A thin gold bar appears only
  if that takes unusually long.

## Touch targets and micro-interactions

### 48 dp touch targets

- `test/widget/tap_targets_test.dart` applies Android's accessibility
  guideline (`androidTapTargetGuideline`: every tappable element at least
  48 × 48 dp) to every screen, scrolled from top to bottom:
  - login, the language picker and the welcome screen;
  - the five tabs, notifications, lessons, coach feedback, a result, the
    diagnostic and a full section;
  - the 12 tasks, guided and timed, plus two reading sets after an answer
    (explanation, hint and "Next" on screen).
- It runs in every offered language (today English and French).
- The only failures were the blanks of Complete the Words: 25 to 58 dp wide
  and 29 dp high. Each blank is now at least 48 dp wide, and a 48 dp high
  area around the box also focuses the field. Screen readers report that
  area as the field. Lines without a blank keep their spacing; lines with
  one grow to fit.

### Micro-interactions (`lib/ui/widgets.dart`)

- **Gauges**:
  - progress bars (`ThinProgress`) and skill rings (`RingProgress`) fill up
    when they appear and glide to each new value;
  - scores (`BandFigure`, as in "4.5 / 6.0") count up from 1.0;
  - this covers the home screen, stats, results, the coach feedback and
    the offline pack download.
- **Exam timer** (`TimerPill`):
  - a small disc empties continuously as time runs out, like a kitchen
    timer (`CountdownRing`);
  - the pill fades to red for the last minute;
  - it pulses at each of the last 10 seconds.
- **Speaking**: while recording, a ring around the microphone empties over
  the answer time, and each second slides in.
- Screen readers get the final values straight away, not the animated
  ones.
- Everything is static when the phone asks for reduced motion
  (`Motion.of`).
- `test/widget/motion_test.dart` checks each of these, reduced motion
  included.

## Sign-in and navigation

### Login screen (`lib/features/auth/login_screen.dart`)

- An indigo band at the top holds the logo, the tagline and the language
  button.
- A card with 32 px corners overlaps the band. It holds:
  - a title and a short text;
  - three benefits: progress synced, the 7-day plan, alerts for new
    content;
  - a Google button following Google's branding (`lib/ui/google_logo.dart`
    draws the four-colour "G").
- Under the card: the ETS trademark and non-affiliation notice.
- Error messages for no network, a failed sign-in, and an expired session.
  A cancelled sign-in shows nothing.
- In debug builds with `DEV_LOGIN`, a "Developer sign-in" button. It moved
  here from Settings.

### Route guard (`lib/router.dart`, `lib/state/app_gate.dart`)

- The order is splash → login (when signed out) → welcome (first time
  only) → the app.
- The decision is a pure function, `appRedirect`, which is unit-tested. It
  re-runs whenever the splash, the session or the onboarding state
  changes.
- While a sign-in is in progress, the login screen stays up until the
  account's data has arrived. A returning learner therefore never sees the
  welcome screen.
- A notification tapped while the app was closed is remembered
  (`AppGate.pendingRoute`). It opens once the learner reaches the app.

### Account rules (`lib/state/account_providers.dart`)

- The progress on a phone belongs to one account (`MetaKeys.accountOwner`).
- When another account signs in, the previous account's data is cleared
  first, so two accounts never mix.
- When an account signs in for the first time on a phone, its server copy
  is downloaded before entering. If it has progress, onboarding is skipped.
- Work done in V1, before any sign-in, is uploaded to the first account.
- When the server refuses the session, the app returns to the login screen
  with a message. The progress stays on the phone and is uploaded if the
  same account signs in again.
- In Settings, "Account & sync" now always shows the signed-in account. The
  guest card is removed.

## Languages

### Interface

- 22 languages, in `lib/l10n/languages.dart`:
  - English, French, Spanish, Brazilian Portuguese;
  - Simplified Chinese, Traditional Chinese;
  - Hindi, Bengali, Urdu, Nepali;
  - Arabic, Persian, Turkish;
  - Japanese, Korean, Vietnamese, Indonesian, Thai;
  - Russian, Ukrainian, German, Italian.
- One ARB file per language in `lib/l10n/`: 384 strings each, up from 313.
- Every English string carries a description for translators: what it is,
  where it shows, how long it may be. `tool/l10n/descriptions.py` adds the
  missing ones.
- Which language is shown:
  - the one chosen in the settings, otherwise the phone's language among
    those offered, otherwise English;
  - `zh-TW` and `zh-HK` give Traditional Chinese;
  - any Portuguese gives Brazilian Portuguese.
- The FR/EN toggle (`lib/ui/language_toggle.dart`) is replaced by a
  language picker (`lib/ui/language_picker.dart`):
  - a globe button on the login and welcome screens, and an entry in
    Settings;
  - a sheet listing every language in its own script, plus the phone's
    language.
- Only reviewed languages are offered (`reviewedLanguages`, today `en` and
  `fr`). Building with `--dart-define=SHOW_UNREVIEWED_LANGUAGES=true` offers
  all 22, for reviewers. If a language is hidden after a learner chose it,
  the phone's language is used instead.
- The generated `app_localizations*.dart` files are excluded from the
  analyzer.

### Right-to-left: Arabic, Persian and Urdu

- The interface is mirrored. Paddings and alignments are now directional
  (start and end rather than left and right).
- Test material stays left to right inside a right-to-left interface:
  passages, questions, options, transcripts, model answers and the
  learner's own English (`lib/ui/english.dart`, `EnglishContent`).
- English quoted in a right-to-left sentence uses « » with invisible
  direction marks, so the English text and its punctuation stay in place.
  The review sheet import adds these marks, and a test checks them
  (rules in `docs/i18n/GLOSSARY.md`).

### Fonts

- Jost and Instrument Sans are used for the languages whose alphabet they
  fully cover: en, fr, es, pt, tr, id, de, it.
- Every other language uses the phone's own font for the whole interface,
  so no word mixes two fonts.
- The "TOEFL MASTER" wordmark stays in Jost everywhere.

### Hints, explanations and coach feedback

- **Hand-written bank**: the hints and explanations of its 64 questions and
  items are translated in `assets/content/i18n/<code>.json`. The questions
  themselves stay in English. A missing translation falls back to English.
- **Downloaded items** can carry their own translations, under
  `payload.translations.<language>.<id>`.
- **The 30 imported practice tests**: their 3,540 explanations stay in
  English until their licence is settled.
- **Rubric coach feedback**: each point has a code and its values (word
  count, words per minute, and so on), and it is shown translated
  (`lib/ui/feedback_text.dart`). The English text is still stored.
- **Offline analysis pack**: it is asked to write strengths and
  improvements in the learner's language. The reformulation, the rubric
  criterion names and any quoted English stay in English.
- **New setting**: "Explanations in English", for learners who want full
  immersion.

### Push notifications (backend)

- `backend/app/push_texts.json` holds the push texts in all 22 languages.
  `backend/app/i18n.py` builds them, using each language's plural rules
  (CLDR):
  - one form only in Chinese, Japanese and Korean;
  - four forms in Russian and Ukrainian;
  - six forms in Arabic.
- Phone language tags are normalised:
  - `zh-TW`, `zh-HK` and `zh-Hant` give Traditional Chinese;
  - `pt-BR` gives Portuguese;
  - `in` gives Indonesian;
  - unknown languages get English.
- The app sends its interface language as a BCP 47 tag, so pushes match
  what the learner reads in the app.

## Translation quality

- **`docs/i18n/GLOSSARY.md`**: the translation rules, covering:
  - what stays in English, and which names are forbidden;
  - numbers and plurals;
  - placeholders;
  - quotation marks per language and right-to-left marks;
  - section names, forms of address, tone, and length budgets.
- **`docs/i18n/glossary.csv`**: 20 key terms side by side in the 22
  languages.
- **`docs/i18n/REVIEW.md`**: the native reviewer workflow. It ends with
  adding the language to `reviewedLanguages`.
- **`tool/l10n/review_sheet.py`** builds and reads the review sheets:
  - `export <code>` writes a CSV with every interface string, hint,
    explanation and push text, its context and the English source;
  - `import <code> <csv>` writes the corrections back into the right
    files;
  - `glossary` rebuilds `glossary.csv`.
- **Screenshots** (`test/screenshots/screenshots_test.dart`, opt-in with
  `SCREENSHOTS=1`):
  - eight screens per language with real fonts (login, welcome, home,
    practice, coach, stats, settings, and a timed Complete the Words task),
    written to `build/screenshots/<code>/`;
  - used to check layouts and attached to the review sheets;
  - `tool/screenshots/extract_cjk.py` prepares the Chinese, Japanese and
    Korean fonts for them.

## Android

- `build.gradle.kts`: when `flutter run` targets an x86_64 PC emulator, the
  arm64-only packaging is lifted. Phones and release builds stay arm64
  only. On such an emulator the offline pack is unavailable and the rubric
  coach is used.

## Tests

- `test/l10n/arb_check_test.dart` checks every language:
  - same keys as English;
  - placeholders and the plural forms each language needs;
  - nothing left in English by mistake (`test/l10n/same_as_english.json`
    lists the intended exceptions);
  - brand and test names kept, and the engine never named;
  - length budgets;
  - content translations complete;
  - each language's own quotation marks;
  - right-to-left direction marks.
- `test/domain/languages_test.dart` covers:
  - the language list matches the ARB files;
  - only reviewed languages are offered;
  - matching the phone's language;
  - right-to-left flags;
  - BCP 47 tags.
- `test/widget/auth_flow_test.dart` covers:
  - the splash, then the required sign-in;
  - the expired-session message;
  - the login screen following the chosen language;
  - the `appRedirect` rules.
- `test/widget/tap_targets_test.dart` and `test/widget/motion_test.dart`:
  see "Touch targets and micro-interactions" above.
- `backend/tests/test_i18n.py` covers:
  - push texts complete in the 22 languages, with their placeholders;
  - plural rules, including Russian and Arabic;
  - tag normalisation and the English fallback.
- Results at the end of the phase:
  - `flutter analyze`: no issues;
  - `flutter test`: 244 passed, 23 skipped (the opt-in screenshot tests);
  - backend `pytest`: 78 passed.
- Screenshots were rendered for Arabic, Persian, Urdu, Thai, German and
  French.

## Still open

- **Native review** of the 20 languages other than English and French. They
  stay hidden until reviewed (`docs/i18n/REVIEW.md`).
  - The German "Settings" tab, "Einstellungen", is too long for the tab bar
    and breaks before its last letter. The reviewer should pick a shorter
    word.
  - "Impostazioni" (Italian) and "Налаштування" (Ukrainian) are close to
    the limit too; check them in the screenshots.
- **Practice-test explanations**: they stay in English until the tests'
  licence is settled.
- **Not verified on a device**: no emulator or phone run, and real Google
  sign-in and Firebase push are still untested.
