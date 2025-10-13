fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    // 2. There can only be one owner at a time.
    // 3. When the owner goes out of scope, the value will be dropped.

    // Example 1: Basic ownership transfer (move)
    println!("--- Example 1: Ownership Transfer ---");
    let s1 = String::from("hello"); // s1 owns the string
    println!("s1: {}", s1);
    let s2 = s1; // Ownership is moved from s1 to s2. s1 is no longer valid.
    // println!("s1: {}", s1); // This line would cause a compile-time error!
    println!("s2: {}", s2);

    // Example 2: Cloning to create a new, independent copy
    println!("\n--- Example 2: Cloning ---");
    let s3 = String::from("world");
    let s4 = s3.clone(); // Creates a deep copy, s4 is a new owner
    println!("s3: {}", s3); // This is now valid because s3 still owns its original data
    println!("s4: {}", s4);

    // Example 3: Functions and ownership
    println!("\n--- Example 3: Functions and Ownership ---");
    let s5 = String::from("Rust");
    println!("s5 before function call: {}", s5);
    take_ownership(s5); // Ownership of the value in s5 is moved into the function
    // println!("s5 after function call: {}", s5); // This would error! s5 no longer owns the value.

    let x = 5; // Integer types implement the Copy trait
    println!("x before function call: {}", x);
    make_copy(x); // The value in x is copied, not moved
    println!("x after function call: {}", x); // This is fine, x still owns the value.

    // Example 4: Returning values and scope
    println!("\n--- Example 4: Returning Values ---");
    let s6 = gives_ownership(); // Function gives ownership of its return value to s6
    println!("s6 after function call: {}", s6);

    let s7 = String::from("value");
    println!("s7 before function call: {}", s7);
    let s8 = takes_and_gives_back(s7); // s7 is moved in, s8 receives the return value
    println!("s8 after function call: {}", s8);
    // println!("s7 after function call: {}", s7); // This would error! s7 no longer owns the value.
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that takes a copy of a Copy type (like i32)
fn make_copy(some_integer: i32) {
    println!("Function received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but nothing happens because i32 implements Copy
}

// Function that gives ownership of a new String
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Return the String, transferring ownership to the calling function
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string is returned, transferring ownership back
}