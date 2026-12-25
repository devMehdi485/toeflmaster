#!/usr/bin/env python3
"""Review sheets for native reviewers (see docs/i18n/REVIEW.md).

    python3 tool/l10n/review_sheet.py export de     # build/l10n_review/de.csv
    python3 tool/l10n/review_sheet.py import de path/to/de.csv
    python3 tool/l10n/review_sheet.py glossary      # docs/i18n/glossary.csv

A sheet has one row per string: the interface strings (lib/l10n/app_<code>.arb),
the hints and explanations of the exercises (assets/content/i18n/<code>.json),
then the push notifications the server sends (backend/app/push_texts.json). Reviewers fill in "correction" and
"comment" only; import copies every correction into the files. The CSV is
UTF-8 with a byte order mark, so spreadsheets open it with the right
characters.
"""
import csv
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
L10N = ROOT / "lib/l10n"
CONTENT = ROOT / "assets/content"
OUT = ROOT / "build/l10n_review"
PUSH = ROOT / "backend/app/push_texts.json"
COLUMNS = ["key", "context", "english", "translation", "correction", "comment"]

# Right-to-left languages quote English with « » (docs/i18n/GLOSSARY.md).
# Invisible marks keep English and its punctuation in place: a left-to-right
# mark (U+200E) before a closing » that follows punctuation and before the
# hyphen of a suffix such as -s, a right-to-left mark (U+200F) between an
# English word and a following « or a preceding ».
RTL = {"ar", "fa", "ur"}
LRM, RLM = "\u200e", "\u200f"
_NEUTRAL = r"[\s.,:;!?'’()\-]*"


def rtl_marks(text: str) -> str:
    text = text.replace(LRM, "").replace(RLM, "")
    text = re.sub(r"([.,…!?:;'’)])»", "\\1" + LRM + "»", text)
    text = re.sub(r"(^|\s)-(?=[A-Za-z])", "\\1" + LRM + "-", text)
    text = re.sub(r"([A-Za-z]" + _NEUTRAL + ")«", "\\1" + RLM + "«", text)
    text = re.sub(r"»(?=" + _NEUTRAL + "[A-Za-z])", "»" + RLM, text)
    return text


