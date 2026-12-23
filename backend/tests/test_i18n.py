import re
import string
from pathlib import Path

import pytest

from app.i18n import TEXTS, language, plural, render

APP_LANGUAGES = Path(__file__).parents[2] / "lib" / "l10n" / "languages.dart"


def _app_codes() -> set[str]:
    source = APP_LANGUAGES.read_text(encoding="utf-8")
    return set(re.findall(r"AppLanguage\(\s*'([A-Za-z_]+)'", source))


def test_every_app_language_has_push_texts():
    assert _app_codes() == set(TEXTS)


@pytest.mark.parametrize("lang", sorted(TEXTS))
def test_texts_are_complete_and_keep_their_placeholders(lang):
    texts = TEXTS[lang]
    english = TEXTS["en"]
    for key in ("content.title", "and", "analysis.title", "analysis.body"):
        assert key in texts, key
    for key in ("items", "courses", "ready"):
        assert f"{key}.other" in texts, key
    for key, text in texts.items():
        fields = {f for _, f, _, _ in string.Formatter().parse(text) if f}
        group = key.split(".")[0]
        if group in ("items", "courses"):
            # The count may be written out ("1 new exercise", "درس جديد واحد").
            assert fields <= {"n"}, key
        elif group == "ready":
            assert fields == {"what"}, key
        else:
            reference = english[key]
            assert fields == {
                f for _, f, _, _ in string.Formatter().parse(reference) if f
            }, key
        if lang != "en":
            assert text != english.get(key), f"{key} is still in English"


def test_plural_forms():
    _, body = render("content_release", {"items": 3, "courses": 0}, "fr")
    assert body == "3 nouveaux exercices vous attendent."
    _, body = render("content_release", {"items": 0, "courses": 1}, "fr-FR")
    assert body == "1 nouveau cours vous attend."
    _, body = render("content_release", {"items": 1, "courses": 0}, "en")
    assert body == "1 new exercise is ready."
    _, body = render("content_release", {"items": 2, "courses": 4}, "en")
    assert body == "2 new exercises and 4 new lessons are ready."


@pytest.mark.parametrize(
    ("n", "body"),
    [
        (1, "Готово: 1 новое упражнение."),
        (3, "Готово: 3 новых упражнения."),
        (5, "Готово: 5 новых упражнений."),
        (11, "Готово: 11 новых упражнений."),
        (21, "Готово: 21 новое упражнение."),
    ],
)
def test_russian_plurals(n, body):
    assert render("content_release", {"items": n}, "ru-RU")[1] == body


@pytest.mark.parametrize(
    ("n", "words"),
    [
        (1, "تمرين جديد واحد"),
        (2, "تمرينان جديدان"),
        (3, "3 تمارين جديدة"),
        (11, "11 تمرينًا جديدًا"),
        (100, "100 تمرين جديد"),
    ],
)
def test_arabic_plurals(n, words):
    assert render("content_release", {"items": n}, "ar")[1] == f"متاح الآن: {words}."


def test_plural_categories():
    assert [plural("ar", n) for n in (0, 1, 2, 3, 10, 11, 99, 100, 103)] == [
        "zero", "one", "two", "few", "few", "many", "many", "other", "few",
    ]
    assert [plural("uk", n) for n in (1, 2, 5, 12, 22, 101)] == [
        "one", "few", "many", "many", "few", "one",
    ]
    assert plural("pt", 1) == plural("hi", 1) == "one"
    assert plural("ja", 1) == plural("th", 1) == "other"


@pytest.mark.parametrize(
    ("tag", "lang"),
    [
        ("zh", "zh"),
        ("zh-CN", "zh"),
        ("zh-Hans-HK", "zh"),
        ("zh-Hant", "zh_Hant"),
        ("zh_Hant", "zh_Hant"),
        ("zh-TW", "zh_Hant"),
        ("zh-HK", "zh_Hant"),
        ("pt-BR", "pt"),
        ("in-ID", "id"),
        ("FR", "fr"),
        ("", "en"),
        (None, "en"),
        ("sw-KE", "en"),
    ],
)
def test_language_tags(tag, lang):
    assert language(tag) == lang


def test_traditional_chinese_and_korean():
    title, body = render("content_release", {"items": 2, "courses": 1}, "zh-TW")
    assert title == "有新內容"
    assert body == "2 個新練習和 1 堂新課程已準備好。"
    _, body = render("content_release", {"items": 2, "courses": 1}, "ko")
    assert body == "새 연습 문제 2개와 새 강의 1개가 준비됐어요."


def test_unknown_languages_fall_back_to_english():
    title, _ = render("content_release", {"items": 2}, "sw")
    assert title == "New content available"
