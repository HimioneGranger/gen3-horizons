"""Add Southern Island's grove to the reviewed Hoenn placement table only."""
import json
import re

PREFIXES = ("EM", "RU", "SA")
GROVE = ["dense-woods", -13.5, -12.0, 27, 24, "SouthernIsland_Interior", "SouthernIsland_Interior"]
COAST = ["coast", -16.5, -15, 33, 30, "SouthernIsland_Exterior", "SouthernIsland_Exterior"]
ADDITIONS = {k + "_SOUTHERN_ISLAND_INTERIOR": GROVE for k in PREFIXES}


def table(raw):
    lines = [s for s in raw.splitlines() if s.startswith(b'local maps={')]
    if len(lines) != 1 or not lines[0].endswith(b'}}'):
        raise ValueError("Expected one inline Hoenn placement table")
    pairs = re.findall(r'\["([A-Z0-9_]+)"\]=\{([^}]+)\}', lines[0].decode())
    rows = {k: json.loads('[' + v + ']') for k, v in pairs}
    if len(pairs) != len(rows):
        raise ValueError("Duplicate placement")
    return lines[0], rows


def apply(raw):
    """Run after the 3878 horizon corrections and before generating host hashes."""
    line, rows = table(raw)
    if any(rows.get(k + "_SOUTHERN_ISLAND_EXTERIOR") != COAST for k in PREFIXES):
        raise ValueError("Southern Island coastline changed")
    if any(rows.get(k + "_PETALBURG_WOODS", [None])[0] != GROVE[0] for k in PREFIXES):
        raise ValueError("Missing woodland reference")
    if any(k in rows and rows[k] != row for k, row in ADDITIONS.items()):
        raise ValueError("Review the conflicting Southern Island placement")
    extra = ''.join(',["' + k + '"]={' + json.dumps(row, separators=(',', ':'))[1:-1] + '}'
                    for k, row in ADDITIONS.items() if k not in rows)
    result = raw.replace(line, line[:-1] + extra.encode() + b'}', 1)
    if table(result)[1] != {**rows, **ADDITIONS}:
        raise ValueError("Unrelated placement changed")
    return result
