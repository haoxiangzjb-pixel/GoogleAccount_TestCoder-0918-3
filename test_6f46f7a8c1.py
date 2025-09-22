def reverse_string(s):
    """Reverse the input string."""
    return s[::-1]


def test_reverse_string():
    """Test the reverse_string function with various inputs."""
    # Test with a simple word
    assert reverse_string("hello") == "olleh"
    
    # Test with an empty string
    assert reverse_string("") == ""
    
    # Test with a single character
    assert reverse_string("a") == "a"
    
    # Test with a palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test with a sentence with spaces
    assert reverse_string("hello world") == "dlrow olleh"
    
    # Test with numbers as string
    assert reverse_string("12345") == "54321"
    
    # Test with special characters
    assert reverse_string("hello!") == "!olleh"


if __name__ == "__main__":
    import pytest
    pytest.main([__file__])