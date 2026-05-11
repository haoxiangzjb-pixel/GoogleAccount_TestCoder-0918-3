"""Tests for string reversal functionality."""

import pytest


def reverse_string(s: str) -> str:
    """Reverse a given string."""
    return s[::-1]


class TestStringReversal:
    """Test cases for string reversal."""

    def test_empty_string(self):
        """Test reversing an empty string."""
        assert reverse_string("") == ""

    def test_single_character(self):
        """Test reversing a single character string."""
        assert reverse_string("a") == "a"

    def test_palindrome(self):
        """Test reversing a palindrome returns the same string."""
        assert reverse_string("racecar") == "racecar"
        assert reverse_string("madam") == "madam"

    def test_normal_string(self):
        """Test reversing a normal string."""
        assert reverse_string("hello") == "olleh"
        assert reverse_string("python") == "nohtyp"

    def test_with_spaces(self):
        """Test reversing a string with spaces."""
        assert reverse_string("hello world") == "dlrow olleh"

    def test_with_special_characters(self):
        """Test reversing a string with special characters."""
        assert reverse_string("abc!@#") == "#@!cba"

    def test_with_numbers(self):
        """Test reversing a string with numbers."""
        assert reverse_string("12345") == "54321"
