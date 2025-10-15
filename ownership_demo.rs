// Rust Ownership Demonstration
// This code demonstrates the three core rules of Rust ownership:

// 1. Each value in Rust has a variable that's called its owner.
// 2. There can only be one owner at a time.
// 3. When the owner goes out of scope, the value will be dropped.

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic ownership transfer ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function ownership transfer ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    make_copy(x);  // x is copied (not moved) because it's an integer (Copy trait)
    println!("x is still accessible after function call: {}", x);

    // Example 3: Returning ownership
    println!("\n=== Example 3: Returning ownership ===");
    let s4 = String::from("hello");
    let s5 = take_and_return_ownership(s4);  // Ownership is moved to function and then back
    println!("s5: {}", s5);

    // Example 4: Borrowing
    println!("\n=== Example 4: Borrowing (references) ===");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6);  // Borrow s6 without taking ownership
    println!("The length of '{}' is {}.", s6, len);

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable borrowing ===");
    let mut s7 = String::from("Hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7);  // Mutable borrow
    println!("After modification: {}", s7);

    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Preventing multiple mutable references ===");
    let mut s8 = String::from("Multiple");
    let r1 = &mut s8; // First mutable reference
    // let r2 = &mut s8; // This would cause a compile error!
    println!("r1: {}", r1);
    // After r1 goes out of scope, we can create another mutable reference
    let r2 = &mut s8;
    println!("r2: {}", r2);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not ownership transfer)
fn make_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but it's an integer with Copy trait, so nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return_ownership(mut some_string: String) -> String {
    some_string.push_str(", world!");
    some_string  // Return ownership to the caller
}

// Function that borrows a reference (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
}          // No drop happens here since we don't own the value

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(" World!");  // Modify the original string through mutable reference
}