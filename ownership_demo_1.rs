// Rust Ownership Demonstration
// This program shows the three main rules of ownership in Rust

fn main() {
    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile-time error!
    println!("s2: {}", s2);

    // Rule 3: When the owner goes out of scope, the value will be dropped
    {
        let s3 = String::from("world");
        println!("s3: {}", s3);
        // s3 goes out of scope here and is dropped
    } // s3 is no longer accessible here

    // Demonstrating ownership with functions
    let s4 = String::from("hello");
    let len = calculate_length(s4);  // s4 is moved into the function
    // println!("s4: {}", s4); // This would cause a compile-time error!
    println!("Length: {}", len);

    // Using references to avoid taking ownership
    let s5 = String::from("hello");
    let len2 = calculate_length_with_ref(&s5);  // s5 is borrowed
    println!("s5: {}, Length: {}", s5, len2); // s5 is still valid here

    // Mutable references
    let mut s6 = String::from("hello");
    println!("Before modification: {}", s6);
    change_string(&mut s6);  // s6 is borrowed mutably
    println!("After modification: {}", s6);

    // Demonstrating borrowing rules
    let mut s7 = String::from("hello");
    let r1 = &s7; // immutable reference
    let r2 = &s7; // another immutable reference
    println!("r1: {}, r2: {}", r1, r2);

    let r3 = &mut s7; // mutable reference
    println!("r3: {}", r3);
    // Note: we can't have both mutable and immutable references at the same time
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
} // s goes out of scope and is dropped

// Function that takes a reference to avoid taking ownership
fn calculate_length_with_ref(s: &String) -> usize {
    s.len()
} // s is a reference, so nothing is dropped

// Function that modifies a string through a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!");
}