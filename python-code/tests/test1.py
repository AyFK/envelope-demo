import unittest
import threading
import sys
import os
from unittest.mock import patch

# adjust path to import main from src/
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), "../src")))
#from main import Flaot




class Tests(unittest.TestCase):

    def test_1(self):
        self.assertEqual(1, 1)


if __name__ == "__main__":
    unittest.main()
