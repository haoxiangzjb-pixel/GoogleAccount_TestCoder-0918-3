// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is owner of the string data
        println!("Value of s: {}", s);
        // s goes out of scope here and is dropped (memory is freed)
    } // s is no longer valid here
    
    // Example 2: Move semantics
    println!("\n=== Example 2: Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's data is moved to s2, s1 is no longer valid
        
        println!("s2: {}", s2);
        // println!("s1: {}", s1); // This would cause a compile error!
    }
    
    // Example 3: Clone (deep copy)
    println!("\n=== Example 3: Clone (Deep Copy) ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // Creates a deep copy of the data
        
        println!("s1: {}, s2: {}", s1, s2); // Both are valid
    }
    
    // Example 4: Ownership with functions
    println!("\n=== Example 4: Ownership with Functions ===");
    {
        let s = String::from("hello");
        let len = calculate_length(s); // s is moved into the function
        // println!("Value of s: {}", s); // This would cause a compile error!
        println!("Length is: {}", len);
    }
    
    // Example 5: Borrowing (using references)
    println!("\n=== Example 5: Borrowing (References) ===");
    {
        let s = String::from("hello");
        let len = calculate_length_ref(&s); // s is borrowed (not moved)
        println!("Value of s: {}, Length: {}", s, len); // s is still valid
    }
    
    // Example 6: Mutable borrowing
    println!("\n=== Example 6: Mutable Borrowing ===");
    {
        let mut s = String::from("hello");
        println!("Before modification: {}", s);
        change_string(&mut s); // Mutably borrow s
        println!("After modification: {}", s);
    }
    
    // Example 7: Multiple immutable borrows vs mutable borrow
    println!("\n=== Example 7: Borrowing Rules ===");
    {
        let mut s = String::from("hello");
        
        // Multiple immutable references are allowed
        let r1 = &s;
        let r2 = &s;
        println!("r1: {}, r2: {}", r1, r2);
        
        // Only one mutable reference is allowed (and no immutable ones at the same time)
        let r3 = &mut s;
        println!("r3: {}", r3);
        // After this point, r1 and r2 are no longer valid
    }
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len() // s is dropped here, but its length is returned
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length_ref(s: &String) -> usize {
    s.len() // s is not dropped because we don't own it
}

// Function that mutably borrows a string to modify it
fn change_string(s: &mut String) {
    s.push_str(", world!"); // Append to the string
}