#!/usr/bin/env python3
"""Extracts single fonts from the Noto CJK collection for the screenshot
tests (Flutter's test runner cannot load .ttc collections).

    pip install fonttools
    python3 tool/screenshots/extract_cjk.py   # writes build/screenshot_fonts/
"""
from pathlib import Path
from fontTools.ttLib import TTCollection

SRC = Path("/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc")
OUT = Path("build/screenshot_fonts")
WANTED = {"Noto Sans CJK SC": "sc", "Noto Sans CJK TC": "tc",
          "Noto Sans CJK JP": "jp", "Noto Sans CJK KR": "kr"}

OUT.mkdir(parents=True, exist_ok=True)
for font in TTCollection(str(SRC)).fonts:
    family = font["name"].getDebugName(1)
    if family in WANTED:
        path = OUT / f"NotoSansCJK-{WANTED[family]}.otf"
        font.save(str(path))
        print("wrote", path)
