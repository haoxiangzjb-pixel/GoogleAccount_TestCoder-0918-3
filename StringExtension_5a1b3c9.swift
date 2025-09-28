// Swift Extension for String to add a reverse method
// Note: This file is created for syntax demonstration.
// Actual compilation requires Swift toolchain.

extension String {
    /// Returns a new string with the characters in reversed order.
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage (requires Swift environment to run):
// let originalString = "hello"
// let reversedString = originalString.reversed()
// print(reversedString) // Prints: "olleh"
