// Rust Ownership Concept Demonstration

fn main() {
    println!("=== Rust Ownership Concept Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After move: s1 is no longer accessible\n");

    // 2. Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    take_ownership(s3); // s3 is moved into the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    
    let x = 5; // integers are Copy types, so they don't get moved
    println!("Before function call - x = {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call - x = {} (still accessible)\n", x);

    // 3. Return values and scope
    println!("3. Return Values and Scope:");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4 received ownership: {}", s4);
    
    let s5 = String::from("hello again");
    println!("s5 before function: {}", s5);
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 receives ownership
    // println!("s5 = {}", s5); // This would cause a compile error!
    println!("s6 received ownership: {}\n", s6);

    // 4. References and borrowing
    println!("4. References and Borrowing:");
    let s7 = String::from("Rust programming");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.\n", s7, len); // s7 is still accessible

    // 5. Mutable references
    println!("5. Mutable References:");
    let mut s8 = String::from("Hello");
    println!("Before mutation: {}", s8);
    change(&mut s8); // Pass mutable reference
    println!("After mutation: {}", s8);
    
    // Multiple mutable references are allowed in different scopes
    {
        let r1 = &mut s8;
        println!("In inner scope: {}", r1);
    } // r1 goes out of scope
    
    let r2 = &mut s8;
    println!("After scope: {}", r2);
    println!("\n=== Ownership Demo Complete ===");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for Copy types like integers)
fn make_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 is Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Return ownership to caller
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to caller
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that modifies a string using a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Append to the string
} // Mutable reference goes out of scope