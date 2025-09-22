// Define a User struct with name and age fields
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    // Constructor function for User
    pub fn new(name: String, age: u32) -> User {
        User { name, age }
    }
    
    // Method to display user information
    pub fn display(&self) {
        println!("User: {}, Age: {}", self.name, self.age);
    }
}