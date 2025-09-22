// Main file to demonstrate the User struct

// Import the User struct from user.rs
mod user;
use user::User;

fn main() {
    // Create a new user instance
    let user1 = User::new(String::from("Alice"), 30);
    
    // Display user information
    user1.display();
    
    // Create another user instance
    let user2 = User {
        name: String::from("Bob"),
        age: 25,
    };
    
    // Display user information
    user2.display();
}