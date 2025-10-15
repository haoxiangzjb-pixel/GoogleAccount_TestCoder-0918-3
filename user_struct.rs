use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::{distributions::Alphanumeric, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        + ".json";

    // Сериализуем структуру в JSON и записываем в файл
    let user_json = serde_json::to_string(&user).expect("Failed to serialize user");
    let mut file = File::create(&random_filename).expect("Failed to create file");
    file.write_all(user_json.as_bytes()).expect("Failed to write to file");

    println!("User saved to file: {}", random_filename);
    println!("User data: {:?}", user);
}