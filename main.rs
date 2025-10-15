use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определяем структуру User
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла на основе текущего времени
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_secs());

    // Преобразуем данные пользователя в строку
    let user_data = format!("Name: {}\nAge: {}", user.name, user.age);

    // Сохраняем в файл
    let mut file = File::create(&random_filename)
        .expect("Не удалось создать файл");
    file.write_all(user_data.as_bytes())
        .expect("Не удалось записать в файл");

    println!("Данные пользователя сохранены в файл: {}", random_filename);
}