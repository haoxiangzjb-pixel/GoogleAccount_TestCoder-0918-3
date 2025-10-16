// Rust Ownership Demonstration
// This code shows the core concepts of Rust's ownership system

fn main() {
    println!("=== Rust Ownership Concepts ===");
    
    // 1. Each value has a single owner
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // 2. When a variable goes out of scope, its value is dropped
    {
        let s2 = String::from("world");
        println!("s2 = {}", s2);
        // s2 is dropped here when it goes out of scope
    }
    
    // 3. Moving values (not copying)
    let s3 = String::from("ownership");
    let s4 = s3;  // s3's value is moved to s4, s3 is no longer valid
    // println!("{}", s3);  // This would cause a compile error!
    println!("s4 = {}", s4);
    
    // 4. Cloning to create a new copy
    let s5 = String::from("clone");
    let s6 = s5.clone();  // Creates a new copy of the data
    println!("s5 = {}, s6 = {}", s5, s6);  // Both are valid
    
    // 5. Functions and ownership
    let s7 = String::from("passed to function");
    take_ownership(s7);  // s7 is moved to the function
    // println!("{}", s7);  // This would cause a compile error!
    
    let x = 5;
    make_copy(x);  // Copy types like integers can be copied automatically
    println!("x = {} (still valid after function call)", x);  // x is still valid
    
    // 6. Returning values and scope
    let s8 = gives_ownership();  // Function gives ownership to s8
    let s9 = String::from("to be moved");
    let s10 = takes_and_gives_back(s9);  // Transfers ownership to s10
    println!("s8 = {}, s10 = {}", s8, s10);
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Took ownership of: {}", some_string);
    // some_string is dropped here when the function ends
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Made a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but nothing special happens since i32 implements Copy
}

// Function that gives ownership back to the caller
fn gives_ownership() -> String {
    let some_string = String::from("yours now");
    some_string  // Return the string, giving ownership to the calling function
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // Return the same string, giving ownership back
}