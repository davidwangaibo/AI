import unittest

from src.app import add, greet


class TestApp(unittest.TestCase):
    def test_add(self) -> None:
        self.assertEqual(add(2, 3), 5)
        self.assertEqual(add(-1, 1), 0)

    def test_greet(self) -> None:
        self.assertEqual(greet("Victory"), "Hello, Victory!")
        self.assertEqual(greet("  AI  "), "Hello, AI!")
        with self.assertRaises(ValueError):
            greet("   ")


if __name__ == "__main__":
    unittest.main()
