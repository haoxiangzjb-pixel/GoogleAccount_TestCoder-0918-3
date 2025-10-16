// Rust Ownership Demo
// This code demonstrates Rust's ownership system including:
// - Ownership transfer
// - Borrowing (immutable and mutable)
// - Move semantics
// - String ownership

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // Example 2: Cloning to avoid move
    println!("\n=== Example 2: Cloning to avoid move ===");
    let s3 = String::from("world");
    let s4 = s3.clone();  // Deep copy, both s3 and s4 are valid
    println!("s3: {}, s4: {}", s3, s4);

    // Example 3: Function ownership transfer
    println!("\n=== Example 3: Function ownership transfer ===");
    let s5 = String::from("ownership");
    let len = calculate_length(s5);  // s5 is moved into the function
    println!("Length is: {}", len);
    // println!("{}", s5); // This would cause a compile error!

    // Example 4: Borrowing (references)
    println!("\n=== Example 4: Borrowing (References) ===");
    let s6 = String::from("borrowing");
    let len2 = calculate_length_with_reference(&s6);  // s6 is borrowed, not moved
    println!("Length of '{}' is: {}", s6, len2);  // s6 is still valid here

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7);  // Pass a mutable reference
    println!("After modification: {}", s7);

    // Example 6: String concatenation and ownership
    println!("\n=== Example 6: String Concatenation ===");
    let s8 = String::from("Hello, ");
    let s9 = String::from("world!");
    let s10 = s8 + &s9;  // s8 is moved and can no longer be used
    println!("{}", s10);
    // println!("{}", s8); // This would cause a compile error!

    // Example 7: Slices (another form of borrowing)
    println!("\n=== Example 7: String Slices ===");
    let s11 = String::from("Hello, world!");
    let hello = &s11[0..5];  // Slice, borrowed reference
    let world = &s11[7..12]; // Another slice
    println!("Slices - hello: '{}', world: '{}'", hello, world);
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()  // s goes out of scope here, and is dropped
}

// Function that borrows a String (takes a reference)
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't get dropped when this function ends
}

// Function that mutably borrows a String
fn change_string(s: &mut String) {
    s.push_str(", Rust!");  // Append to the string through the mutable reference
}