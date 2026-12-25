# V2 · Improvements: level test, program to exam day, redesign

| | |
|---|---|
| Branch | `V2/improvements` |
| Based on | `main` after Phase 4 ([PHASE4.md](PHASE4.md)) |
| Next | Phase 5: freemium and subscriptions (postponed) |

A round of improvements asked for after Phase 4, before billing:

- **Level test**: required before anything else, resumed where it was left
  when the app is closed, and different for every learner.
- **My Program**: after the test the learner gives an exam date, a target
  and a daily time. The phone builds a program up to exam day. It replaces
  the "7-day plan", which read as if the app lasted seven days.
- **Redesign of the five tabs**: less on each page, one clear main action,
  and motion. The five bottom tabs are kept.
- **Logo sound**: the final "dong" is replaced by a hit taken from a
  recording.
- **Languages**: all 22 interface languages are offered.

## Decisions taken for this round

- **The level test cannot be skipped.**
  - The "Skip for now" button is gone.
  - Quitting the app no longer counts the test as done.
  - Accounts that skipped it before must take it.
- **Resuming**: the test reopens at the exercise where the learner left,
  with the same questions. An exercise that was started begins again.
- **Each level test is different**: items are drawn at random among those
  at the right level. Items already seen (a previous test, practice) come
  last.
- **The program is computed on the phone**, not on the server.
  - It works offline.
  - It is a pure function of the results, the goal and the date, so it is
    the same on every phone and is rebuilt whenever one of them changes.
- **"Plan sur 7 jours" becomes "Mon programme"** everywhere. The login
  benefit line reads « Un programme sur mesure, jusqu'au jour de votre
  examen » (English: "A program made for you, up to exam day").
- **The program has four phases**: Foundations, Strengthening, Exam
  simulations, Final stretch.
- **The fake price cards are removed** from the first screen. Billing comes
  in Phase 5.
- **Redesign**:
  - Home came first; the user validated it from screenshots before the
    other tabs were done.
  - The five bottom tabs stay.
  - Main actions sit low on the screen, within reach of the thumb.
- **All 22 languages are offered**.
  - Until now only English and French, the two reviewed by native speakers,
    were shown.
  - The others pass every automatic check.
  - `hiddenLanguages` in `lib/l10n/languages.dart` can take a faulty one out
    of the picker until it is fixed.

## Level test

### Required, and resumed

- The first steps are now three stages (`OnboardingStage` in
  `lib/state/program_providers.dart`): level test, goal, then the app.
  - The stage is "level test" until the last step has been answered on this
    phone (`diagnosticCompleted`) or a test is in the synced history.
  - The router (`appRedirect` in `lib/state/app_gate.dart`) sends every
    other route to the welcome screen until then, and to the goal screen
    after.
- A test in progress is a `DiagnosticDraft` (`lib/state/diagnostic_draft.dart`).
  - It is saved in the preferences (`diagnosticDraft`) after each exercise.
  - It holds the items drawn for each step, the results of the steps done
    and the analysis group of the Writing and Speaking answers.
- Leaving the test asks "Pause the test?": "Keep Going" or "Pause".
  Answers given so far are kept.
- The welcome screen in resume mode shows "Welcome back".
  - It shows the exercises done (for example "3 / 8") and the minutes left.
  - It has a "Resume the Test" button.
- Signing out, signing in with another account or resetting the progress
  forgets the draft and the first steps (`firstStepsResetProvider`).
- A returning learner whose test is on the server skips it on a new phone,
  and keeps their goal.

### Different for everyone

- `DiagnosticPlan.draw` picks each step's items at random among those at the
  step's level. Unseen items come first.
- The task screens rebuild a drawn item from its ids
  (`contentFromIds` in `lib/features/tasks/task_kit.dart`), so a resumed
  test shows the same questions.
- `ContentRepository` takes an optional `Random` everywhere, so practice
  also varies and tests stay reproducible.

### Screens

- **Welcome**:
  - the name;
  - a level test card: about 30 minutes, the four skills, the steps as
    dots, "Start the Test";
  - three reasons to take it.
