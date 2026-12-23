"""Notification texts, in the languages of the app.

Push notifications are shown by the phone's system while the app may be
closed, so the server writes them in the language the device registered
with. The languages are the app's (lib/l10n/languages.dart), with the same
words as its interface; any other language falls back to English.

The texts are in push_texts.json. Counted texts have one entry per CLDR
plural category the language uses ("items.one", "items.few", ...); a missing
category falls back to "other". Korean: every count ends in 개, a vowel,
hence the particles 와 and 가.
"""

import json
from pathlib import Path
from typing import Any

# One object per language, keyed by text; edited through the translators'
# review sheets (tool/l10n/review_sheet.py), like the app's own strings.
TEXTS: dict[str, dict[str, str]] = json.loads(
    (Path(__file__).parent / "push_texts.json").read_text(encoding="utf-8")
)


def language(locale: str | None) -> str:
    """The app language for a BCP 47 tag: `pt-BR` is `pt`, `zh-TW` and
    `zh-Hant` are `zh_Hant`; unknown languages are `en`."""
    parts = [p.lower() for p in (locale or "").replace("_", "-").split("-") if p]
    if not parts:
        return "en"
    lang = {"in": "id"}.get(parts[0], parts[0])  # Android's old code
    if lang == "zh":
        rest = parts[1:]
        if "hans" not in rest and ({"hant", "tw", "hk", "mo"} & set(rest)):
            return "zh_Hant"
    return lang if lang in TEXTS else "en"


def plural(lang: str, n: int) -> str:
    """CLDR plural category of the whole number [n] in [lang]."""
    if lang in ("zh", "zh_Hant", "ja", "ko", "vi", "id", "th"):
        return "other"
    if lang in ("fr", "pt", "hi", "bn", "fa"):
        return "one" if n in (0, 1) else "other"
    if lang in ("ru", "uk"):
        if n % 10 == 1 and n % 100 != 11:
            return "one"
        if 2 <= n % 10 <= 4 and not 12 <= n % 100 <= 14:
            return "few"
        return "many"
    if lang == "ar":
        if n in (0, 1, 2):
            return ("zero", "one", "two")[n]
        if 3 <= n % 100 <= 10:
            return "few"
        if 11 <= n % 100 <= 99:
            return "many"
        return "other"
    return "one" if n == 1 else "other"


def _t(lang: str, key: str) -> str:
    return TEXTS[lang].get(key) or TEXTS["en"][key]


def _counted(lang: str, key: str, n: int) -> str:
    texts = TEXTS[lang]
    if f"{key}.other" not in texts:
        lang, texts = "en", TEXTS["en"]
    text = texts.get(f"{key}.{plural(lang, n)}") or texts[f"{key}.other"]
    return text.format(n=n)


def _content_body(data: dict[str, Any], lang: str) -> str:
    parts: list[tuple[str, int]] = []
    for key in ("items", "courses"):
        n = int(data.get(key, 0))
        if n:
            parts.append((_counted(lang, key, n), n))
    if not parts:
        return ""
    if len(parts) == 2:
        what = _t(lang, "and").format(a=parts[0][0], b=parts[1][0])
        form = "other"
    else:
        what, n = parts[0]
        form = plural(lang, n)
    ready = TEXTS[lang].get(f"ready.{form}") or _t(lang, "ready.other")
    return ready.format(what=what)


def render(kind: str, data: dict[str, Any], locale: str) -> tuple[str, str]:
    """Title and body of a notification of [kind] in [locale]."""
    lang = language(locale)
    if kind == "content_release":
        return _t(lang, "content.title"), _content_body(data, lang)
    if kind == "analysis_ready":
        return _t(lang, "analysis.title"), _t(lang, "analysis.body")
    return data.get("title") or _t(lang, "system.title"), data.get("body", "")
