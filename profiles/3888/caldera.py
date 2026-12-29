"""Apply to the combined Hoenn module before computing the host update pins."""

import re


ROOTS = ("EM_SOOTOPOLIS_CITY", "RU_SOOTOPOLIS_CITY", "SA_SOOTOPOLIS_CITY")
MODULE = "lib/clean/HoennHorizon.lua"
DRAW = b"function H:draw(view,vp,eye,m)"
MARK = b" if not row then return 0 end"
SKIP = (
    b" -- Sootopolis has its own enclosing rock wall. Keep the separate H:water pass.",
    b" if row[7]=='SootopolisCity' then return 0 end",
)


def apply(source):
    """Omit the hidden scenery before any texture load or draw. Retain lake coverage."""
    line, = (line for line in source.splitlines() if line.startswith(b"local maps={"))
    ids = re.findall(rb'\["([A-Z0-9_]+)"\]=\{[^}]*,"SootopolisCity"\}', line)
    if sorted(ids) != sorted(key.encode() for key in ROOTS):
        raise ValueError("Unexpected Sootopolis placement scope")
    if source.count(DRAW) != 1:
        raise ValueError("Expected exactly one Hoenn scenery draw entry point")
    head, body = source.split(DRAW)
    before, match, after = body.partition(MARK)
    if not match or b"local row=maps[s.rootId]" not in before or b"\n" in before.strip():
        raise ValueError("Hoenn scenery draw guard changed")
    newline = b"\r\n" if body.startswith(b"\r\n") else b"\n"
    extra = newline + newline.join(SKIP)
    if after.startswith(extra):
        return source
    return head + DRAW + before + match + extra + after


def stage(edits, roots):
    """Update each selected Hoenn root, including both copies in Quest builds."""
    revised = dict(edits)
    for root in roots:
        key = root + MODULE
        revised[key] = apply(edits[key])
    return revised
