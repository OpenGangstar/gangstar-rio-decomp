import struct
import unittest

from tools.literals import literal_words


def words(*values):
    return struct.pack(f"<{len(values)}I", *values)


class LiteralTests(unittest.TestCase):
    def test_retail_prologue_shape(self):
        # ldr r3, [pc, #4]; ldr r2, [pc, #4]; bx lr; two pool words
        data = words(0xE59F3004, 0xE59F2004, 0xE12FFF1E, 0x00B13F54, 0x00003044)
        self.assertEqual(literal_words(data, 0x371548), {0x371554: 0x00B13F54, 0x371558: 0x00003044})

    def test_pool_word_that_looks_like_a_load_is_not_followed(self):
        data = words(0xE59F0000, 0xE12FFF1E, 0xE59F3000, 0, 0)
        self.assertEqual(literal_words(data, 0x100), {0x108: 0xE59F3000})

    def test_vldr_double_covers_two_words_and_out_of_range_is_ignored(self):
        data = words(0xED9F0B00, 0xE12FFF1E, 1, 2)
        self.assertEqual(literal_words(data, 0), {8: 1, 12: 2})
        self.assertEqual(literal_words(words(0xE59F3FFC), 0), {})


if __name__ == "__main__":
    unittest.main()
