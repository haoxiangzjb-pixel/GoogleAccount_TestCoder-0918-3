fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    // 2. There can only be one owner at a time.
    // 3. When the owner goes out of scope, the value will be dropped.

    println!("--- Basic Ownership Transfer ---");
    {
        let s1 = String::from("hello"); // s1 owns the String
        println!("s1: {}", s1);

        let s2 = s1; // Ownership of the String is moved from s1 to s2
        // s1 is no longer valid after this point (it's a compile-time error to use it)

        // println!("s1: {}", s1); // This would cause a compile error: value borrowed here after move
        println!("s2: {}", s2); // s2 is now the owner
    } // s2 goes out of scope and the String is dropped

    println!("\n--- Ownership and Functions ---");
    {
        let s3 = String::from("world");
        println!("Before function call, s3: {}", s3);

        // Ownership is moved into the function
        takes_ownership(s3);

        // s3 is no longer valid here
        // println!("After function call, s3: {}", s3); // Error!

        let x = 5; // x is an integer, which is Copy
        println!("Before function call, x: {}", x);

        // x is copied, not moved, because integers are Copy types
        makes_copy(x);

        // x is still valid here because it was copied
        println!("After function call, x: {}", x);
    }

    println!("\n--- Return Values and Scope ---");
    {
        let s4 = gives_ownership(); // Function gives ownership of a new String to s4
        println!("s4 received from function: {}", s4);

        let s5 = String::from("rust");
        println!("s5 before function call: {}", s5);

        // s5 is moved into the function, and a new String is returned, taking ownership of that
        let s6 = takes_and_gives_back(s5);

        // s5 is no longer valid
        // println!("s5 after function call: {}", s5); // Error!
        println!("s6 received from function: {}", s6); // s6 now owns the value
    } // s4, s6 go out of scope and are dropped
}

// This function takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Inside takes_ownership: {}", some_string);
} // some_string goes out of scope and `drop` is called. The memory is freed.

// This function takes a copy of an integer (Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Inside makes_copy: {}", some_integer);
} // some_integer goes out of scope. Nothing special happens.

// This function gives ownership of a new String to the caller
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Move some_string's ownership to the calling function
}

// This function takes ownership of a String and returns it
fn takes_and_gives_back(a_string: String) -> String {
    println!("Inside takes_and_gives_back, received: {}", a_string);
    a_string // Return ownership to the calling function
}