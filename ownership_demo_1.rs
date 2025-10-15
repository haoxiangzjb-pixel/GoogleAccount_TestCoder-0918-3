// Rust Ownership Demo
// This code demonstrates the core ownership concepts in Rust

fn main() {
    // 1. Ownership: Each value has a single owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. Move semantics: When we assign s1 to s2, ownership moves
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 3. Cloning: To create a new independent copy
    let s3 = s2.clone();
    println!("s2: {}, s3: {}", s2, s3);

    // 4. Functions and ownership
    let s4 = String::from("world");
    takes_ownership(s4); // s4 is moved into the function
    // println!("{}", s4); // This would cause a compile error!

    let x = 5; // i32 is Copy type, so it behaves differently
    makes_copy(x); // x is copied, not moved
    println!("x is still available: {}", x); // This works fine

    // 5. Returning values and ownership
    let s5 = gives_ownership(); // Function returns ownership
    let s6 = String::from("rust");
    let s7 = takes_and_gives_back(s6); // Transfers ownership to function and back
    println!("s5: {}, s7: {}", s5, s7);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here, but since it's the owner, it gets dropped
}

// Function that works with a Copy type (i32)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 is Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Return value is moved to the calling function
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    println!("Processing: {}", a_string);
    a_string // Return the string, transferring ownership back
}