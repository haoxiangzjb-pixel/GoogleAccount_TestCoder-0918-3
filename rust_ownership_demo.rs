// Rust Ownership Demonstration
// This code shows the fundamental concepts of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // 1. Ownership basics
    println!("1. Ownership Basics:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Moving ownership - s1 is no longer valid after this
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After moving s1 to s2, s1 is no longer valid\n");

    // 2. Function ownership transfer
    println!("2. Function Ownership Transfer:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3 = {}", s3);  // This would cause a compile error!
    println!("After function call, s3 is no longer valid\n");

    // 3. Return values and scope
    println!("3. Return Values and Scope:");
    let s4 = gives_ownership();  // Function gives ownership to s4
    println!("s4 received ownership: {}", s4);
    
    let s5 = String::from("rust");
    println!("s5 = {}", s5);
    let s6 = takes_and_gives_back(s5);  // s5 is moved to function, then returned to s6
    // println!("s5 = {}", s5);  // This would cause a compile error!
    println!("s6 now owns the value: {}", s6);
    println!();

    // 4. References and borrowing
    println!("4. References and Borrowing:");
    let s7 = String::from("borrowed");
    let len = calculate_length(&s7);  // Borrow s7 without taking ownership
    println!("The length of '{}' is {}.", s7, len);  // s7 is still valid here
    println!();

    // 5. Mutable references
    println!("5. Mutable References:");
    let mut s8 = String::from("hello");
    println!("Before mutation: {}", s8);
    change(&mut s8);  // Borrow mutably
    println!("After mutation: {}", s8);
    println!();

    // 6. Preventing multiple mutable references
    println!("6. Rules for Mutable References:");
    let mut s9 = String::from("rules");
    {
        let r1 = &mut s9;  // First mutable reference
        println!("r1 = {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &mut s9;  // Now we can create a new mutable reference
    println!("r2 = {}", r2);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that gives ownership of a String
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string  // Return ownership to caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // Return ownership to caller
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so no ownership is transferred
}          // s goes out of scope, but nothing happens since it doesn't have ownership

// Function that mutably borrows a String
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // Modify the borrowed string
}