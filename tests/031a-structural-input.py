"""Offline contract checks only. No gameplay or load simulation."""
import hashlib
import json
import unittest
from copy import deepcopy
from pathlib import Path

DOCS = Path(__file__).resolve().parents[1] / "docs" / "pre-production"
OFFSETS = {"nw": (0, 0), "ne": (1, 0), "sw": (0, 1), "se": (1, 1)}


def project(tower):
    """Reference projection of legacy 003 columns for the frozen examples."""
    bays, posts, cells = {}, {}, set()
    for key, bay in tower["builtFloors"].items():
        grid = bay["grid"]
        level, x, z = (grid[k] for k in ("level", "x", "z"))
        if not all(type(n) is int for n in (level, x, z)) or not 1 <= level <= 25:
            raise ValueError("invalid grid")
        if (level, x, z) in cells:
            raise ValueError("duplicate bay")
        cells.add((level, x, z))
        sockets = {}
        bays[key] = dict(grid=grid.copy(), use=bay["use"], sockets=sockets)
        if bay["damage"].keys() - bay["support"].keys():
            raise ValueError("damage without support")
        for corner, kind in bay["support"].items():
            if kind != "column" or corner not in OFFSETS:
                raise ValueError("unknown legacy socket or support")
            dx, dz = OFFSETS[corner]
            uid = f"post/{level}/{x+dx}/{z+dz}"
            sockets[corner] = uid
            damage = bay["damage"].get(corner, "intact")
            health = {"intact": 1, "damaged": 0.7, "failed": 0}[damage]
            post = posts.setdefault(uid, dict(material="concrete", originalQuality=1,
                                              health=health, damage=damage, connectionIds=[]))
            if post["damage"] != damage:
                raise ValueError("conflicting shared condition")
            post["connectionIds"].append(f"{key}/{corner}")
    for post in posts.values():
        post["connectionIds"].sort()
    return dict(version=1, towerId=tower["towerId"], bays=bays, components=posts)


def digest(data):
    raw = json.dumps(data, sort_keys=True, separators=(",", ":"), ensure_ascii=False)
    return hashlib.sha256(raw.encode()).hexdigest()


class Contract(unittest.TestCase):
    def setUp(self):
        source = (DOCS / "003-tower-record.md").read_text(encoding="utf-8")
        self.tower = json.loads(source.split("```json")[1].split("```")[0])
        fixture = json.loads((DOCS / "031a-adjacent-bays.json").read_text(encoding="utf-8"))
        self.bays = self.tower["builtFloors"]
        self.bays["east"] = fixture["east"]
        self.expected = fixture["expected"]

    def test_original_003(self):
        del self.bays["east"]
        before = deepcopy(self.tower["blueprint"])
        single = project(self.tower)
        self.assertEqual(len(single["components"]), 4)
        self.assertEqual(single["bays"]["f1"], self.expected["bays"]["f1"])
        self.bays.clear()
        self.assertFalse(project(self.tower)["components"])
        self.assertEqual(self.tower["blueprint"], before)

    def test_full_edge(self):
        self.bays["east"]["support"]["nw"] = "column"
        posts = project(self.tower)["components"]
        self.assertEqual(len(posts), 6)
        self.assertEqual(posts["post/1/3/3"]["connectionIds"], ["east/nw", "f1/ne"])

    def test_shared(self):
        before = deepcopy(self.tower)
        actual = project(self.tower)
        self.assertEqual(actual, self.expected)
        self.assertEqual(self.tower, before)
        left, right = (actual["bays"][k]["sockets"] for k in ("f1", "east"))
        self.assertEqual(set(left.values()) & set(right.values()), {left["se"]})
        self.assertNotIn("nw", right)
        self.assertEqual(len(actual["components"]), 6)

    def test_cosmetics_and_order(self):
        self.bays["east"]["finish"] = "industrial"
        self.tower["blueprint"]["floors"].clear()
        self.tower["builtFloors"] = dict(reversed(self.bays.items()))
        self.assertEqual(digest(project(self.tower)), digest(self.expected))
        self.bays["east"]["use"] = "retail"
        self.assertNotEqual(digest(project(self.tower)), digest(self.expected))

    def test_shared_damage(self):
        self.bays["east"]["damage"]["sw"] = "failed"
        with self.assertRaisesRegex(ValueError, "conflicting"):
            project(self.tower)
        self.bays["f1"]["damage"]["se"] = "failed"
        post = project(self.tower)["components"]["post/1/3/4"]
        self.assertEqual((post["health"], len(post["connectionIds"])), (0, 2))

    def test_loss_and_level_isolation(self):
        del self.bays["f1"]
        posts = project(self.tower)["components"]
        self.assertEqual(posts["post/1/3/4"]["connectionIds"], ["east/sw"])
        self.assertNotIn("post/1/2/4", posts)
        self.bays["upper"] = deepcopy(self.bays["east"])
        self.bays["upper"]["grid"]["level"] = 2
        self.assertIn("post/2/3/4", project(self.tower)["components"])

    def test_missing_support(self):
        self.bays["east"]["damage"]["nw"] = "damaged"
        with self.assertRaisesRegex(ValueError, "without support"):
            project(self.tower)


if __name__ == "__main__":
    unittest.main()
