from types import SimpleNamespace
import unittest

from tools.integrate import fully_defined


class FullyDefinedTest(unittest.TestCase):
    def test_only_matching_strong_definitions_count(self):
        weak, strong = SimpleNamespace(st_bind=2), SimpleNamespace(st_bind=1)
        built = [
            ("a.cpp", {"copy": (True, "", weak), "other": (True, "", weak)}, None),
            ("b.cpp", {"copy": (True, "", strong), "wrong": (False, "differs", strong)}, None),
            ("c.cpp", {}, "does not build"),
        ]
        self.assertEqual(fully_defined(built), {"copy"})


if __name__ == "__main__":
    unittest.main()
