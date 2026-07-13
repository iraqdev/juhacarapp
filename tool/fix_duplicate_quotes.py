# -*- coding: utf-8 -*-
"""Remove duplicated closing quote after firebaseUploadPublicUrl(...) replacements."""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1] / "lib"


def fix_text(t: str) -> str:
    o = t
    o = o.replace(")}''", ")}'")
    o = o.replace(')}""', ')}"')
    return o


def main() -> int:
    n = 0
    for p in ROOT.rglob("*.dart"):
        try:
            raw = p.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            raw = p.read_text(encoding="latin-1")
        new = fix_text(raw)
        if new != raw:
            p.write_text(new, encoding="utf-8")
            print("fixed", p.relative_to(ROOT))
            n += 1
    print("files:", n)
    return 0


if __name__ == "__main__":
    sys.exit(main())
