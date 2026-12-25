# Reviewing a translation

The app's interface is translated into 22 languages, but a language reaches
learners only after a native speaker has reviewed it. The list is
`reviewedLanguages` in `lib/l10n/languages.dart`; today it holds English and
French. The other languages are written and pass every automatic check, but
the language picker hides them.

This page is the workflow for one language. Examples use German (`de`).

## 1. Prepare the material (developer)

```sh
# The review sheet: every string with its context, the English and the
# current translation. Written to build/l10n_review/de.csv.
python3 tool/l10n/review_sheet.py export de

# Screenshots of the main screens in that language, to build/screenshots/de/.
# Needs the Noto fonts (fonts-noto-core, fonts-noto-cjk).
SCREENSHOTS=1 SCREENSHOT_LANGS=de flutter test test/screenshots \
  --dart-define=SHOW_UNREVIEWED_LANGUAGES=true
```

For a review on a phone, build the app with
`--dart-define=SHOW_UNREVIEWED_LANGUAGES=true`. All 22 languages then show up
in the picker on the sign-in screen and in Settings.

Send the reviewer:

- the CSV,
- the screenshots,
- [GLOSSARY.md](GLOSSARY.md), the rules,
- [glossary.csv](glossary.csv), the shared terms in every language,
- and, if possible, the reviewer build.

## 2. Review (native speaker)

Open the CSV in a spreadsheet (LibreOffice, Excel or Google Sheets: it is
UTF-8). It has one row per string, in three blocks:

1. **Interface**: buttons, titles, messages. The `context` column says where
   each string appears, what its `{placeholders}` hold and how long it may
   be.
2. **Exercises** (`content:…`): the hints and explanations shown after an
   answer. The English words they quote come from the test and stay in
   English.
3. **Notifications** (`push:…`): what the server sends to the phone. The
   counted forms list which numbers each plural form is used for.

Write in two columns only:

- **correction**: the full corrected text. Leave it empty when the
  translation is right.
- **comment**: anything for the developer: a question, a doubt, a term to
  change everywhere.

Do not edit the other columns. Keep every `{placeholder}` exactly as it is.
For anything else, follow GLOSSARY.md.

Things to check, in order of importance:

1. **Meaning**: the translation says what the English says, nothing more
   and nothing less.
2. **Naturalness**: it reads like an app written in your language, not like
   a translation.
3. **Consistency**: the same English term has the same translation
   everywhere (glossary.csv).
4. **Fit**: on the screenshots, no text is cut off or crowded. If a string is
   too long, suggest a shorter one.

## 3. Import (developer)

```sh
python3 tool/l10n/review_sheet.py import de path/to/de-reviewed.csv
flutter gen-l10n
flutter test test/l10n
(cd backend && .venv/bin/python -m pytest tests/test_i18n.py)
```

The import copies every correction into `lib/l10n/app_de.arb`,
`assets/content/i18n/de.json` and `backend/app/push_texts.json`. For Arabic,
Persian and Urdu it also adds the invisible direction marks (GLOSSARY.md).

If a test fails, the correction broke a rule: a placeholder dropped, a
plural form missing, a string over its length budget. Fix it in the file and
check with the reviewer. Read the comments column and settle every comment.
Then render the screenshots again and look at them.

## 4. Release the language

Add the code to `reviewedLanguages` in `lib/l10n/languages.dart`:

```dart
const reviewedLanguages = {'en', 'fr', 'de'};
```

Then run `flutter test` and ship.

## Adding a language

1. Add it to `appLanguages` in `lib/l10n/languages.dart`, with `rtl: true`
   for a right-to-left script.
2. Write `lib/l10n/app_<code>.arb` (all the English keys) and
   `assets/content/i18n/<code>.json` (every hint and explanation).
3. Add it to `backend/app/push_texts.json`. If its plural rules are new, add
   them to `plural()` in `backend/app/i18n.py`, `plural_examples()` in
   `tool/l10n/review_sheet.py` and `_categories` in
   `test/l10n/arb_check_test.dart`.
4. Add its section names, form of address and quotation marks to
   GLOSSARY.md, then follow the review steps above.

`flutter test test/l10n` and `backend/tests/test_i18n.py` fail until every
step is done.
