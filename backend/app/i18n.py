"""Notification texts, in the languages of the app.

Push notifications are shown by the phone's system while the app may be
closed, so the server writes them in the language the device registered
with. Languages without a translation fall back to English.
"""

from typing import Any

TEXTS: dict[str, dict[str, str]] = {
    "en": {
        "content.title": "New content available",
        "items.one": "1 new exercise",
        "items.other": "{n} new exercises",
        "courses.one": "1 new lesson",
        "courses.other": "{n} new lessons",
        "and": "{a} and {b}",
        "ready.one": "{what} is ready.",
        "ready.other": "{what} are ready.",
        "analysis.title": "Your analysis is ready",
        "analysis.body": "Open it to see your feedback and your 7-day plan.",
        "system.title": "TOEFL MASTER",
    },
    "fr": {
        "content.title": "Nouveau contenu disponible",
        "items.one": "1 nouvel exercice",
        "items.other": "{n} nouveaux exercices",
        "courses.one": "1 nouveau cours",
        "courses.other": "{n} nouveaux cours",
        "and": "{a} et {b}",
        "ready.one": "{what} vous attend.",
        "ready.other": "{what} vous attendent.",
        "analysis.title": "Votre analyse est prête",
        "analysis.body": "Ouvrez-la pour voir votre retour et votre plan sur 7 jours.",
        "system.title": "TOEFL MASTER",
    },
}


def _t(locale: str, key: str) -> str:
    lang = (locale or "en").split("-")[0].split("_")[0].lower()
    return TEXTS.get(lang, TEXTS["en"]).get(key) or TEXTS["en"][key]


def _content_body(data: dict[str, Any], locale: str) -> str:
    parts: list[tuple[str, int]] = []
    for key in ("items", "courses"):
        n = int(data.get(key, 0))
        if n:
            form = "one" if n == 1 else "other"
            parts.append((_t(locale, f"{key}.{form}").format(n=n), n))
    if not parts:
        return ""
    if len(parts) == 2:
        what = _t(locale, "and").format(a=parts[0][0], b=parts[1][0])
        form = "other"
    else:
        what, n = parts[0]
        form = "one" if n == 1 else "other"
    return _t(locale, f"ready.{form}").format(what=what)


def render(kind: str, data: dict[str, Any], locale: str) -> tuple[str, str]:
    """Title and body of a notification of [kind] in [locale]."""
    if kind == "content_release":
        return _t(locale, "content.title"), _content_body(data, locale)
    if kind == "analysis_ready":
        return _t(locale, "analysis.title"), _t(locale, "analysis.body")
    return data.get("title") or _t(locale, "system.title"), data.get("body", "")
