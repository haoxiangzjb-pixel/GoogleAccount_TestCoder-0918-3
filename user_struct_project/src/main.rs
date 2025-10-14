use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Define the User struct
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Create a new User instance
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Generate a random filename based on the current timestamp
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_millis();
    let filename = format!("user_data_{}.txt", now);

    // Serialize user data (simple format for this example) and write to the file
    let user_data = format!("Name: {}\nAge: {}", user.name, user.age);
    let mut output_file = File::create(&filename).expect("Failed to create file");
    output_file
        .write_all(user_data.as_bytes())
        .expect("Failed to write to file");

    println!("User data saved to file: {}", filename);
}