- **Results**: the bottom button is now "Build My Program". When Writing or
  Speaking are still being analysed, a line says the program will follow
  their scores.

## My Program

### The goal (three steps)

The goal screen (`lib/features/program/goal_screen.dart`) comes after the
results. It also opens from Settings ("My goal") and from the program
screen.

1. **Exam date**:
   - a date picker;
   - shortcuts "In 1 month", "In 2 months", "In 3 months";
   - a "No date yet" switch, for an open program.
2. **Target band**: a slider from 3.0 to 6.0. It shows the 0–120
   equivalent and the CEFR level, plus the learner's level today.
3. **Time per day**: 10 min, 30 min or 1 h, with what a session holds at
   that length.

"Create My Program" saves the goal and shows a short building animation.
The program screen then opens. The target and the exam date are also sent
to the profile on the server, so they follow the learner.

### How the program is built

`StudyProgram.build` (`lib/domain/study_program.dart`):

- **Weeks**:
  - With an exam date, they are counted back from it. The last week ends on
    exam day and the first may be shorter.
  - Without a date, the program has 8 weeks and grows by 4 when the learner
    gets within 2 weeks of its end.
- **Phases**:
  - With a date:
    - the last week is the final stretch;
    - the two before it are exam simulations;
    - of the weeks before those, the first 45 % are foundations and the
      rest strengthening.
  - Without a date: 3 weeks of foundations, then strengthening.
- **Focus of the week**:
  - Skills further from the target get proportionally more weeks (highest
    averages method).
  - A skill never leads three weeks in a row.
- **Pace**: the goal is called ambitious when it needs more than 0.25 band
  a week.

### The week's plan

- The plan of the current week (`RevisionPlanner.build`) now takes the
  phase and the week's focus skill.
  - The focus skill leads the week, and only its blockers are attacked.
  - Foundations is guided practice and targeted drills.
  - Strengthening adds timed sections.
  - Simulations are mostly timed sections in every skill.
  - The final stretch is short timed sections and reviews, with a light day
    before the exam.
- `programWeekKeeperProvider` rebuilds the plan when the program enters a
  new week or phase. The key of the last plan built is kept in the
  preferences (`planWeek`).
- After each analysis, and from "Add to My Program" on a feedback screen,
  the plan is rebuilt with the same phase and focus.

### Program screen

`lib/features/program/program_screen.dart`, opened from Home:

- the countdown to the exam (or the open program), today's band and the
  goal;
- the current phase, with a timeline of the four phases and a marker for
  today;
- this week: the focus skill and the 7 days, each with its activity. Today
  opens the session sheet;
- the next four weeks with their dates, phase and focus;
- the daily time, and a note when the goal is ambitious or already reached.

## Redesign

### Shared pieces

- `lib/ui/motion.dart`:
  - `Reveal`: cards fade and slide in one after another, 55 ms apart.
  - `Pressable`: a card sinks slightly under the finger.
  - `CountUp`: a number counts up to its value.
  - `Haptics`: a light vibration for choices and main actions.
  - Everything shows its end state at once when the phone asks for reduced
    motion.
- `lib/ui/hero_panel.dart`:
  - `HeroPanel`: the one indigo-to-royal panel that draws the eye on a
    screen, with the logo's path faintly behind it.
  - `HeroChip`: a small label on it.
- `lib/ui/tab_kit.dart`: the large tab title, `IconTile`, and
  `SettingsGroup` and `SettingsTile` for grouped rows.
- Bottom sheets now open above the tab bar, so their end is never hidden.
  This covers the session time, badges, language and a skill's exercises.

### Home

- **"Today's Session"** in the panel:
  - the skill and activity of the plan day;
  - the daily goal ring;
  - the exam countdown;
  - the XP level;
  - a large white "Start a 30 min Session" button.
- **"My Program"**: the week and phase, and the 7 days as small tiles
  (done, today, to come). It opens the program.
- **The level**: the overall estimate, its 0–120 equivalent and CEFR level,
  and one ring per skill. It opens Stats.
- Removed from Home:
  - the 7-day plan card;
  - the blocker line;
  - "Only today's exercise";
  - the skill breakdown.

