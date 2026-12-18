"""035b sensitivity checks only. No production modifiers or solver."""
from decimal import Decimal as D
from pathlib import Path

root = Path(__file__).resolve().parents[1]
ledger = (root / "docs/pre-production/007-first-ten-minutes.md").read_text(encoding="utf8")
rows = [line.strip("|").split("|") for line in ledger.splitlines() if line.startswith("| 0") or line.startswith("| 10:")]


def replay(rent_factor, bonus):
    cash = 800
    manual = 0
    for stamp, count, _, rent, cost, expected, _ in rows:
        cash += D(rent) * rent_factor
        if manual < min(5, int(count)):
            cash += bonus
            manual += 1
        if cash < int(cost):
            return stamp.strip(), cash
        cash -= int(cost)
        if rent_factor == 1 and not bonus:
            assert cash == int(expected)
    assert manual == 5 and int(count) == 11
    return "finished", cash


assert replay(1, 0) == ("finished", 320)
assert replay(1, 6) == ("finished", 350)
assert replay(D(".8"), 0) == ("07:20", 100)
assert replay(D(".8"), 6) == ("08:00", 106)

# One intact, unreinforced group. Equal reactions, no footing upgrade.
for quality, expected in [("0.95", "121.60"), ("1.00", "128"), ("1.03", "131.84")]:
    capacity = 4 * 32 * D(quality)
    assert capacity == D(expected)
    assert (125 > capacity) == (quality == "0.95")
    assert (130 > capacity) == (quality != "1.03")
    print(quality, capacity, "WU", int(capacity // 10), "whole office loads")
print("PASS baseline and reduced rent with zero or five precision rewards")
