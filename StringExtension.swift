//
//  StringExtension.swift
//  StringExtension
//
//  Created by User on 2025-10-14.
//

import Foundation

extension String {
    /// Reverses the string and returns a new String instance.
    /// Example: "hello".reversedString() -> "olleh"
    func reversedString() -> String {
        return String(self.reversed())
    }
}
