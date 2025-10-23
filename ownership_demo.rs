// Rust Ownership Demo
// This program demonstrates Rust's ownership system

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile-time error:
    // println!("s1: {}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2); // This works fine
    
    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    
    // s3 is no longer valid here
    // println!("{}", s3); // This would cause a compile-time error
    
    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer
    
    // x is still valid here because integers implement Copy trait
    println!("x is still valid after function call: {}", x);
    
    // Example 3: Returning values and ownership
    println!("\n=== Example 3: Returning Values and Ownership ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4: {}", s4);
    
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 receives ownership
    println!("s6: {}", s6);
    
    // Example 4: Borrowing
    println!("\n=== Example 4: Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After change: {}", s8);
    
    // Example 6: Multiple immutable references vs mutable reference
    println!("\n=== Example 6: Reference Rules ===");
    let mut s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // But we can't have a mutable reference while immutable references exist
    // let r3 = &mut s9; // This would cause a compile-time error
    
    // After immutable references are done, we can create a mutable reference
    let r3 = &mut s9;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but nothing special happens because integers are copied
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Move some_string to the caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the caller
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // No need to return s since we don't own it
}

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}