import pytest


def reverse_string(s):
    """Helper function to reverse a string."""
    return s[::-1]


class TestStringReversal:
    """Test cases for string reversal functionality."""

    def test_reverse_simple(self):
        """Test reversing a simple string."""
        assert reverse_string("hello") == "olleh"

    def test_reverse_empty(self):
        """Test reversing an empty string."""
        assert reverse_string("") == ""

    def test_reverse_single_char(self):
        """Test reversing a single character string."""
        assert reverse_string("a") == "a"

    def test_reverse_palindrome(self):
        """Test reversing a palindrome returns the same string."""
        assert reverse_string("racecar") == "racecar"

    def test_reverse_with_spaces(self):
        """Test reversing a string with spaces."""
        assert reverse_string("hello world") == "dlrow olleh"

    def test_reverse_with_special_chars(self):
        """Test reversing a string with special characters."""
        assert reverse_string("abc!@#") == "#@!cba"

    def test_reverse_case_sensitive(self):
        """Test that reversal is case sensitive."""
        assert reverse_string("AbC") == "CbA"
