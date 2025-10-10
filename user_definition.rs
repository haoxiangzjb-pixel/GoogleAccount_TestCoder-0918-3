// Определение структуры пользователя
struct User {
    name: String,
    age: u32,
}

// Функция для создания нового пользователя
fn create_user(name: String, age: u32) -> User {
    User { name, age }
}

fn main() {
    // Создание экземпляра структуры User
    let user1 = create_user("Alice".to_string(), 30);

    // Вывод информации о пользователе
    println!("User created: Name = {}, Age = {}", user1.name, user1.age);

    // Сохранение в файл со случайным именем
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};

    // Генерация случайного имени файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let filename = format!("user_data_{}.txt", now);

    let mut file = File::create(&filename)
        .expect("Failed to create file");

    writeln!(file, "Name: {}", user1.name)
        .expect("Failed to write name");
    writeln!(file, "Age: {}", user1.age)
        .expect("Failed to write age");

    println!("User data saved to file: {}", filename);
}