### Practice

- "Recommended for You" in the panel: the exercise of the plan day.
  - It shows the skill and the activity.
  - A coached task is chosen when the plan asks for one.
  - Among the candidates, the one practised least recently wins.
- The guided / timed switch, then the four skills as tiles with their level
  on 5.
- A skill opens a sheet with its exercises. In timed mode, the sheet also
  has its full section.
- The page is half as tall as before.

### AI Coach

- The panel lists the three coached tasks, each ready to start.
- Below it: the offline pack's state, the recurring blockers, and the
  latest feedback with a small score ring.

### Stats

- The panel shows the level as a gold ring, with the streak, the badges and
  the XP.
- Then the score chart and the mastery of each skill.
- Badges show two rows, then "Show More". The recent sessions show five,
  then "Show More".

### Settings

- A profile card: avatar, name, email, sync state and a sync button.
- Then short groups, each row with its icon:
  - Study: goal, session length, reminder;
  - Preferences: name, language, explanations in English, sounds;
  - AI Coach;
  - Progress: retake the level test, reset;
  - Account: sign out, delete;
  - About.
- The offline pack has its own page (`/settings/coach`, `CoachPackScreen`):
  - what is sent to the server;
  - the pack's state and version, Wi-Fi only, download or remove;
  - the rule-based fallback.

## Logo sound

- `tool/audio/generate_sfx.py --logo-hit FILE` ends the logo sound with the
  loudest event of a recording (any file ffmpeg reads, a video included),
  in place of the synthesised bells.
- `assets/sounds/logo.ogg` was regenerated this way from a recording
  supplied by the project owner. The recording itself stays out of the
  repository.
- Without `--logo-hit`, the script still produces the original ending.

## Translations

- 60 strings were added and 10 changed in the 22 languages; 36 strings no
  longer used were removed.
  - Added: level test, goal, program, phases, Home, Practice and Stats.
  - Changed: the plan wording becomes the program, and "diagnostic" becomes
    "level test".
- Terms per language follow [GLOSSARY.md](../i18n/GLOSSARY.md). For example:
  - "Level Test": Test de niveau, Einstufungstest, 水平测试;
  - "My Program": Mon programme, Mein Trainingsplan, Lộ trình của tôi.
- `docs/i18n/glossary.csv` and the review sheet's glossary entries are
  updated.
- `test/l10n` checks all of them (placeholders, plural forms, lengths,
  glossary rules).

## Tests

- `test/domain/study_program_test.dart`:
  - weeks counted back from the exam;
  - phase order, a 2-week program, exam day;
  - countdown and elapsed share;
  - the ambitious pace;
  - the open program and its growth;
  - focus allocation and the no-three-in-a-row rule;
  - the phase-aware week plan.
- `test/domain/diagnostic_draw_test.dart`:
  - the draw follows the plan;
  - different seeds give different tests;
  - seen items are reused less;
  - items rebuilt from their ids;
  - the draft's JSON round trip.
- `test/widget/auth_flow_test.dart`: the routes allowed at each stage.
- `test/widget/app_flow_test.dart`:
  - First launch: no skip button, the test starts, pausing leads to
    "Welcome back", other tabs stay closed, and the test resumes.
  - The Practice and Settings paths follow the new layout.
- `test/widget/tap_targets_test.dart` also checks the offline pack page.
- `test/domain/languages_test.dart`: every language is offered, and a
  hidden one is never picked.

`flutter analyze`: no issues. `flutter test`: 317 passed, 24 skipped.

## Still open

- **Translation review**: the 20 languages other than English and French
  have not been reviewed by native speakers
  ([REVIEW.md](../i18n/REVIEW.md)).
- **Logo sound rights**: the landing hit comes from a recording of another
  app's start-up sound. Check the right to use it before a store release,
  or switch back to the synthesised ending (run the script without
  `--logo-hit`).
- **Focus music**: still waiting for tracks from the project owner.
- **Billing**: Phase 5, postponed.
- **Device check**: the screens were checked in rendered screenshots and
  tests, not yet on a phone.
