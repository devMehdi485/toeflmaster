# Translation rules

These rules apply to every language of TOEFL MASTER. They cover the interface
(`lib/l10n/app_<code>.arb`), the hints and explanations of the exercises
(`assets/content/i18n/<code>.json`) and the push notifications
(`backend/app/push_texts.json`). The shared terms, side by side in every
language, are in [glossary.csv](glossary.csv). Regenerate that file after a
change with `python3 tool/l10n/review_sheet.py glossary`.

The automatic checks (`flutter test test/l10n`,
`backend/tests/test_i18n.py`) enforce every rule marked ✔.

## What stays in English

The test itself is always in English. Learners prepare for an English exam.

- The passages, recordings, transcripts, questions, answer options and model
  answers.
- English words quoted from the test, in explanations and feedback: *the
  notice says «will now close at 5 p.m.»*. Translate the sentence around the
  quote, never the quote.
- The official task names: *Complete the Words*, *Read in Daily Life*,
  *Write an Email*, *Take an Interview*, and so on.
- These names, written exactly as here ✔: **TOEFL**, **TOEFL iBT**,
  **TOEFL MASTER**, **ETS**, the plan names **Free Starter** and
  **Exam Pass**, and the two offline packs, **Coach Mehdi** (the larger
  one) and **Coach Aaron** (the lighter one).

## What must never appear

- ✔ The name of any AI model or AI company. The engine is only ever the
  **AI Coach**, the **pedagogical analysis engine** or the **Offline Analysis
  Pack**, in each language's words from glossary.csv.
- An official score. Scores are always a **pedagogical estimate**: never
  translate them as "official", "certified" or "guaranteed".

## Numbers

- ✔ Scores use a decimal point in every language: `/ 6.0`, `4.5`. Never
  write `6,0`, even in French or German.
- Use Western digits (0–9) everywhere, including Arabic, Persian, Urdu,
  Hindi, Bengali, Nepali and Thai.
- ✔ Plurals use the language's CLDR categories:

  | Categories | Languages |
  |---|---|
  | one, other | en, de, tr, ur, ne (one = exactly 1); hi, bn, fa (one = 0 and 1) |
  | one, many, other | fr, pt (one = 0 and 1), es, it (one = 1) |
  | one, few, many, other | ru, uk |
  | zero, one, two, few, many, other | ar |
  | other only | zh, zh_Hant, ja, ko, vi, id, th |

  `=1` may replace `one` where *one* means exactly 1. `=0` and `=2` may
  replace `zero` and `two` in Arabic. In Arabic, write *one* and *two* as
  words, with no figure (يوم واحد، يومان).

## Placeholders

- ✔ Keep every `{placeholder}`, unchanged and untranslated.
- Never attach a suffix, case ending or particle to a placeholder. What
  fills it can be a word or a number of any shape, so the ending will be
  wrong some of the time:
  - Turkish: no `{name}'in`, `{level}'e`. Rephrase: *Seviye: {level}*.
  - Korean: no 이/가, 을/를, 은/는, 와/과 after a placeholder or a quote.
    Rephrase, for example *레벨 {level} 문제예요*.
  - Bengali: no -এর or -কে after a placeholder: *সহপাঠী {name} যা বলেছেন…*.
  - Japanese: a particle after a placeholder is fine (は, が and の don't
    change with the word).

## Quotation marks

✔ Each language uses its own marks. Straight typewriter quotes (") are for
English only.

| Marks | Languages |
|---|---|
| « » (with a space inside) | fr |
| « » | ru, uk |
| „ “ | de |
| “ ” | es, pt, it, tr, id, vi, ko, zh, hi, bn, ne, th |
| 「 」 | ja, zh_Hant |
| « » plus invisible direction marks (below) | ar, fa, ur |

### Right-to-left languages (ar, fa, ur)

English inside Arabic-script text needs invisible direction marks. Without
them the phone draws English punctuation on the wrong side. `rtl_marks()` in
`tool/l10n/review_sheet.py` adds them when it imports a review sheet, and ✔
the tests check for them:

- U+200E (left-to-right mark) before a closing » that follows punctuation:
  «I believe…‎».
- U+200E before the hyphen of a suffix: ‎-s.
- U+200F (right-to-left mark) between an English word and a following «, or
  between » and a following English word: *تجيب Maya: ‏«I'll pick it up»*.
- Don't end a sentence on an English word when the next one starts with
  English. *…لمؤسسة ETS. أما TOEFL MASTER ف…* reads well; *…ETS. TOEFL
  MASTER…* runs the two names together.

Use quotes with « », never “ ”.

## Section and skill names

| Rule | Languages | Example |
|---|---|---|
| English | fr, es, pt, de, it, tr, id, vi | Reading, Listening, Writing, Speaking |
| Translated | ru | Чтение, Аудирование, Письмо, Говорение |
| | uk | Читання, Аудіювання, Письмо, Говоріння |
| | zh | 阅读, 听力, 写作, 口语 |
| | zh_Hant | 閱讀, 聽力, 寫作, 口說 |
| | ar | القراءة، الاستماع، الكتابة، التحدث |
| | th | การอ่าน, การฟัง, การเขียน, การพูด |
| Transliterated, as learners say them | ja | リーディング, リスニング, ライティング, スピーキング |
| | ko | 리딩, 리스닝, 라이팅, 스피킹 |
| | hi | रीडिंग, लिसनिंग, राइटिंग, स्पीकिंग |
| | bn | রিডিং, লিসেনিং, রাইটিং, স্পিকিং |
| | ne | रिडिङ, लिसनिङ, राइटिङ, स्पिकिङ |
| | ur | ریڈنگ، لسننگ، رائٹنگ، اسپیکنگ |
| | fa | ریدینگ، لیسنینگ، رایتینگ، اسپیکینگ |

## Addressing the learner

| Language | Form | Notes |
|---|---|---|
| fr | vous | |
| es | tú | |
| pt | você | Brazilian Portuguese |
| de | du | |
| it | tu | |
| tr | siz | |
| id | Anda | |
| vi | bạn | |
| ru | вы | lowercase |
| uk | ви | lowercase; apostrophe ’ |
| zh | 你 | Simplified, mainland usage |
| zh_Hant | 你 | Traditional, Taiwan usage (網路, 計畫) |
| ja | です/ます | |
| ko | 해요체 | |
| hi | आप | gender-neutral: passive voice, imperatives, ने with object agreement |
| bn | আপনি | |
| ne | तपाईं | honorific verb forms |
| ur | آپ | gender-neutral: avoid gendered present-tense verbs |
| ar | — | Modern Standard Arabic, gender-neutral: masdar (*إضافة مثال*), passive voice and يُنصح بـ instead of 2nd-person verbs |
| fa | شما | plural verbs; zero-width non-joiner inside words (می‌شود، پاسخ‌ها، مناسب‌ترین) |
| th | คุณ | no ครับ/ค่ะ (gendered); no full stops, a space ends a sentence |

## Tone

The learner is an adult preparing for an exam: be warm, direct and concrete,
not childish or overly formal. Feedback names the problem, then the fix.
Keep it short: ✔ each string has a length budget. Navigation tabs get 14
characters. Buttons get 1.7 times the English length, at least 30 and at
most 52 characters.
