fn main() {
    // --- Ownership Rules Demonstration ---

    println!("=== Ownership in Rust ===");

    // 1. Each value has a single owner.
    // 2. When the owner goes out of scope, the value is dropped.
    // 3. There can only be one owner at a time; assigning moves ownership.

    // --- Example 1: Basic Ownership and Move ---
    println!("\n--- Example 1: Basic Ownership and Move ---");
    {
        let s1 = String::from("hello"); // s1 owns the string "hello"
        println!("s1: {}", s1);

        let s2 = s1; // Ownership of "hello" is moved from s1 to s2
        // println!("s1: {}", s1); // This would cause a compile-time error!
        println!("s2: {}", s2);
        // s1 is no longer valid here. The value was moved.
    } // s2 goes out of scope and "hello" is dropped.

    // --- Example 2: Functions and Ownership ---
    println!("\n--- Example 2: Functions and Ownership ---");
    {
        let s3 = String::from("world");
        println!("Before function call, s3: {}", s3);

        takes_ownership(s3); // Ownership of the value in s3 is moved into the function

        // println!("After function call, s3: {}", s3); // This would cause a compile-time error!
    } // s3 goes out of scope here, but its value was moved, so nothing happens for s3 itself.

    // --- Example 3: Returning Ownership ---
    println!("\n--- Example 3: Returning Ownership ---");
    {
        let s4 = String::from("rust");
        println!("Before function call, s4: {}", s4);

        let s5 = gives_ownership(s4); // The return value is assigned to s5, and ownership is moved to s5
        // The value was moved out of s4, so s4 is no longer valid.

        println!("After function call, s5: {}", s5);
        // println!("After function call, s4: {}", s4); // This would cause a compile-time error!
    } // s5 goes out of scope and its value is dropped.

    // --- Example 4: Clone to Avoid Move ---
    println!("\n--- Example 4: Clone to Avoid Move ---");
    {
        let s6 = String::from("clone me");
        println!("Before cloning, s6: {}", s6);

        let s7 = s6.clone(); // Creates a deep copy of the data, s6 still owns its original data
        println!("After cloning, s6: {} (still valid)", s6);
        println!("After cloning, s7: {} (new owner)", s7);
    } // Both s6 and s7 go out of scope and their values are dropped.
}

// This function takes ownership of a String.
fn takes_ownership(some_string: String) {
    println!("The function took ownership of: {}", some_string);
    // some_string goes out of scope here and its value is dropped.
}

// This function gives ownership of a new String back to the caller.
fn gives_ownership() -> String {
    let some_string = String::from("I am returned from a function");
    some_string // The ownership of the value in some_string is moved out to the caller.
}