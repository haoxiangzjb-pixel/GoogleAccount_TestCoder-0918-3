// Rust Ownership Demonstration
// This code shows the fundamental concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is the owner of the string
        println!("Value: {}", s);
        // s goes out of scope here and is dropped (memory is freed)
    }
    // s is no longer valid here

    // Example 2: Move semantics
    println!("\n=== Example 2: Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's value is moved to s2, s1 is no longer valid
        // println!("{}", s1); // This would cause a compile error!
        println!("s2: {}", s2);
    }

    // Example 3: Clone to duplicate data
    println!("\n=== Example 3: Clone to Duplicate Data ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // Deep copy, both s1 and s2 are valid
        println!("s1: {}, s2: {}", s1, s2);
    }

    // Example 4: Functions and ownership
    println!("\n=== Example 4: Functions and Ownership ===");
    {
        let s = String::from("hello");
        takes_ownership(s); // s's value is moved into the function
        // println!("{}", s); // This would cause a compile error!

        let x = 5;
        makes_copy(x); // x is copied (i32 implements Copy trait)
        println!("x is still valid after function call: {}", x);
    }

    // Example 5: Returning values and scope
    println!("\n=== Example 5: Returning Values and Scope ===");
    {
        let s1 = String::from("hello");
        let (s2, len) = calculate_length(s1); // s1 is moved to the function and returned as s2
        println!("The length of '{}' is {}.", s2, len);
    }
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("String taken by ownership: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a Copy type (i32 implements Copy)
fn makes_copy(some_integer: i32) {
    println!("Integer copied: {}", some_integer);
    // some_integer goes out of scope here, but nothing special happens
}

// Function that takes ownership and returns it
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of the string
    (s, length) // Return both the string and its length
}