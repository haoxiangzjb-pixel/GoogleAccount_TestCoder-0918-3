// Rust Ownership Demonstration
// This code demonstrates the core concept of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Moving ownership from s1 to s2
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("s1 was moved to s2, so s1 is no longer accessible\n");

    // 2. Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3 = {}", s3);  // This would cause a compile error!
    println!("After function call, s3 is no longer accessible\n");

    // 3. Returning ownership
    println!("3. Returning ownership:");
    let s4 = String::from("Rust");
    println!("Before function call, s4 = {}", s4);
    
    let s5 = give_ownership(s4);  // s4 is moved to the function, and returned value is assigned to s5
    println!("After function call, s5 = {}", s5);
    // s4 is no longer valid here
    println!("s4 was moved to function and returned as s5\n");

    // 4. References and borrowing
    println!("4. References and borrowing:");
    let s6 = String::from("ownership");
    let len = calculate_length(&s6);  // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid here
    println!("s6 is still accessible because we only borrowed it\n");

    // 5. Mutable references
    println!("5. Mutable references:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change(&mut s7);  // Pass a mutable reference
    println!("After mutation: {}", s7);
    println!("We modified s7 through a mutable reference\n");

    // 6. Multiple references rules
    println!("6. Multiple references rules:");
    let mut s8 = String::from("multiple");
    {
        let r1 = &mut s8;  // Mutable reference
        println!("With mutable reference: {}", r1);
    }  // r1 goes out of scope
    
    let r2 = &s8;  // Now we can have an immutable reference
    let r3 = &s8;  // Multiple immutable references are allowed
    println!("With immutable references: {}, {}", r2, r3);
    println!("Demonstrates that mutable and immutable references can't coexist\n");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that gives ownership of a String
fn give_ownership(some_string: String) -> String {
    // some_string goes out of scope but we return it, transferring ownership
    println!("The function received: {}", some_string);
    some_string
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    // s is a reference to a String, it doesn't own the value
    s.len()
    // s goes out of scope here, but since it doesn't have ownership,
    // the String it refers to is not dropped
}

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
    // The original String is modified through the mutable reference
}