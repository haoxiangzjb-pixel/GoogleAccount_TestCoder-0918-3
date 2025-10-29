// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };
    
    // Вывод информации о пользователе
    println!("Пользователь: {}, возраст: {}", user.name, user.age);
    
    // Сохранение в файл
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Генерация случайного имени файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let filename = format!("user_data_{}.txt", now.as_secs());
    
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}