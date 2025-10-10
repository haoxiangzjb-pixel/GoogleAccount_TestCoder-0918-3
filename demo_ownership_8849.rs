fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    // 2. There can only be one owner at a time.
    // 3. When the owner goes out of scope, the value will be dropped.

    println!("--- Basic Ownership Transfer ---");
    {
        // `s1` owns the String value
        let s1 = String::from("hello");
        println!("s1: {}", s1);

        // `s2` takes ownership of the String value from `s1`
        // `s1` is no longer valid and cannot be used afterward (this is a "move")
        let s2 = s1; // The heap data is moved, not copied

        // println!("s1: {}", s1); // This would cause a compile-time error!
        println!("s2: {}", s2);
    } // `s2` goes out of scope here and `drop` is called to free the memory.

    println!("\n--- Ownership with Functions ---");
    {
        let s3 = String::from("world");
        println!("Before function call, s3: {}", s3);

        // `takes_ownership` takes ownership of `s3`
        takes_ownership(s3);

        // println!("After function call, s3: {}", s3); // This would cause a compile-time error!
    }

    println!("\n--- Functions Returning Ownership ---");
    {
        let s4 = String::from("Rust");
        println!("Before function, s4: {}", s4);

        // `gives_ownership` takes ownership of `s4` and returns a new String, which is assigned to `s5`.
        let s5 = gives_ownership(s4);

        // `s4` is no longer valid here.
        // println!("After function, s4: {}", s4); // This would cause a compile-time error!
        println!("After function, s5: {}", s5);
    }

    println!("\n--- Borrowing (References) ---");
    {
        let s6 = String::from("Borrowing");
        println!("s6: {}", s6);

        // `calculate_length` borrows a reference to `s6`, it does not take ownership.
        let len = calculate_length(&s6);

        // `s6` is still valid here because it was only borrowed.
        println!("The length of '{}' is {}.", s6, len);
    }

    println!("\n--- Mutable Borrowing ---");
    {
        let mut s7 = String::from("Hi");
        println!("Before mutable borrow: {}", s7);

        // Pass a mutable reference to `change`
        change(&mut s7);

        // `s7` is modified and still valid.
        println!("After mutable borrow: {}", s7);
    }
}

// This function takes ownership of the String passed to it.
fn takes_ownership(some_string: String) {
    println!("This function took ownership and will print: {}", some_string);
    // `some_string` goes out of scope here, and the memory is freed.
}

// This function takes ownership of a String and returns a new one.
fn gives_ownership(mut some_string: String) -> String {
    some_string.push_str(" is awesome!");
    // The modified `some_string` is returned, transferring ownership back.
    some_string
}

// This function takes a reference to a String, it borrows it.
fn calculate_length(s: &String) -> usize {
    // `s` is a reference to a String, it does not own the data.
    s.len() // The length is returned, but ownership of the String data remains with the caller.
} // `s` goes out of scope here, but since it does not own the data, nothing happens.

// This function takes a mutable reference to a String.
fn change(some_string: &mut String) {
    // Because it's a mutable reference, we can modify the original value.
    some_string.push_str(", World!");
    // `some_string` goes out of scope here, but the original String data is not freed.
}