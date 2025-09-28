// Структура пользователя
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Сохраняем в файл со случайным именем
    let random_filename = format!("user_data_{}.txt", rand::random::<u32>());
    std::fs::write(&random_filename, format!("Name: {}, Age: {}", user.name, user.age)).expect("Не удалось записать файл");

    println!("Данные пользователя сохранены в файл: {}", random_filename);
}

// Необходимо добавить зависимость rand в Cargo.toml для генерации случайного числа
// В данном примере кода это не делается, но в реальном проекте нужно будет настроить Cargo.toml
// и использовать полноценный генератор уникальных имен, например, с помощью библиотеки `tempfile`.
// Для простоты в этом примере просто сгенерируем имя файла на основе случайного числа.
use rand::Rng;
