use std::fs::File;
use std::io::Write;

// Определение структуры User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Генерируем случайное имя файла с использованием времени
    use std::time::{SystemTime, UNIX_EPOCH};
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", duration.as_nanos());
    
    // Открываем файл для записи
    let mut file = File::create(&random_filename)?;
    
    // Записываем данные в файл в простом формате
    let data = format!("Name: {}\nAge: {}", user.name, user.age);
    file.write_all(data.as_bytes())?;
    
    println!("Структура пользователя:");
    println!("  Имя: {}", user.name);
    println!("  Возраст: {}", user.age);
    println!("Данные пользователя сохранены в файл: {}", random_filename);
    
    Ok(())
}