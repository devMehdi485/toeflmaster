# Content bank format

Practice content lives in folders of four JSON files (`reading.json`,
`listening.json`, `writing.json`, `speaking.json`). The app reads every folder
listed in `ContentBank.folders` (`lib/data/content_repository.dart`) at
start-up and merges them:

- `assets/content/`: hand-written items;
- `assets/content/practice_tests/`: the 30 imported practice tests, written by
  `tool/import_practice_tests.py`. Do not edit these files by hand: run the
  importer again instead.

A new bank only needs to follow this format, in one of these folders or in a
new folder added to `ContentBank.folders` and to the assets of `pubspec.yaml`.
`test/domain/content_bank_test.dart` checks the format: run
`flutter test test/domain/content_bank_test.dart` after any change.

Every item has:

- `id`: unique across the whole bank. Practice history stores ids, so the app
  can offer items the learner has not seen yet. Never reuse an id for
  different content.
- `level`: difficulty from 1 (easiest) to 5. The adaptive engine picks the
  item closest to the learner's level in each skill.

Text must be original or licensed for redistribution. Do not paste items from
ETS practice tests or other published material.

## reading.json

```json
{
  "version": 2,
  "completeTheWords": [ ... ],
  "sets": [ ... ]
}
```

### Complete the Words

```json
{
  "id": "ctw-l2-coffee",
  "level": 2,
  "title": "Coffee and Trade",
  "timeLimitSec": 180,
  "text": "Coffee first grew in Ethiopia. Tod[ay] it i[s] grown i[n] more th[an] seventy countries ..."
}
```

Write a gap as the letters shown, then the missing letters in square brackets:
`tod[ay]` shows "tod" and asks for "ay". The official task keeps the first
sentence whole, then removes the second half of every second word; use ten
gaps. `tool/complete_the_words.py` turns a plain paragraph into this markup.

### Read in Daily Life and Read an Academic Passage

```json
{
  "id": "rd-l1-library-notice",
  "type": "readDailyLife",
  "level": 1,
  "title": "Library Notice",
  "context": "Read a notice.",
  "timeLimitSec": 120,
  "lines": ["MAIN LIBRARY — NEW HOURS", "Starting September 4, ..."],
  "questions": [
    {
      "id": "rd-l1-library-notice-q1",
      "prompt": "What is the main purpose of the notice?",
      "options": ["...", "...", "...", "..."],
      "answer": 0,
      "explanation": "Why the answer is right, and why the trap is wrong.",
      "blocker": "detailComprehension",
      "hint": "Optional. Shown in guided practice only."
    }
  ]
}
```

- `type`: `readDailyLife` (2 or 3 questions) or `readAcademicPassage`
  (about 200 words, 5 questions).
- `lines`: paragraphs. A line can also be `{"speaker": "Ana", "text": "..."}`
  for text messages or chats.
- `answer`: index of the right option, from 0.
- `blocker`: what a wrong answer reveals (list below).

## listening.json

```json
{ "version": 2, "sets": [ ... ] }
```

Same shape as reading sets. `lines` is the script; it is shown as a
transcript in guided practice only. Use `{"speaker": "Woman", "text": "..."}`
or `"Man"` so the two voices differ.

`audio` (optional) is the asset path of a recording of the script, such as
`"assets/audio/pt01-L1-09.ogg"`. The app plays it; without one, or if it
cannot be played, text-to-speech reads `lines` aloud. Any format Android
plays works; the importer writes mono Opus at 24 kbit/s. The asset folder must
be listed in `pubspec.yaml`.

| `type` | Script | Questions |
|---|---|---|
| `listenChooseResponse` | one sentence | 1: the best reply |
| `listenConversation` | 4–6 turns | 2 |
| `listenAnnouncement` | one speaker | 2 |
| `listenAcademicTalk` | short lecture | 4 |

## writing.json

```json
{
  "version": 2,
  "buildSentence": [ ... ],
  "tasks": [ ... ]
}
```

### Build a Sentence

```json
{
  "id": "bs-l1-weekend",
  "level": 1,
  "prompt": "What did you do last weekend?",
  "prefix": "I",
  "suffix": ".",
  "answer": ["went", "hiking", "with", "my roommates"],
  "distractors": ["go"],
  "explanation": "Past events need the past tense \"went\", not \"go\"."
}
```

`answer` holds the chunks in the right order; the learner taps them between
`prefix` and `suffix`. Add one distractor.

### Write an Email

```json
{
  "id": "we-l2-roommate-party",
  "type": "writeEmail",
  "level": 2,
  "title": "Inviting a Classmate",
  "minWords": 80,
  "timeLimitSec": 420,
  "scenario": "The situation, in two or three sentences.",
  "emailTo": "sam.taylor@campus.edu",
  "emailSubject": "Celebration dinner",
  "bullets": ["First thing to do.", "Second.", "Third."],
  "modelAnswer": "A strong answer, used as the reformulation when the AI model is off."
}
```

### Write for an Academic Discussion

```json
{
  "id": "ad-l3-remote-work",
  "type": "academicDiscussion",
  "level": 3,
  "title": "Remote Work",
  "minWords": 100,
  "timeLimitSec": 600,
  "scenario": "Your professor is teaching a class on business.",
  "bullets": ["Express and support your opinion.", "Make a contribution to the discussion."],
  "professor": {"author": "Dr. Diaz", "text": "The question to the class."},
  "students": [
    {"author": "Maya", "text": "A first opinion."},
    {"author": "Leo", "text": "A different opinion."}
  ],
  "modelAnswer": "A strong contribution that refers to a classmate."
}
```

## speaking.json

```json
{
  "version": 2,
  "listenAndRepeat": [ ... ],
  "interviews": [ ... ]
}
```

### Listen and Repeat

```json
{
  "id": "lr-l1-library-tour",
  "level": 1,
  "title": "Library Orientation",
  "scenario": "Where the learner is and who speaks.",
  "sentences": ["Seven sentences,", "getting longer,", "..."]
}
```

Use exactly seven sentences, from about 5 to 20 words. The answer time (8 to
12 seconds) follows the sentence length. `audio` (optional) lists one
recording per sentence, in the same order.

### Take an Interview

```json
{
  "id": "ti-l2-campus-life",
  "level": 2,
  "title": "Campus Life Survey",
  "scenario": "Who is asking and why.",
  "questions": ["Four questions,", "from personal", "to opinion", "..."],
  "modelAnswers": ["One strong answer per question."],
  "answerSeconds": 45
}
```

`audio` (optional) lists one recording per question, in the same order.

## Blockers

`blocker` must be one of:

| Value | Meaning |
|---|---|
| `detailComprehension` | missed a stated detail |
| `inference` | missed an implied meaning |
| `vocabulary` | a word or expression blocked understanding |
| `grammar` | form or word order |
| `organization` | structure and linking of ideas |
| `argumentation` | position, reasons and examples |
| `socialConventions` | tone, greeting, polite requests |
| `timeManagement` | ran out of time |
| `fluency` | pauses and hesitations when speaking |
| `intelligibility` | speech not recognized clearly |
