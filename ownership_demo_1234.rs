// Rust Ownership Demonstration
// This code shows the core concepts of ownership in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Functions and ownership
    println!("\n=== Functions and Ownership ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer
    println!("x is still valid after function call: {}", x);

    // 3. Return values and scope
    println!("\n=== Return Values and Scope ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets ownership
    println!("s4: {}, s6: {}", s4, s6);

    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid

    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After change: {}", s8);

    // 6. Multiple references (immutable and mutable)
    println!("\n=== Multiple References ===");
    let mut s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (requires mut)
    let r3 = &mut s9;
    println!("r3: {}", r3);
    // println!("r1: {}", r1); // This would cause a compile error!
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not move) because x is an integer (Copy type)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope here but it's a Copy type, so nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Move some_string to the caller
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string is returned and moves to the calling function
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // No need to explicitly free memory since we didn't take ownership
}

// Function that modifies a string using a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}