// Структура пользователя
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

// Функция для создания пользователя и возврата имени файла
fn create_user_and_filename() -> (User, String) {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла (имитация)
    let random_filename = format!("user_data_{}.txt", (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos() % 1000000));
    (user, random_filename)
}

fn main() {
    let (user, filename) = create_user_and_filename();

    // Выводим имя файла, в который должны были бы сохранить данные
    println!("Сгенерированное имя файла для сохранения данных: {}", filename);
    println!("Данные пользователя: {:?}", user);

    // В реальном сценарии здесь был бы код для записи в файл `filename`
    // std::fs::write(&filename, format!("Name: {}, Age: {}", user.name, user.age)).expect("Не удалось записать файл");
}
