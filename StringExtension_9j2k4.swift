//
//  StringExtension_9j2k4.swift
//  This file contains a Swift extension for the String type that adds a method to reverse the string.
//

extension String {
    /// Returns a new string with the characters in reverse order.
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage:
// let originalString = "Hello, world!"
// let reversedString = originalString.reversed()
// print(reversedString) // Output: !dlrow ,olleH