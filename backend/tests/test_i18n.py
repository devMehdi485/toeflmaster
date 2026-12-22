from app.i18n import render


def test_plural_forms():
    _, body = render("content_release", {"items": 3, "courses": 0}, "fr")
    assert body == "3 nouveaux exercices vous attendent."
    _, body = render("content_release", {"items": 0, "courses": 1}, "fr-FR")
    assert body == "1 nouveau cours vous attend."
    _, body = render("content_release", {"items": 1, "courses": 0}, "en")
    assert body == "1 new exercise is ready."
    _, body = render("content_release", {"items": 2, "courses": 4}, "en")
    assert body == "2 new exercises and 4 new lessons are ready."


def test_unknown_languages_fall_back_to_english():
    title, _ = render("content_release", {"items": 2}, "sw")
    assert title == "New content available"
