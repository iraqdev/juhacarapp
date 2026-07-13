# -*- coding: utf-8 -*-
"""Replace legacy '$imageload${...}' / '${imageload}thumbnail${...}' with firebaseUploadPublicUrl(...)."""
from __future__ import annotations

import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
LIB = ROOT / "lib"


def find_matching_brace(s: str, open_idx: int) -> tuple[int, str] | tuple[None, None]:
    if open_idx >= len(s) or s[open_idx] != "{":
        return None, None
    depth = 1
    j = open_idx + 1
    while j < len(s):
        c = s[j]
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                return j, s[open_idx + 1 : j]
        j += 1
    return None, None


def replace_thumb_plus_second(content: str) -> str:
    """'$imageload${'thumbnail'}${rest}' -> '${firebaseUploadPublicUrl("thumbnail" + rest)}'"""
    needle = "'$imageload${'thumbnail'}${"
    out: list[str] = []
    pos = 0
    while True:
        i = content.find(needle, pos)
        if i == -1:
            out.append(content[pos:])
            break
        out.append(content[pos:i])
        open_brace = i + len(needle) - 1
        close_j, inner = find_matching_brace(content, open_brace)
        if close_j is None:
            out.append(content[i : i + len(needle)])
            pos = i + len(needle)
            continue
        out.append("'${firebaseUploadPublicUrl(\"thumbnail\" + " + inner + ")}'")
        pos = close_j + 1
    return "".join(out)


def replace_imageload_thumb_var(content: str) -> str:
    """'$imageload${'thumbnail'}$varName' -> '${firebaseUploadPublicUrl("thumbnail" + varName)}'"""

    def repl(m: re.Match[str]) -> str:
        var = m.group(1)[1:]
        return "'${firebaseUploadPublicUrl(\"thumbnail\" + " + var + ")}'"

    pattern = re.compile(r"'\$imageload\$\{'thumbnail'\}(\$[a-zA-Z_][a-zA-Z0-9_]*)'")
    return pattern.sub(repl, content)


def replace_imageload_simple(content: str) -> str:
    """'$imageload${expr}' / \"$imageload${expr}\" """
    s = content
    for needle, open_q, close_q in (
        ("'$imageload${", "'", "'"),
        ('"$imageload${', '"', '"'),
    ):
        parts: list[str] = []
        pos = 0
        while True:
            i = s.find(needle, pos)
            if i == -1:
                parts.append(s[pos:])
                break
            parts.append(s[pos:i])
            open_brace = i + len(needle) - 1
            close_j, inner = find_matching_brace(s, open_brace)
            if close_j is None:
                parts.append(s[i : i + len(needle)])
                pos = i + len(needle)
                continue
            parts.append(
                open_q + "${firebaseUploadPublicUrl(" + inner + ")}" + close_q
            )
            pos = close_j + 1
        s = "".join(parts)
    return s


def replace_imageload_thumbnail_brace(content: str) -> str:
    """'${imageload}thumbnail${expr}' / \"${imageload}thumbnail${expr}\" """
    s = content
    specs = (
        ("'${imageload}thumbnail${", "'", "'", '"thumbnail" + '),
        ('"${imageload}thumbnail${', '"', '"', "'thumbnail' + "),
    )
    for needle, open_q, close_q, thumb in specs:
        parts: list[str] = []
        pos = 0
        while True:
            i = s.find(needle, pos)
            if i == -1:
                parts.append(s[pos:])
                break
            parts.append(s[pos:i])
            open_brace = i + len(needle) - 1
            close_j, inner = find_matching_brace(s, open_brace)
            if close_j is None:
                parts.append(s[i : i + len(needle)])
                pos = i + len(needle)
                continue
            parts.append(
                open_q
                + "${firebaseUploadPublicUrl("
                + thumb
                + inner
                + ")}"
                + close_q
            )
            pos = close_j + 1
        s = "".join(parts)
    return s


def migrate_file(path: pathlib.Path) -> bool:
    try:
        raw = path.read_text(encoding="utf-8")
    except UnicodeDecodeError:
        raw = path.read_text(encoding="latin-1")
    if "imageload" not in raw and "${imageload}" not in raw:
        return False
    new = raw
    new = replace_imageload_thumbnail_brace(new)
    new = replace_thumb_plus_second(new)
    new = replace_imageload_thumb_var(new)
    new = replace_imageload_simple(new)
    if new != raw:
        path.write_text(new, encoding="utf-8")
        return True
    return False


def main() -> int:
    changed = 0
    for p in sorted(LIB.rglob("*.dart")):
        if migrate_file(p):
            print("updated", p.relative_to(ROOT))
            changed += 1
    print("files changed:", changed)
    return 0


if __name__ == "__main__":
    sys.exit(main())