def load(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8")) if path.exists() else {}


def save(path: Path, data: dict) -> None:
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def english_content() -> dict[str, dict[str, str]]:
    found: dict[str, dict[str, str]] = {}

    def walk(o):
        if isinstance(o, dict):
            for field in ("explanation", "hint"):
                v = o.get(field)
                if isinstance(v, str) and v.strip():
                    found.setdefault(o["id"], {})[field] = v
            for v in o.values():
                walk(v)
        elif isinstance(o, list):
            for v in o:
                walk(v)

    for name in ("reading", "listening", "writing", "speaking"):
        walk(load(CONTENT / f"{name}.json"))
    return found


# What each push text is, for the reviewer. {n} is a number, {what} the
# counted texts, {a} and {b} two of them.
PUSH_CONTEXT = {
    "content.title": "Push notification title: new exercises or lessons were published",
    "items": "Push notification: a number of new exercises",
    "courses": "Push notification: a number of new lessons",
    "and": "Push notification: joins the two counts, e.g. \"2 new exercises and 1 new lesson\"",
    "ready": "Push notification body, around the counts ({what})",
    "analysis.title": "Push notification title: the coach's analysis of a Writing or Speaking answer is ready",
    "analysis.body": "Push notification body under that title",
}
PUSH_GROUPS = ["content.title", "items", "courses", "and", "ready", "analysis.title", "analysis.body"]
CATEGORIES = ["zero", "one", "two", "few", "many", "other"]


def plural_examples(code: str) -> dict[str, str]:
    """Which numbers take each CLDR plural form, as backend/app/i18n.py counts."""
    if code == "ar":
        return {"zero": "0", "one": "1", "two": "2", "few": "3 to 10, 103",
                "many": "11 to 99", "other": "100, 101, 102"}
    if code in ("ru", "uk"):
        return {"one": "1, 21, 31", "few": "2 to 4, 22 to 24",
                "many": "0, 5 to 20, 25 to 30", "other": "fractions only"}
    if code in ("fr", "pt", "hi", "bn", "fa"):
        return {"one": "0 and 1", "other": "2 and more"}
    if code in ("zh", "zh_Hant", "ja", "ko", "vi", "id", "th"):
        return {"other": "every number"}
    return {"one": "1", "other": "every other number"}


def push_rows(code: str) -> list[list[str]]:
    push = load(PUSH)
    en, theirs = push["en"], push.get(code, {})
    examples = plural_examples(code)

    def order(key: str) -> tuple[int, int]:
        group, _, category = key.partition(".")
        if group in ("items", "courses", "ready"):
            return PUSH_GROUPS.index(group), CATEGORIES.index(category)
        return PUSH_GROUPS.index(key), 0

    rows = []
    for key in sorted(theirs, key=order):
        group, _, category = key.partition(".")
        if group in ("items", "courses", "ready"):
            context = PUSH_CONTEXT[group]
            if len([k for k in theirs if k.startswith(group + ".")]) > 1:
                context += f"; plural form \"{category}\", used for {examples[category]}"
            english = en.get(key) or en[f"{group}.other"]
        else:
            context, english = PUSH_CONTEXT.get(key, ""), en.get(key, "")
        rows.append([f"push:{key}", context + ".", english, theirs[key], "", ""])
    return rows


def export(code: str) -> None:
    en = load(L10N / "app_en.arb")
    theirs = load(L10N / f"app_{code}.arb")
    content = load(CONTENT / "i18n" / f"{code}.json")
    OUT.mkdir(parents=True, exist_ok=True)
    path = OUT / f"{code}.csv"
    with path.open("w", encoding="utf-8-sig", newline="") as f:
        w = csv.writer(f)
        w.writerow(COLUMNS)
        for key, value in en.items():
            if key.startswith("@"):
                continue
            context = en.get("@" + key, {}).get("description", "")
            w.writerow([key, context, value, theirs.get(key, ""), "", ""])
        for qid, fields in english_content().items():
            for field, value in fields.items():
                context = (
                    "Exercise " + field + " (question " + qid + "). Quoted English "
                    "words from the test stay in English."
                )
                w.writerow([
                    f"content:{qid}.{field}", context, value,
                    content.get(qid, {}).get(field, ""), "", "",
                ])
        w.writerows(push_rows(code))
    print(f"wrote {path.relative_to(ROOT)}")


def import_(code: str, sheet: Path) -> None:
    arb_path = L10N / f"app_{code}.arb"
    content_path = CONTENT / "i18n" / f"{code}.json"
    arb, content, push = load(arb_path), load(content_path), load(PUSH)
    changed = 0
    with sheet.open(encoding="utf-8-sig", newline="") as f:
        for row in csv.DictReader(f):
            fix = (row.get("correction") or "").strip()
            if not fix:
                continue
            key = row["key"]
            if code in RTL:
                fix = rtl_marks(fix)
            if key.startswith("content:"):
                qid, field = key[len("content:"):].rsplit(".", 1)
                content.setdefault(qid, {})[field] = fix
            elif key.startswith("push:"):
                push.setdefault(code, {})[key[len("push:"):]] = fix
            else:
                arb[key] = fix
            changed += 1
    save(arb_path, arb)
    save(content_path, content)
    save(PUSH, push)
    print(
        f"{changed} corrections imported. Now run: flutter gen-l10n && "
        "flutter test test/l10n && (cd backend && .venv/bin/python -m pytest tests/test_i18n.py)"
    )


# Shared terms, side by side in docs/i18n/glossary.csv: (term, ARB key).
GLOSSARY = [
    ('AI Coach', 'navCoach'),
    ('Offline Analysis Pack', 'offlineCoach'),
    ('Pedagogical analysis engine', 'engineBadge'),
    ('Coach Mehdi (larger offline pack, never translated)', 'packStandard'),
    ('Coach Aaron (lighter offline pack, never translated)', 'packCompact'),
    ('Rule-based rubric', 'rulesBadge'),
    ('Pedagogical estimate', 'pedagogicalEstimate'),
    ('Estimated band', 'estimatedBand'),
    ('Level test', 'levelTestTitle'),
    ('My program (training up to the exam)', 'programTitle'),
    ('Blocker (recurring weakness)', 'priorityBlocker'),
    ('Guided practice', 'modeGuided'),
    ('Timed section', 'modeTimed'),
    ('Model answer', 'modelAnswer'),
    ('Model reformulation', 'modelReformulation'),
    ('Lessons', 'coursesTitle'),
    ('Sync', 'syncNow'),
    ('Reading', 'skillReading'),
    ('Listening', 'skillListening'),
    ('Writing', 'skillWriting'),
    ('Speaking', 'skillSpeaking'),
    ('Module', 'moduleLabel'),
    ('Level', 'levelN'),
]


def glossary() -> None:
    codes = ["en"] + sorted(
        p.stem[len("app_"):] for p in L10N.glob("app_*.arb") if p.stem != "app_en"
    )
    arbs = {c: load(L10N / f"app_{c}.arb") for c in codes}
    path = ROOT / "docs/i18n/glossary.csv"
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8-sig", newline="") as f:
        w = csv.writer(f)
        w.writerow(["term", "key"] + codes)
        for term, key in GLOSSARY:
            w.writerow([term, key] + [arbs[c].get(key, "") for c in codes])
    print(f"wrote {path.relative_to(ROOT)}")


if __name__ == "__main__":
    args = sys.argv[1:]
    if args[:1] == ["export"] and len(args) == 2:
        export(args[1])
    elif args[:1] == ["import"] and len(args) == 3:
        import_(args[1], Path(args[2]))
    elif args == ["glossary"]:
        glossary()
    else:
        sys.exit(__doc__)
