// Rust Ownership Demonstration
// This code demonstrates the key concepts of ownership in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    {
        let s = String::from("hello"); // s comes into scope
        println!("Value of s: {}", s); // s is valid here
        // s goes out of scope here and is dropped
    } // s is no longer valid here

    // 2. Move semantics
    println!("\n=== Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's value is moved to s2, s1 is no longer valid
        // println!("{}", s1); // This would cause a compile error!
        println!("Value of s2: {}", s2);
    }

    // 3. Clone vs Move
    println!("\n=== Clone vs Move ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // Deep copy - both s1 and s2 are valid
        println!("s1: {}, s2: {}", s1, s2);
    }

    // 4. Ownership and functions
    println!("\n=== Ownership and Functions ===");
    {
        let s = String::from("hello");
        take_ownership(s); // s's value is moved into the function
        // println!("{}", s); // This would cause a compile error!

        let x = 5;
        make_copy(x); // Copy types like integers can be copied without moving
        println!("x is still valid after function call: {}", x);
    }

    // 5. Returning values and scope
    println!("\n=== Returning Values ===");
    {
        let s1 = String::from("hello");
        let s2 = takes_and_gives_back(s1); // Ownership is moved to and returned from function
        println!("Returned string: {}", s2);
    }

    // 6. References and borrowing
    println!("\n=== References and Borrowing ===");
    {
        let s1 = String::from("hello");
        let len = calculate_length(&s1); // Pass a reference, not ownership
        println!("The length of '{}' is {}.", s1, len); // s1 is still valid here
    }

    // 7. Mutable references
    println!("\n=== Mutable References ===");
    {
        let mut s = String::from("hello");
        println!("Before modification: {}", s);
        change(&mut s); // Pass a mutable reference
        println!("After modification: {}", s);
    }

    // 8. Multiple references rules
    println!("\n=== Reference Rules ===");
    {
        let mut s = String::from("hello");
        
        // Multiple immutable references are allowed
        let r1 = &s;
        let r2 = &s;
        println!("r1: {}, r2: {}", r1, r2);
        
        // Mutable reference - only one allowed at a time
        let r3 = &mut s;
        println!("r3: {}", r3);
    }
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("This function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (works with Copy types like integers)
fn make_copy(some_integer: i32) {
    println!("This function received a copy of: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the calling function
}

// Function that takes a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}