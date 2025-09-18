// User structure with name and age fields
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Example of creating a User instance
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };
    
    println!("User: {}, Age: {}", user.name, user.age);
}